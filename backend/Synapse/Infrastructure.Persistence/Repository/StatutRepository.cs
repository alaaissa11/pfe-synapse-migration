using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class StatutRepository : Repository<Statut>, IStatutRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public StatutRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
