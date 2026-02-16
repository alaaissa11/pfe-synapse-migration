using Domain.Interfaces;
using FirebaseAdmin.Messaging;
using Infrastructure.Persistence;
using Microsoft.EntityFrameworkCore;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.ExternalServices.NotificationService
{
    public class NotificationServices : INotificationServices
    {
        private readonly IDeviceReadRepository _dviceReadRepository;
        private readonly IUserReadRepository _userReadRepository;
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly ISynapseContext _synapseContext;

        public NotificationServices(ISynapseUnitOfWork synapseUnitOfWork, IDeviceReadRepository dviceReadRepository, IUserReadRepository userReadRepository, ISynapseContext synapseContext)
        {
            _dviceReadRepository = dviceReadRepository;
            _userReadRepository = userReadRepository;
            _synapseUnitOfWork = synapseUnitOfWork;
            _synapseContext = synapseContext;
        }
        public async Task<object> SendNotifAsync(string Type, string title, string body, List<Guid> DeviceIdOrTopic, CancellationToken cancellationToken)
        {
            List<string> responses = new List<string>();
            foreach (var topic in DeviceIdOrTopic)
            {
                Domain.Entities.Notification notification = new Domain.Entities.Notification
                {
                    Libelle = body,
                    Type = Type,
                    UserId = topic,
                    Seen = false,
                    IsPushed = true
                };
                var message = new Message()
                {
                    Notification = new Notification()
                    {
                        Title = title,
                        Body = body
                    },
                    Topic = topic.ToString()
                };
                var user = await _synapseContext.Users.Where(x => x.Id == topic).FirstOrDefaultAsync(cancellationToken);
                string response = "";
                if (user.StartMute != null && user.EndMute != null)
                {
                    if (DateTime.Compare(user.EndMute.Value.DateTime, DateTime.Now)<0)
                    {
                        response = await FirebaseMessaging.DefaultInstance.SendAsync(message);
                        responses.Add(response);
                    }
                }
                else
                {
                    response = await FirebaseMessaging.DefaultInstance.SendAsync(message);
                }
                await _synapseUnitOfWork.notificationRepository.AddAsync(notification, cancellationToken);

                await _synapseUnitOfWork.SaveAsync();
            }


            return responses;
        }
        public async Task<object> SendNotifAsync(string Type, string title, string body, Guid DeviceIdOrTopic, CancellationToken cancellationToken)
        {
            List<string> responses = new List<string>();

            Domain.Entities.Notification notification = new Domain.Entities.Notification
            {
                Libelle = body,
                Type = Type,
                UserId = DeviceIdOrTopic,
                Seen = false,
                IsPushed = true
            };
            var message = new Message()
            {
                Notification = new Notification()
                {
                    Title = title,
                    Body = body
                },
                Topic = DeviceIdOrTopic.ToString()
            };

            var user = await _synapseContext.Users.Where(x => x.Id == DeviceIdOrTopic).FirstOrDefaultAsync(cancellationToken);
            string response = "";
            if (user.StartMute != null && user.EndMute != null)
            {
                if (DateTime.Compare(user.EndMute.Value.DateTime, DateTime.Now) < 0)
                {
                    response = await FirebaseMessaging.DefaultInstance.SendAsync(message);
                }
            }
            else
            {
                response = await FirebaseMessaging.DefaultInstance.SendAsync(message);
            }

            await _synapseUnitOfWork.notificationRepository.AddAsync(notification, cancellationToken);
            await _synapseUnitOfWork.SaveAsync();


            return response;
        }
        public async Task<object> SendMultiNotifAsync(List<Domain.Entities.Notification> notifications, CancellationToken cancellationToken)
        {



            List<string> responses = new List<string>();
            foreach (var notif in notifications)
            {
                var message = new Message()
                {
                    Notification = new Notification()
                    {
                        Title = notif.Title,
                        Body = notif.Libelle
                    },
                    Topic = notif.UserId.ToString()
                };
                var user = await _synapseContext.Users.Where(x => x.Id == notif.UserId).FirstOrDefaultAsync(cancellationToken);
                string response = "";
                if (user.StartMute != null && user.EndMute != null)
                {
                    if (DateTime.Compare(user.EndMute.Value.DateTime, DateTime.Now) < 0)
                    {
                        response = await FirebaseMessaging.DefaultInstance.SendAsync(message);
                    }
                }
                else
                {
                    response = await FirebaseMessaging.DefaultInstance.SendAsync(message);
                }
                responses.Add(response);
            }



            return responses;
        }
    }
}
