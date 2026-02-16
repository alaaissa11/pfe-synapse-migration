using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using MediatR;
using Queries.Inferface;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.DeleteGift
{
    public class DeleteGiftCommandHandler : IRequestHandler<DeleteGiftCommand, bool>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private ISynapseContext _synapseContext;
        private readonly IGiftReadRepository _giftReadRepository;

        public DeleteGiftCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, ISynapseContext synapseContext, IGiftReadRepository giftReadRepository)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _synapseContext = synapseContext;
            _giftReadRepository = giftReadRepository;
        }

        public async Task<bool> Handle(DeleteGiftCommand request, CancellationToken cancellationToken)
        {

            var demandeGiftShops = (await _giftReadRepository.GetListDemandeEnCoursByGiftId(request.GiftId, cancellationToken)).ToList();
            if (demandeGiftShops.Count > 0)
            {
                return false;
            }
            else
            {
                GiftShop entity = await _synapseUnitOfWork.GiftShopRepository.FindAsync(cancellationToken, request.GiftId);
                //entity.IsDeleted = true;
                // await _synapseUnitOfWork.GiftShopRepository.UpdateAsync(entity, cancellationToken);
                //await _synapseUnitOfWork.SaveAsync(cancellationToken);
                var isDeleted = await _giftReadRepository.DeleteAsync(entity, cancellationToken);

                return isDeleted;

            }
        }
    }
}
