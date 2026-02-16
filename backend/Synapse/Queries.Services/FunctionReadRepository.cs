using Domain.Entities;
using Infrastructure.Persistence;
using Microsoft.EntityFrameworkCore;
using Queries.Data;
using Queries.Inferface;
using Synapse.Application.Core;
using System;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Services
{
    public class FunctionReadRepository : ReadOnlyRepository<Function>, IFunctionReadRepository
    {
        private ISynapseContext _synapseContext;


        public FunctionReadRepository(ISynapseContext synapseContext) : base(synapseContext)
        {
            _synapseContext = synapseContext;

        }

        public async Task<FunctionData> GetFunctionById(Guid FunctionId, CancellationToken cancellationToken)
        {
            return await _synapseContext.Functions
                 .Include(x => x.Department)
                 .Where(x => x.Id == FunctionId)
                 .Select(x => new FunctionData
                 {
                     Id = x.Id,
                     Description = x.Description,
                     ResponsabilityLevel = x.ResponsabiltyLevel,
                     department = new DepartmentRow
                     {
                         Id = x.Department.Id,
                         Code = x.Department.Code,
                         Libelle = x.Department.Libelle,
                     }
                 })
                 .FirstOrDefaultAsync();
        }
    }
}
