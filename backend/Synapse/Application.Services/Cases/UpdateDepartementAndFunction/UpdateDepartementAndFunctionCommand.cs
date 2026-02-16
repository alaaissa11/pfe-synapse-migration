using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.UpdateDepartementAndFunction
{
    public class UpdateDepartementAndFunctionCommand : IRequest<List<DepartmentDetails>>
    {
        public Guid DepartementId { get; set; }
        public string Code { get; set; }
        public string Description { get; set; }
        public List<FunctionUpdateRequest> Functions { get; set; }

        public UpdateDepartementAndFunctionCommand(Guid departementId, string code, string description, List<FunctionUpdateRequest> functions)
        {
            DepartementId = departementId;
            Code = code;
            Description = description;
            Functions = functions;
        }
    }
     
     
}
