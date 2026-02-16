using Domain.Entities;
using Domain.Interfaces;
using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Infrastructure.Persistence.Repository
{
  public  class GivebalePointRepository : Repository<GivebalePoint>, IGivebalePointRepository
    {
        private readonly ISynapseContext _context;
        /// <summary>
        /// 
        /// </summary>
        /// <param name="context"></param>
        public GivebalePointRepository(ISynapseContext context)
            : base(context)
        {
            _context = context;
        }
    }
}
