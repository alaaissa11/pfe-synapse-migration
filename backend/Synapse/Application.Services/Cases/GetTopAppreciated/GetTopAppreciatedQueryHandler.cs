using Domain.Entities;
using MediatR;
using Queries.Data;
using Queries.Inferface;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetTopAppreciated
{
    public class  GetTopAppreciatedQueryHandler : IRequestHandler<GetTopAppreciatedQuery, IEnumerable<UserPointRow>>
    {
        private readonly IPointReadRepository   _pointReadRepository ;

        public  GetTopAppreciatedQueryHandler(IPointReadRepository pointReadRepository)
        {
            _pointReadRepository = pointReadRepository;
        }

        public async Task<IEnumerable<UserPointRow>> Handle(GetTopAppreciatedQuery request, CancellationToken cancellationToken)
        {
            return await _pointReadRepository.GetTopAppreciated(request.Month,request.Year, cancellationToken);
        }
    }
}
