using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class RecognitionEventRepository
    : Repository<RecognitionEvent>, IRecognitionEventRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public RecognitionEventRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
