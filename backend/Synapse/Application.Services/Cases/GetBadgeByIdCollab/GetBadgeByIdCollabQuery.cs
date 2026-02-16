using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetBadgeByIdCollab
{
    public class GetBadgeByIdCollabQuery :IRequest<object>
    {
        public GetBadgeByIdCollabQuery(Guid idUser)
        {
            IdUser = idUser;
        }

        public Guid IdUser { get; set; }
    }
}
