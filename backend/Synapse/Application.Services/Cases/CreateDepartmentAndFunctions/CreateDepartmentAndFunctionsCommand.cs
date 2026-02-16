using Domain.Entities;
using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;

namespace Application.Services.Cases.CreateDepartmentAndFunctions
{
    public class CreateDepartmentAndFunctionsCommand : IRequest<List<DepartmentDetails>>
    {
        public string Code { get; set; }
        public string Description { get; set; }
        public List<FunctionAddRequest> Functions { get; set; }

        public CreateDepartmentAndFunctionsCommand(string code, string description, List<FunctionAddRequest> functions)
        {
            Code = code;
            Description = description;
            Functions = functions;
        }

        internal Department ToEntityDepartement()
        {
            return new Department
            {
                Code = Code,
                Libelle = Description,
            };

        }
      

    }
}
