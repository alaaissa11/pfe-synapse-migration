using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class CollectedPointsRepository : Repository<CollectedPoints>, ICollectedPointsRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public CollectedPointsRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
