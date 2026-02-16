using Domain.Entities;
using MediatR;
using Queries.Data;
using Queries.Inferface;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListDemande
{
    public class GetListDemandeQueryHandler : IRequestHandler<GetListDemandeQuery,IEnumerable<DemandeGiftRow>>
    {
        private readonly IGiftReadRepository  _giftReadRepository ;

        public GetListDemandeQueryHandler(IGiftReadRepository giftReadRepository)
        {
            _giftReadRepository = giftReadRepository;
        }

        public async Task<IEnumerable<DemandeGiftRow>> Handle(GetListDemandeQuery request, CancellationToken cancellationToken)
        {
            return await _giftReadRepository.GetListDemandeEnCours( cancellationToken);
        }
    }
}
