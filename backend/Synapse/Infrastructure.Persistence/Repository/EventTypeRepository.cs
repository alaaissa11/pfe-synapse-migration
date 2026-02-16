using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class EventTypeRepository : Repository<EventType>, IEventTypeRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public EventTypeRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}

