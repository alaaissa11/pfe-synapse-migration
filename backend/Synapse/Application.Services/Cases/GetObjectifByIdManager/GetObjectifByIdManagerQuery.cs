using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetObjectifByIdManager
{
    public class GetObjectifByIdManagerQuery : IRequest<List<ObjectRow>>
    {
        public GetObjectifByIdManagerQuery(Guid id)
        {
            Id = id;
        }

        public Guid Id { get; set; }
    }
}
