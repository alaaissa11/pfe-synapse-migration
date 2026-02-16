using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.SeeNotification
{
    public class SeeNotificationCommand :IRequest<bool>
    {
        public Guid Id { get; set; }

        public SeeNotificationCommand(Guid id)
        {
            Id = id;
        }
    }
}
