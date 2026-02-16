using MediatR;
using Queries.Data;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListNotificationByUserId
{
    public class GetListNotificationByUserIdQueryHandler : IRequestHandler<GetListNotificationByUserIdQuery, List<NotificationFeed>>
    {
        private readonly IUserReadRepository _userReadRepository;

        public GetListNotificationByUserIdQueryHandler(IUserReadRepository userReadRepository)
        {
            _userReadRepository = userReadRepository;
        }

        public async Task<List<NotificationFeed>> Handle(GetListNotificationByUserIdQuery request, CancellationToken cancellationToken)
        {
            return await _userReadRepository.GetNotificationFeed(request.Id, cancellationToken);
        }
    }
}
