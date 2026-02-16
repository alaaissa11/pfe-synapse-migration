using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListCollabByUserId
{
    public class GetListCollabByUserIdQuery :IRequest<List<UserModel>>
    {
        public Guid Id { get; set; }

        public GetListCollabByUserIdQuery(Guid id)
        {
            Id = id;
        }
    }

}
