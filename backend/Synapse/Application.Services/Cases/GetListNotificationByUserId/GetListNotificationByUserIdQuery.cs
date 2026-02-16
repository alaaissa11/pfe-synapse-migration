using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListNotificationByUserId
{
    public class GetListNotificationByUserIdQuery :IRequest<List<NotificationFeed>>
    {
        public Guid Id { get; set; }

        public GetListNotificationByUserIdQuery(Guid id)
        {
            Id = id;
        }
    }
}
