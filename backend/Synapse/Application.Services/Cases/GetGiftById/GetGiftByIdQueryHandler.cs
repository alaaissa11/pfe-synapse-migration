using MediatR;
using Microsoft.Extensions.Configuration;
using Queries.Data;
using Queries.Inferface;
using Queries.Services.Helpers;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetGiftById
{
    public class GetGiftByIdQueryHandler : IRequestHandler<GetGiftByIdQuery, GiftRow>
    {
        private readonly IGiftReadRepository _giftReadRepository;
        private IConfiguration _configuration;
        private readonly IConnecteurService _connecteurService;

        public GetGiftByIdQueryHandler(IGiftReadRepository giftReadRepository, IConfiguration configuration, IConnecteurService connecteurService)
        {
            _giftReadRepository = giftReadRepository;
            _configuration = configuration;
            _connecteurService = connecteurService;
        }

        public async Task<GiftRow> Handle(GetGiftByIdQuery request, CancellationToken cancellationToken)
        {

            string path = EnvirementVarriableHelper.GetGiftsPath(_configuration);


            GiftRow gift = await _giftReadRepository.GetGiftById(request.GiftId, cancellationToken);
            if (gift == null)
            {
                return null;
            }

            else if (gift.Icon != null)
            {
                string fielsUrl = await _connecteurService.GetUrlFile(path + gift.Icon);
                if (fielsUrl != null)
                {
                    gift.Icon = fielsUrl;
                }

            }



            return gift;
        }
    }
}
