using Application.Services.ExternalServices.NotificationService;
using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Queries.Data;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.CommentOnObjectif
{
    public class CommentOnObjectifCommandHandler : IRequestHandler<CommentOnObjectifCommand, bool>
    {
        private readonly IObjectifReadRepository _objectifReadRepository;
        private readonly INotificationServices _NotificationService;
        private readonly IUserReadRepository _userReadRepository;
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IDeviceReadRepository _dviceReadRepository;

        public CommentOnObjectifCommandHandler(IObjectifReadRepository objectifReadRepository, INotificationServices notificationService, IUserReadRepository userReadRepository, ISynapseUnitOfWork synapseUnitOfWork, IDeviceReadRepository dviceReadRepository)
        {
            _objectifReadRepository = objectifReadRepository;
            _NotificationService = notificationService;
            _userReadRepository = userReadRepository;
            _synapseUnitOfWork = synapseUnitOfWork;
            _dviceReadRepository = dviceReadRepository;
        }

        public async Task<bool> Handle(CommentOnObjectifCommand request, CancellationToken cancellationToken)
        {

            try
            {
                CommentaireObjectif commentaireObjectif = new CommentaireObjectif
                {
                    Id = Guid.NewGuid(),
                    Description = request.Description,
                    ObjectfId = request.ObjectfId,
                    WriterId = request.WriterId,

                };

                await _synapseUnitOfWork.commentaireObjectifRepository.AddAsync(commentaireObjectif, cancellationToken);
                await _synapseUnitOfWork.SaveAsync();


                var Objectif = await _objectifReadRepository.GetObjectifById(request.ObjectfId.Value, cancellationToken);
                if (Objectif.UserId == request.WriterId)
                {
                   // List<Device> Divices = await _dviceReadRepository.GetDivicesByUserId((Guid)Objectif.UserSenderId, cancellationToken);
                    UserModel userSender = await _userReadRepository.GetUserById(Objectif.UserId.Value, cancellationToken);
                    string msg = userSender.Prenom + " " + userSender.Nom + " commented on your recent goal " + Objectif.Nom + " that you gave to him/her";
                  //  string message = userSender.Prenom + " " + userSender.Nom + "commented on your Goal.";
                    await _NotificationService.SendNotifAsync("CG", "Goal Comment", msg, (Guid)Objectif.UserSenderId, cancellationToken);
                }
                else
                {
                    //List<Device> Divices = await _dviceReadRepository.GetDivicesByUserId((Guid)Objectif.UserId, cancellationToken);
                    UserModel userSender = await _userReadRepository.GetUserById(Objectif.UserSenderId.Value, cancellationToken);
                    string msg = userSender.Prenom + " " + userSender.Nom + " commented on your recent goal " + Objectif.Nom + " that you received from him/her";
                   // string message = userSender.Prenom + " " + userSender.Nom + "commented on your Goal.";
                    await _NotificationService.SendNotifAsync("CG", "Goal Comment", msg, (Guid)Objectif.UserId, cancellationToken);
                }
                

                var result = await _synapseUnitOfWork.SaveAsync();
                return true;
            }
            catch (Exception)
            {

                return false;
            }
         
        }
    }
}
