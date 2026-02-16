using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class  DemandeGiftShopRepository : Repository<DemandeGiftShop>, IDemandeGiftShopRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public  DemandeGiftShopRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
