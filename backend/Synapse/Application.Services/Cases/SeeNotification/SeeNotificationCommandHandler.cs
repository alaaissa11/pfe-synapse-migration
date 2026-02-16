using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.SeeNotification
{
    public class SeeNotificationCommandHandler : IRequestHandler<SeeNotificationCommand, bool>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;

        public SeeNotificationCommandHandler(ISynapseUnitOfWork synapseUnitOfWork)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
        }

        public async Task<bool> Handle(SeeNotificationCommand request, CancellationToken cancellationToken)
        {
            Notification notif = await _synapseUnitOfWork.notificationRepository.FindAsync(cancellationToken, request.Id);
            if (notif != null)
            {

                notif.Seen = true;
                await _synapseUnitOfWork.notificationRepository.UpdateAsync(notif, cancellationToken);
                await _synapseUnitOfWork.SaveAsync();
                return true;
            }
            return false;
        }
    }
}
