using Application.Services.ExternalServices.NotificationService;
using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Queries.Data;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;
using Task = Domain.Entities.Task;

namespace Application.Services.Cases.UpdateStatutObjectif
{
    public class UpdateStatutObjectifCommandHandler : IRequestHandler<UpdateStatutObjectifCommand, Boolean>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IDeviceReadRepository _dviceReadRepository;
        private readonly IObjectifReadRepository _objectifReadRepository;
        private readonly INotificationServices _NotificationService;
        private readonly IUserReadRepository _userReadRepository;
        private readonly ISynapseContext _synapseContext;

        public UpdateStatutObjectifCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IDeviceReadRepository dviceReadRepository, IObjectifReadRepository objectifReadRepository, INotificationServices notificationService, IUserReadRepository userReadRepository, ISynapseContext synapseContext)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _dviceReadRepository = dviceReadRepository;
            _objectifReadRepository = objectifReadRepository;
            _NotificationService = notificationService;
            _userReadRepository = userReadRepository;
            _synapseContext = synapseContext;
        }

        public async Task<bool> Handle(UpdateStatutObjectifCommand request, CancellationToken cancellationToken)
        {
       
            var Objectif = await _objectifReadRepository.GetObjectifById(request.Id, cancellationToken);
            if (Objectif == null || Objectif.IsClosed)
            {
                return false;
            }
            Objectif.IsClosed = request.IsClosed;
            await _synapseUnitOfWork.objectifRepository.UpdateAsync(Objectif, cancellationToken);
            var user = await _synapseContext.Users.Where(x => x.Id == Objectif.UserId).FirstOrDefaultAsync(cancellationToken);

            string notifMessage  = "Dear " + user.Prenom + ", unfortunately you did not make it to succeed your " + Objectif.Libelle + " Goal 😔 ";

            #region Recompense 
            if (request.Recompense)
            {
                var point = await _synapseContext.Points.Where(x => x.UserId == Objectif.UserId).SingleOrDefaultAsync(cancellationToken);
                if (point == null) return false;
                var CollectedPoint = new CollectedPoints()
                {
                    RecepiantId = (Guid)Objectif.UserId,
                    PointId = point.Id,
                    PointsNumber = point.CollectedPointsSum
                };
                await _synapseUnitOfWork.collectedPointsRepository.AddAsync(CollectedPoint, cancellationToken);
                point.CollectedPointsSum = point.CollectedPointsSum + int.Parse(Objectif.Points);
                await _synapseUnitOfWork.pointRepository.UpdateAsync(point, cancellationToken);
                notifMessage = "Congratulations! You have successfully completed " + Objectif.Libelle + " Goal and you have been awarded 🥳";
                if (Objectif.Badge)
                {
                    Task task = Objectif.TaskObjectifs.First().Task;

                    var badge = await _synapseContext.Badges.Where(x => x.IdSkill == task.SkillId
                                    && x.IdUser == (Guid)Objectif.UserId).SingleOrDefaultAsync(cancellationToken);
                    if (badge == null)
                    {
                        Badge newBadge = new Badge()
                        {
                            IdSkill = task.SkillId,
                            IdUser = (Guid)Objectif.UserId
                        };
                        await _synapseUnitOfWork.IBadgeRepository.AddAsync(newBadge, cancellationToken);
                    }
                }
             

                
                
            }

            #endregion

            #region Notification 
            //List<Device> Divices = await _dviceReadRepository.GetDivicesByUserId((Guid)Objectif.UserId, cancellationToken);
            UserModel userManager = await _userReadRepository.GetUserById(Objectif.UserSenderId.Value, cancellationToken);
            await _NotificationService.SendNotifAsync( "CO", "Goal", notifMessage, (Guid)Objectif.UserId, cancellationToken);

            //foreach (var divice in Divices)
            //{
            //    NotificationModel notificationToSend = new NotificationModel
            //    {
            //        DeviceId = divice.Token,
            //        Body = notifMessage,
            //        Title = "Goal"
            //    };
            //    await _NotificationService.SendNotification(notificationToSend);
            //}

            //Notification notification = new Notification
            //{
            //    Libelle = notifMessage,
            //    Type = "CO",
            //    UserId = Objectif.UserId,
            //    Seen = false
            //};
            //await _synapseUnitOfWork.notificationRepository.AddAsync(notification, cancellationToken);
            
            #endregion

            await _synapseUnitOfWork.SaveAsync();
            return true;
        }
    }
}
