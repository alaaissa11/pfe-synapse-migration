using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.SendNotification
{
    public class SendNotificationCommand : IRequest<object>
    {
        public SendNotificationCommand(string title, string body, List<Guid> topic)
        {
            this.title = title;
            this.body = body;
            this.topic = topic;
        }

        public string title { get; set; }
        public string body { get; set; }
        public List<Guid> topic { get; set; }

    }
}
