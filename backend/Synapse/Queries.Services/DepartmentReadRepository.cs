using Domain.Entities;
using Infrastructure.Persistence;
using Microsoft.EntityFrameworkCore;
using Queries.Data;
using Queries.Inferface;
using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Services
{
    public class DepartmentReadRepository : ReadOnlyRepository<Department>, IDepartmentReadRepository
    {
        private ISynapseContext _synapseContext;


        public DepartmentReadRepository(ISynapseContext synapseContext) : base(synapseContext)
        {
            _synapseContext = synapseContext;

        }

        public Task<DepartmentRow> GetDepartmentById(Guid departmentId, CancellationToken cancellationToken)
        {
            try
            {
                return _synapseContext.Departments
                         .Where(x => x.Id == departmentId)
                         .Select(x => new DepartmentRow
                         {
                             Id = x.Id,
                             Code = x.Code,
                             Libelle = x.Libelle,
                         }).FirstOrDefaultAsync(cancellationToken);
            }
            catch (Exception)
            {

                throw;
            }
        }

        public async Task<List<DepartmentRow>> GetAllDepartments(CancellationToken cancellationToken)
        {
            return await _synapseContext.Departments
                .Select(x => new DepartmentRow
                {
                    Id = x.Id,
                    Code = x.Code,
                    Libelle = x.Libelle,
                })
                .ToListAsync(cancellationToken);
        }

        public async Task<List<DepartmentDetails>> ListDepartmentDetails(CancellationToken cancellationToken)
        {
            return await _synapseContext.Departments
                 .Include(x => x.Functions)
                 .Select(x => new DepartmentDetails
                 {
                     Id = x.Id,
                     Code = x.Code,
                     Description = x.Libelle,
                     Functions = x.Functions.Select(y => new FunctionDetails
                     {
                         IdFunction = y.Id,
                         Nom = y.Description,
                         ResponsabilityLevel = y.ResponsabiltyLevel

                     }).ToList()


                 }).ToListAsync();
        }
    }
}
