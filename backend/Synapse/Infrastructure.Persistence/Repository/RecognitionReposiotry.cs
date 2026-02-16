using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class RecognitionReposiotry : Repository<Recognition>, IRecognitionReposiotry
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public RecognitionReposiotry(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
