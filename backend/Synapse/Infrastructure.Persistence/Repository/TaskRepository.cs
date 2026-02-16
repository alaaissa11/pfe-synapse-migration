using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class TaskRepository : Repository<Domain.Entities.Task>, ITaskRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public TaskRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
