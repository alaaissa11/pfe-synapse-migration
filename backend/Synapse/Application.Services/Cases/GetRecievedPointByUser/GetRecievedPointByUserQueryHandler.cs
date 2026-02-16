using Application.Services.ExternalServices.FiltreDate;
using Domain.Entities;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetRecievedPointByUser
{
    public class GetRecievedPointByUserQueryHandler : IRequestHandler<GetRecievedPointByUserQuery, object>
    {
        private readonly ISynapseContext _synapseContext;

        public GetRecievedPointByUserQueryHandler(ISynapseContext synapseContext)
        {
            _synapseContext = synapseContext;
        }
        public async Task<object> Handle(GetRecievedPointByUserQuery request, CancellationToken cancellationToken)
        {
            var userSender = await _synapseContext.Users
                .Include(x => x.Function)
                .ThenInclude(x => x.Department)
                .Where(x => x.Id == request.Id)
                .SingleOrDefaultAsync(cancellationToken);
            if (request.IsAdmin==false)
            {
                if (userSender == null)
                    return null;
            }
            List<User> Listuser = new List<User>();
            if(request.IsAdmin)
            {
                Listuser = await _synapseContext.Users
               .Include(x => x.Function)
               .ThenInclude(x => x.Department)
               .Where(x => x.Function.Department.Id == request.Id && !x.IsDeleted).OrderBy(x => x.Nom)
               .ToListAsync(cancellationToken);
            }else
            {
                Listuser = await _synapseContext.Users
                .Include(x => x.Function)
                .ThenInclude(x => x.Department)
                .Where(x => x.Function.Department.Id == userSender.Function.Department.Id && !x.IsDeleted).OrderBy(x => x.Nom)
                .ToListAsync(cancellationToken);
            }
            
            var listRecType = await _synapseContext.RecognitionTypes
                .ToListAsync(cancellationToken);
            var dates = new FiltreDate();
            dates.getDateFiltre(request.Year, request.Quarter);
            var recs = await _synapseContext.Recognitions.Where(x => x.CreatedDate > dates.startDate && x.CreatedDate < dates.endDate).ToListAsync(cancellationToken);

            var resultatfinal = new List<Dictionary<string, string>>();
            foreach (var user in Listuser)
            {

                var resultatdic = new Dictionary<string, string>();
                var first = new ReturnedJson()
                {
                    Key = "collab",
                    value = user.Nom+" "+user.Prenom
                };
                resultatdic.Add(first.Key, first.value); 
                foreach (var type in listRecType)
                {
                    var next = new ReturnedJson()
                    {
                        Key = type.Libelle,
                        value = ""
                    };
                    var rec = recs.Where(x => x.UserId == user.Id && x.RecognitionTypeId == type.Id).ToList();
                    int count = 0;
                    foreach (var item in rec)
                    {
                        count += item.PointsNumber;
                    }
                    next.value = count.ToString();
                    resultatdic.Add(next.Key,next.value);
                }
                resultatfinal.Add(resultatdic);
            }

            return resultatfinal;

        }
    }
    public class ReturnedJson
    {
        public string Key { get; set; }
        public string value { get; set; }
    }
}
