using Domain.Entities;
using MediatR;
using System;

namespace Application.Services.Cases.CreateFunction
{
    public class CreateFunctionCommand : IRequest<Guid>
    {
  
        public string Description { get; set; }
        /// <summary>
        /// Representes the Responsability of the function  : 
        /// <para>[0] : High </para>  
        /// <para>[1] : Medium </para> 
        /// <para>[2] : Low </para> 
        /// </summary> 
        public int ResponsabiltyLevel { get; set; }
        public Guid DepartementId { get; set; }

        public CreateFunctionCommand(string description, int responsabiltyLevel, Guid departementId)
        {
  
            Description = description;
            ResponsabiltyLevel = responsabiltyLevel;
            DepartementId = departementId;
        }

        internal Function ToEntity()
        {
            return new Function
            {
                
                Description = Description,
                ResponsabiltyLevel = ResponsabiltyLevel,
                DepartmentId = DepartementId
            };
        }
    }
}
