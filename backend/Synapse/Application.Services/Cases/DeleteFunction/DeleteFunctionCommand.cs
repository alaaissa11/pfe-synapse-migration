using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.DeleteFunction
{
    public class DeleteFunctionCommand :IRequest<bool>
    {
        public Guid Id { get; set; }

        public DeleteFunctionCommand(Guid id)
        {
            Id = id;
        }
    }
}
