using Application.Services.ExternalServices.NotificationService;
using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.AddObjectif
{
    public class AddObjectifCommandHandler : IRequestHandler<AddObjectifCommand, Guid>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly ISynapseContext _synapseContext;
        private readonly IDeviceReadRepository _dviceReadRepository;
        private readonly IUserReadRepository _userReadRepository;
        private readonly INotificationServices _NotificationService;

        public AddObjectifCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, ISynapseContext synapseContext, IDeviceReadRepository dviceReadRepository, IUserReadRepository userReadRepository, INotificationServices notificationService)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _synapseContext = synapseContext;
            _dviceReadRepository = dviceReadRepository;
            _userReadRepository = userReadRepository;
            _NotificationService = notificationService;
        }

        public async Task<Guid> Handle(AddObjectifCommand request, CancellationToken cancellationToken)
        {
            var task = await _synapseContext.Tasks.Include(x => x.Skill).Where(x => x.Id == request.TaskIds[0]).SingleOrDefaultAsync(cancellationToken);
            Objectif obj = new Objectif()
            {
                Description = task.Skill.Description,
                Nom = request.Nom,
                Libelle = task.Skill.Titre,
                DeadLine = request.DeadLine,
                Points = request.Points,
                UserId = request.UserId,
                UserSenderId = request.UserSenderId,
                Comment = request.Comment,
                Badge = request.Badge,
                IsClosed = request.IsClosed,
                Note = request.Note,

            };
            await _synapseUnitOfWork.objectifRepository.AddAsync(obj, cancellationToken);
            await _synapseUnitOfWork.SaveAsync(cancellationToken);
            foreach (var idto in request.TaskIds)
            {
                TaskObjectif to = new TaskObjectif()
                {
                    ObjectifId = obj.Id,
                    TaskId = idto,
                    Done = false
                };
                await _synapseUnitOfWork.TaskObjectifRepository.AddAsync(to, cancellationToken);
                await _synapseUnitOfWork.SaveAsync(cancellationToken);
            }

            User Sender = await _userReadRepository.GetUserEntityById(request.UserSenderId, cancellationToken);
            string message = "A new challenge have been assigned to you by " + Sender.Prenom + " " + Sender.Nom + " with " + request.TaskIds.Count + " Task(s) .";

            await _NotificationService.SendNotifAsync( "G", "Goal", message, request.UserId.Value, cancellationToken);


           await _synapseUnitOfWork.SaveAsync();


            return obj.Id;
        }
    }
}
