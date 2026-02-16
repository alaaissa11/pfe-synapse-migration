
using Domain.Entities;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Inferface
{
    public interface IDepartmentReadRepository
    {
        Task<DepartmentRow> GetDepartmentById(Guid departmentId, CancellationToken cancellationToken); 
        Task<List<DepartmentRow>> GetAllDepartments(CancellationToken cancellationToken);
        Task<List<DepartmentDetails>> ListDepartmentDetails(CancellationToken cancellationToken);



    }
}
