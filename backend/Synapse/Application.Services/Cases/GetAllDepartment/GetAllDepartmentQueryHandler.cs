using MediatR;
using Queries.Data;
using Queries.Inferface;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetAllDepartment
{
    public class GetAllDepartmentQueryHandler : IRequestHandler<GetAllDepartmentQuery, IEnumerable<DepartmentDetails>>
    {
        private readonly IDepartmentReadRepository _departmentReadRepository;

        public GetAllDepartmentQueryHandler(IDepartmentReadRepository departmentReadRepository)
        {
            _departmentReadRepository = departmentReadRepository;
          
        }

        public async Task<IEnumerable<DepartmentDetails>> Handle(GetAllDepartmentQuery request, CancellationToken cancellationToken)
        {
         
            return await _departmentReadRepository.ListDepartmentDetails(cancellationToken);

        }

    }
}
