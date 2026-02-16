using MediatR;
using Queries.Data;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListDemandeValiderByUser
{
    public class GetListDemandeValiderByUserQueryHandler :IRequestHandler<GetListDemandeValiderByUserQuery, List<GiftHistorique>>
    {
        private readonly IGiftReadRepository _giftReadRepository;

        public GetListDemandeValiderByUserQueryHandler(IGiftReadRepository giftReadRepository)
        {
            _giftReadRepository = giftReadRepository;
        }

        public async Task<List<GiftHistorique>> Handle(GetListDemandeValiderByUserQuery request, CancellationToken cancellationToken)
        {
            return await   _giftReadRepository.GetListDemandeValider(request.UserId, cancellationToken);
        }
    }
}
