using Domain.Entities;
using MediatR;
using Queries.Data;
using Queries.Inferface;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetTopGenerous
{
    public class  GetTopGenerousQueryHandler : IRequestHandler<GetTopGenerousQuery, IEnumerable<UserPointRow>>
    {
        private readonly IPointReadRepository   _pointReadRepository ;

        public  GetTopGenerousQueryHandler(IPointReadRepository pointReadRepository)
        {
            _pointReadRepository = pointReadRepository;
        }

        public async Task<IEnumerable<UserPointRow>> Handle(GetTopGenerousQuery request, CancellationToken cancellationToken)
        {
            return await _pointReadRepository.GetTopGenerous(request.Month , request.Year,cancellationToken);
        }
    }
}
