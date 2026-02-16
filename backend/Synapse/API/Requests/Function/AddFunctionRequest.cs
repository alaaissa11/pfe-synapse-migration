using Application.Services.Cases.CreateFunction;
using System;

namespace API.Requests.Function
{
    public class AddFunctionRequest
    {

        public string Description { get; set; }
        /// <summary>
        /// [0] : Admin
        /// [1] : Manager
        /// [2] : Employee
        /// </summary>
        public int ResponsabilityLevel { get; set; }
        public Guid DepartementId { get; set; }

        internal CreateFunctionCommand ToCommand()
        {
            return new CreateFunctionCommand
              (Description = Description,
                 ResponsabilityLevel = ResponsabilityLevel,
                  DepartementId = DepartementId
            );
        }
    }
}
