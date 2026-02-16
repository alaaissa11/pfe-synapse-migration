using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;

namespace Application.Services.Cases.GetAllDepartment
{
    public class GetAllDepartmentQuery : IRequest<IEnumerable<DepartmentDetails>>
    {
        
    }
}
