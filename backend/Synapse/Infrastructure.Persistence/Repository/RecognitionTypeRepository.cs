using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class RecognitionTypeRepository : Repository<RecognitionType>, IRecognitionTypeRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public RecognitionTypeRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
