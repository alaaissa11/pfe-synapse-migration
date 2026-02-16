using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetFunctionById
{
    public class GetFunctionByIdQuery :IRequest<FunctionData>
    {
        public Guid Id { get; set; }

        public GetFunctionByIdQuery(Guid id)
        {
            Id = id;
        }
    }
}
