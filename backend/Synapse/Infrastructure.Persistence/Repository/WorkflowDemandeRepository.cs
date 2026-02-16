using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class  WorkflowDemandeRepository : Repository<WorkflowDemande>, IWorkflowDemandeRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public  WorkflowDemandeRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
