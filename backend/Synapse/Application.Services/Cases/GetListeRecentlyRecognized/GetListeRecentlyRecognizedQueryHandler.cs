using Domain.Entities;
using MediatR;
using Queries.Data;
using Queries.Inferface;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListeRecentlyRecognized
{
    public class  GetListeRecentlyRecognizedQueryHandler : IRequestHandler<GetListeRecentlyRecognizedQuery, IEnumerable<UserRow>>
    {
        private readonly IPointReadRepository   _pointReadRepository ;

        public  GetListeRecentlyRecognizedQueryHandler(IPointReadRepository pointReadRepository)
        {
            _pointReadRepository = pointReadRepository;
        }

        public async Task<IEnumerable<UserRow>> Handle(GetListeRecentlyRecognizedQuery request, CancellationToken cancellationToken)
        {
            return await _pointReadRepository.ListRecentlyRecognized( cancellationToken);
        }
    }
}
