using MediatR;
using Queries.Data;
using Queries.Inferface;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetDepartmentbyId
{
    public class GetDepartmentbyIdQueryHandler : IRequestHandler<GetDepartmentbyIdQuery,DepartmentRow>
    {
        private readonly IDepartmentReadRepository  _departmentReadRepository ;

        public GetDepartmentbyIdQueryHandler(IDepartmentReadRepository departmentReadRepository)
        {
            _departmentReadRepository = departmentReadRepository;
        }

        public async Task<DepartmentRow>  Handle(GetDepartmentbyIdQuery request, CancellationToken cancellationToken)
        {
            return await _departmentReadRepository.GetDepartmentById(request.DepartmentId, cancellationToken);
        }
    }
}
