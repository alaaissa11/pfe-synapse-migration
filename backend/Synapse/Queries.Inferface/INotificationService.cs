using Domain.Entities;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Inferface
{
    public interface INotificationService
    {
        Task<bool> SendNotification(NotificationModel notificationModel);
        Task<bool> SendNotifications(List<NotificationModel> notificationsToSend);
        Task<bool> SendNotifications(List<Notification> notifications, CancellationToken cancellationToken);

        Task<bool> SendNotification(Guid RecepiantId,  string Type, string NotifTitle, string NotifBody, CancellationToken cancellationToken);    
        Task<bool> SendNotifications(List<Guid> RecepiantIds , string Type , string NotifTitle, string NotifBody, CancellationToken cancellationToken);

    }
}
