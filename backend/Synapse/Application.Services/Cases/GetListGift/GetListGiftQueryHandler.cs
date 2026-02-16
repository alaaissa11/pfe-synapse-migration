using MediatR;
using Microsoft.Extensions.Configuration;
using Queries.Data;
using Queries.Inferface;
using Queries.Services.Helpers;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListGift
{
    public class GetListGiftQueryHandler : IRequestHandler<GetListGiftQuery, IEnumerable<GiftRow>>
    {
        private readonly IGiftReadRepository _giftReadRepository;
        private readonly IConnecteurService _connecteurService;
        private readonly IConfiguration _configuration;

        public GetListGiftQueryHandler(IGiftReadRepository giftReadRepository, IConnecteurService connecteurService, IConfiguration configuration)
        {
            _giftReadRepository = giftReadRepository;
            _connecteurService = connecteurService;
            _configuration = configuration;
        }

        public async Task<IEnumerable<GiftRow>> Handle(GetListGiftQuery request, CancellationToken cancellationToken)
        {
            #region PATH 

            string path = EnvirementVarriableHelper.GetGiftsPath(_configuration);

            #endregion

            List<ListObjects> fielsUrls = new List<ListObjects>();
            List<GiftRow> list = (List<GiftRow>)await _giftReadRepository.GetListGift(cancellationToken);





            return list;
        }
    }
}
