using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListUserByDepartment
{
    public class GetUserByIdDepartementCommandHandler : IRequestHandler<GetUserByIdDepartementCommand, object>
    {
        private readonly ISynapseContext _synapseContext;

        public GetUserByIdDepartementCommandHandler(ISynapseContext synapseContext)
        {
            _synapseContext = synapseContext;
        }

        public async Task<object> Handle(GetUserByIdDepartementCommand request, CancellationToken cancellationToken)
        {
            var list = await _synapseContext.Users.Include(x=>x.Function).ToListAsync(cancellationToken);
            List<object> res = new List<object>();
            foreach (var user in list)
            {
                if(user.Function.DepartmentId==request.Id)
                res.Add(new
                {
                    Id=user.Id,
                    Nom = user.Nom,
                    Prenom = user.Prenom,

                });
            }
            return res;
        }
    }
}
