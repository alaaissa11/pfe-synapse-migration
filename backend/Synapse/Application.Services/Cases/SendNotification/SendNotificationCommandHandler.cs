using Application.Services.ExternalServices.NotificationService;
using Domain.Interfaces;
using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.SendNotification
{
    public class SendNotificationCommandHandler : IRequestHandler<SendNotificationCommand, object>
    {
        private readonly INotificationServices _notificationServices;

        public SendNotificationCommandHandler(INotificationServices notificationServices)
        {
            _notificationServices = notificationServices;
        }

        public async Task<object> Handle(SendNotificationCommand request, CancellationToken cancellationToken)
        {
            var resultat=await _notificationServices.SendNotifAsync("Test",request.title,request.body,request.topic,cancellationToken);
            return resultat;
        }
    }
}
