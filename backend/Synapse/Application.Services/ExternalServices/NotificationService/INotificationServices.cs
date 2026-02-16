using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.ExternalServices.NotificationService
{
    public interface INotificationServices
    {
        Task<object> SendNotifAsync(string Type, string title, string body, List<Guid> DeviceIdOrTopic, CancellationToken cancellationToken);
        Task<object> SendNotifAsync(string Type, string title, string body, Guid DeviceIdOrTopic, CancellationToken cancellationToken);
        Task<object> SendMultiNotifAsync(List<Domain.Entities.Notification> notifications, CancellationToken cancellationToken);
    }
}
