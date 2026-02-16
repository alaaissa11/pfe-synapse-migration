using CorePush.Google;
using Domain.Entities;
using Domain.Interfaces;
using Hangfire;
using Queries.Data;
using Queries.Inferface;
using Queries.Services.Helpers;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Services
{
    public class NotificationService : INotificationService

    {
        private FcmSettings _fcmSettings;
        private string _authorizationKey;
        private readonly IDeviceReadRepository _dviceReadRepository;
        private readonly IUserReadRepository _userReadRepository;
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        HttpClient _httpClient = new HttpClient();
        FcmSender _fcmSender;

        public NotificationService(ISynapseUnitOfWork synapseUnitOfWork, IDeviceReadRepository dviceReadRepository, IUserReadRepository userReadRepository)
        {
            _fcmSettings = new FcmSettings()
            {
                SenderId = EnvirementVarriableHelper.GetSenderId(),
                ServerKey = EnvirementVarriableHelper.GetServerKey()
            };
            _authorizationKey = string.Format("keyy={0}", _fcmSettings.ServerKey);
            _dviceReadRepository = dviceReadRepository;
            _userReadRepository = userReadRepository;
            _synapseUnitOfWork = synapseUnitOfWork;
            _httpClient.DefaultRequestHeaders.TryAddWithoutValidation("Authorization", _authorizationKey);
            _httpClient.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));
            _fcmSender = new FcmSender(_fcmSettings, _httpClient);
        }


        public async Task<bool> SendNotification(NotificationModel notificationModel)
        {
            #region Send Now 

            string deviceToken = notificationModel.DeviceId;

            HttpClient httpClient = new HttpClient();
            httpClient.DefaultRequestHeaders.TryAddWithoutValidation("Authorization", _authorizationKey);
            httpClient.DefaultRequestHeaders.Accept
                    .Add(new MediaTypeWithQualityHeaderValue("application/json"));

            DataPayload dataPayload = new DataPayload
            {
                Title = notificationModel.Title,
                Body = notificationModel.Body
            };

            GoogleNotification notification = new GoogleNotification
            {
                Data = dataPayload,
                Notification = dataPayload
            };

        
            var fcmSendResponse = await _fcmSender.SendAsync(deviceToken, notification);

            if (fcmSendResponse.IsSuccess())
            {
                return true;
            }
            else
            {
                return false;
            }
            #endregion

        }

        public async Task<bool> SendNotifications(List<NotificationModel> notificationsToSend)
        {

            #region Send Now 
            HttpClient httpClient = new HttpClient();
            httpClient.DefaultRequestHeaders.TryAddWithoutValidation("Authorization", _authorizationKey);
            httpClient.DefaultRequestHeaders.Accept
                    .Add(new MediaTypeWithQualityHeaderValue("application/json"));
            int Response = 0;
            foreach (NotificationModel notif in notificationsToSend)
            {

                DataPayload dataPayload = new DataPayload
                {
                    Title = notif.Title,
                    Body = notif.Body
                };

                GoogleNotification notification = new GoogleNotification
                {
                    Data = dataPayload,
                    Notification = dataPayload
                };

                var fcm = new FcmSender(_fcmSettings, httpClient);
                var fcmSendResponse = await fcm.SendAsync(notif.DeviceId, notification);

                if (fcmSendResponse.IsSuccess())
                {
                    Response++;
                }
            }
            if (Response == notificationsToSend.Count)
            {
                return true;
            }
            return false;
            #endregion
        }

        public async Task<bool> SendNotifications(List<Guid> RecepiantIds, string Type, string NotifTitle, string Message, CancellationToken cancellationToken)
        {
            //Test if the User is Muted Or Not 
            var ListOfUsers = await _userReadRepository.GetListUsersStatutsByIds(RecepiantIds, cancellationToken);
            foreach (var user in ListOfUsers)
            {
                Notification notification = new Notification
                {
                    Libelle = Message,
                    Type = Type,
                    UserId = user.UserId,
                    Seen = false
                };
                if (user.Start == null && user.End == null) //if User is Active 
                {
                    List<Device> divices = await _dviceReadRepository.GetDivicesByUserId(user.UserId, cancellationToken);
                    foreach (var divice in divices)
                    {
                        NotificationModel notificationToSend = new NotificationModel
                        {
                            DeviceId = divice.Token,
                            Body = Message,
                            Title = NotifTitle
                        };
                        await SendNotification(notificationToSend);
                        notification.IsPushed = true;

                    }

                }
                else
                {

                    notification.IsPushed = false;

                }
                await _synapseUnitOfWork.notificationRepository.AddAsync(notification, cancellationToken);
            }
            await _synapseUnitOfWork.SaveAsync();
            return true;
        }


        private void ScheduleNotif(NotificationModel notificationToSend, DateTimeOffset detePush)
        {
            BackgroundJob.Schedule(() => SendNotification(notificationToSend), detePush);

        }

        public async Task<bool> SendNotifications(List<Notification> notifications, CancellationToken cancellationToken)
        {
            Guid userId = notifications.First().UserId.Value;


            foreach (var notif in notifications)
            {

                Notification notification = new Notification
                {
                    Libelle = notif.Libelle,
                    Type = notif.Type,
                    UserId = notif.UserId,
                    Seen = false,
                    IsPushed = true
                };

                List<Device> divices = await _dviceReadRepository.GetDivicesByUserId(userId, cancellationToken);
                foreach (var divice in divices)
                {
                    NotificationModel notificationToSend = new NotificationModel
                    {
                        DeviceId = divice.Token,
                        Body = notif.Libelle,
                        Title = notif.Title
                    };
                    await SendNotification(notificationToSend);
                    notification.IsPushed = true;

                }


                await _synapseUnitOfWork.notificationRepository.AddAsync(notification, cancellationToken);

                await _synapseUnitOfWork.SaveAsync();

            }
            return true;
        }

        public async Task<bool> SendNotification(Guid RecepiantId, string Type, string NotifTitle, string NotifBody, CancellationToken cancellationToken)
        {
            User user = await _userReadRepository.GetUserEntityById(RecepiantId, cancellationToken);
            Notification notification = new Notification
            {
                Libelle = NotifBody,
                Type = Type,
                UserId = RecepiantId,
                Seen = false
            };
            if (user.StartMute == null && user.EndMute == null) //if User is Active 
            {
                List<Device> divices = await _dviceReadRepository.GetDivicesByUserId(RecepiantId, cancellationToken);
                foreach (var divice in divices)
                {
                    NotificationModel notificationToSend = new NotificationModel
                    {
                        DeviceId = divice.Token,
                        Body = NotifBody,
                        Title = NotifTitle
                    };
                    await SendNotification(notificationToSend);
                    notification.IsPushed = true;

                }

            }
            else
            {

                notification.IsPushed = false;

            }
            await _synapseUnitOfWork.notificationRepository.AddAsync(notification, cancellationToken);

            await _synapseUnitOfWork.SaveAsync();
            return true;
        }

        public async Task<bool> SendWebNotification(string Message)
        {

            DataPayload dataPayload = new DataPayload
            {
                Title = "WEB",
                Body = Message
            };
            var fcmSendResponse = await _fcmSender.SendAsync(dataPayload);

            if (fcmSendResponse.IsSuccess())
            {
                return true;
            }
            else
            {
                return false;
            }

           
        }
    }
}
