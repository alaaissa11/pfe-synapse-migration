using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class PointRepository : Repository<Domain.Entities.Point>, IPointRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public PointRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
