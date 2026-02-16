using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class  GiftShopRepository : Repository<GiftShop>, IGiftShopRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public  GiftShopRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
