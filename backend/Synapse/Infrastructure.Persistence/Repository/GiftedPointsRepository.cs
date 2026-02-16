using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class GiftedPointsRepository : Repository<GiftedPoints>, IGiftedPointsRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public GiftedPointsRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
