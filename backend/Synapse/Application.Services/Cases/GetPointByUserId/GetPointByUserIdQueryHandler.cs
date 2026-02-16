using Domain.Entities;
using MediatR;
using Queries.Data;
using Queries.Inferface;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetPointByUserId
{
    public class GetPointByUserIdQueryHandler : IRequestHandler<GetPointByUserIdQuery, Point>
    {
        private readonly IPointReadRepository   _pointReadRepository ;

        public GetPointByUserIdQueryHandler(IPointReadRepository pointReadRepository)
        {
            _pointReadRepository = pointReadRepository;
        }

        public async Task<Point> Handle(GetPointByUserIdQuery request, CancellationToken cancellationToken)
        {
            return await _pointReadRepository.GetPointbyUserId(request.UserId, cancellationToken);
        }
    }
}
