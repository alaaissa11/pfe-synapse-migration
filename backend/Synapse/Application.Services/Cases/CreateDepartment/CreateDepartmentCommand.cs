using Domain.Entities;
using MediatR; 
using System; 

namespace Application.Services.Cases.CreateDepartment
{
    public class CreateDepartmentCommand : IRequest<Guid>
    {
      
        public  string  Code { get; set; } 
        public  string  Libelle { get; set; } 

        internal Department toEntity()
        {
            return new Department
            {
           Code=Code,
           Libelle=Libelle
            };
        } 
    }
}
