using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class FileRepository
  : Repository<File>, IFileRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public FileRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
