using Application.Services.Cases.CreateDepartmentAndFunctions;
using Queries.Data;
using System.Collections.Generic;

namespace API.Requests.Function
{
    public class CreateDepartmentAndFunctionsRequest
    {
        public string Code { get; set; }
        public string Description { get; set; }
        public List<FunctionAddRequest>? Functions { get; set; }

        // CreateDepartmentAndFunctionsCommand
        internal CreateDepartmentAndFunctionsCommand ToCommand()
        {
            return new CreateDepartmentAndFunctionsCommand
           (
               Code = Code,
                Description = Description,
                Functions = Functions
            );
        }
    }
}
