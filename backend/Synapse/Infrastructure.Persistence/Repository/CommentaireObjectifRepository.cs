using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;

namespace Infrastructure.Persistence.Repository
{
    public class CommentaireObjectifRepository : Repository<CommentaireObjectif>, ICommentaireObjectifRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public CommentaireObjectifRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
