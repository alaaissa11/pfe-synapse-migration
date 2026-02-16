using Domain.Entities;
using MediatR;
using Queries.Data;
using Queries.Inferface;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.HistoriquePoint
{
    public class HistoriquePointQueryHandler : IRequestHandler<HistoriquePointQuery, IEnumerable<GiftedPointRow>>
    {
        private readonly IPointReadRepository   _pointReadRepository ;

        public HistoriquePointQueryHandler(IPointReadRepository pointReadRepository)
        {
            _pointReadRepository = pointReadRepository;
        }

        public async Task<IEnumerable<GiftedPointRow>> Handle(HistoriquePointQuery request, CancellationToken cancellationToken)
        {
            return await _pointReadRepository.GetHistoricPoint(request.UserId, cancellationToken);
        }
    }
}
