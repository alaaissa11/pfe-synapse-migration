using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetObjectifByIdCollab
{
    public class GetObjectifByIdCollabQuery : IRequest<List<ObjectRow>>
    {
        public GetObjectifByIdCollabQuery(Guid id)
        {
            Id = id;
        }

        public Guid Id { get; set; }
    }
}
