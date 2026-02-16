using Application.Services.Cases.CreateDepartment;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests
{
    public class CreateDepartmentRequest
    {
        public string Code { get; set; }
        public string Libelle { get; set; }
        internal CreateDepartmentCommand ToCommand()
        {
            return new CreateDepartmentCommand
            {
                Code = Code,
                Libelle = Libelle
            };
        }
    }
}
