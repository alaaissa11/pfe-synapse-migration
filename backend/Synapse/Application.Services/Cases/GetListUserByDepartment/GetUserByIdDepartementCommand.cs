using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListUserByDepartment
{
    public class GetUserByIdDepartementCommand : IRequest<object>
    {
        public GetUserByIdDepartementCommand(Guid id)
        {
            Id = id;
        }

        public Guid Id { get; set; }
    }
}
