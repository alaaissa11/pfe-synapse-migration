using Application.Services.Cases.UpdateDepartementAndFunction;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests.Function
{
    public class UpdateDepartmentAndFunctions
    {
        public Guid DepartementId { get; set; }
        public string Code { get; set; }
        public string Description { get; set; }
        public List<FunctionUpdateRequest> Functions { get; set; }

        internal UpdateDepartementAndFunctionCommand ToCommand()
        {
            return new UpdateDepartementAndFunctionCommand(DepartementId, Code, Description, Functions);
        }
        //

    }
}
