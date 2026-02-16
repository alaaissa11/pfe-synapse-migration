using Domain.Entities;
using MediatR;
using Queries.Data;
using Queries.Inferface;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetGivebalePoint
{
    public class GetGivebalePointQueryHandler : IRequestHandler<GetGivebalePointQuery, GivebalePoint>
    {
        private readonly IPointReadRepository   _pointReadRepository ;

        public GetGivebalePointQueryHandler(IPointReadRepository pointReadRepository)
        {
            _pointReadRepository = pointReadRepository;
        }

        public async Task<GivebalePoint> Handle(GetGivebalePointQuery request, CancellationToken cancellationToken)
        {
            return await _pointReadRepository.GetGivebalePoint( cancellationToken);
        }
    }
}
