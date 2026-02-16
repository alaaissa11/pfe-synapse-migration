using Application.Services.ExternalServices.NotificationService;
using Domain.Entities;
using Domain.Interfaces;
using Hangfire;
using Infrastructure.Persistence;
using MediatR;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.UpdateStatutUser
{
    public class UpdateStatutUserCommandHandler : IRequestHandler<UpdateStatutUserCommand, bool>
    {
        private readonly INotificationServices _notificationService;
        private readonly IUserReadRepository _userReadRepository;
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private ISynapseContext _synapseContext;

        public UpdateStatutUserCommandHandler(INotificationServices notificationService, IUserReadRepository userReadRepository,
                                    ISynapseUnitOfWork synapseUnitOfWork, ISynapseContext synapseContext)
        {
            _notificationService = notificationService;
            _userReadRepository = userReadRepository;
            _synapseUnitOfWork = synapseUnitOfWork;
            _synapseContext = synapseContext;
        }

        public async Task<bool> Handle(UpdateStatutUserCommand request, CancellationToken cancellationToken)
        {
            User user = await _userReadRepository.GetUserEntityById(request.UserId, cancellationToken);
            if (user != null)
            {

                if (request.EndMute == null && request.StartMute == null)
                {
                    await ActivateUser(user.Id, cancellationToken);
                    return true;
                }
                else
                {
                    user.StartMute = request.StartMute;
                    user.EndMute = request.EndMute;
                    await _synapseUnitOfWork.userRepository.UpdateAsync(user, cancellationToken);
                    await _synapseUnitOfWork.SaveAsync();
                  //  BackgroundJob.Schedule(() => ActivateUser(user.Id, cancellationToken), request.EndMute.Value.AddSeconds(2));
                    return true;
                }

            }
            return false;
        }

        public async Task<bool> ActivateUser(Guid userId, CancellationToken cancellationToken)
        {
            User user = await _userReadRepository.GetUserEntityById(userId, cancellationToken);
            user.StartMute = null;
            user.EndMute = null;
            await _synapseUnitOfWork.userRepository.UpdateAsync(user, cancellationToken);

            // PushAllNotif 
            await PushNotifications(userId, cancellationToken);
            await _synapseUnitOfWork.SaveAsync();
            return true;
        }
        public async Task<bool> PushNotifications(Guid userId, CancellationToken cancellationToken)
        {
            List<Notification> notificationsNotPushed = _synapseContext.Notifications
                        .Where(x => x.UserId == userId && !x.IsPushed)
                        .ToList();
            //push Notifications
            if (notificationsNotPushed.Count != 0)
            {
                await _notificationService.SendMultiNotifAsync(notificationsNotPushed, cancellationToken);
                notificationsNotPushed.ForEach(x => { x.IsPushed = true; });
                await _synapseUnitOfWork.notificationRepository.UpdateAsync(notificationsNotPushed, cancellationToken);
            }

            return true;
        }
    }
}
