using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class ObjectifRepository
   : Repository<Objectif>, IObjectifRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public ObjectifRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
