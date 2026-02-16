using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListDemandeValiderByUser
{
    public class GetListDemandeValiderByUserQuery :IRequest<List<GiftHistorique>>
    {
        public Guid UserId { get; set; }

        public GetListDemandeValiderByUserQuery(Guid userId)
        {
            UserId = userId;
        }
    }
}
