using Application.Services.ExternalServices.FiltreDate;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetSenderPointByUserName
{
    public class GetSenderPointByUserNameQueryHandler:IRequestHandler<GetSenderPointByUserNameQuery,object>
    {
        private readonly ISynapseContext _synapseContext;

        public GetSenderPointByUserNameQueryHandler(ISynapseContext synapseContext)
        {
            _synapseContext = synapseContext;
        }
        public async Task<object> Handle(GetSenderPointByUserNameQuery request, CancellationToken cancellationToken)
        {
            var userSender = await _synapseContext.Users
                .Include(x => x.Function)
                .ThenInclude(x => x.Department)
                .Where(x => x.Id == request.Id)
                .SingleOrDefaultAsync(cancellationToken);
            if (userSender == null)
                return null;
            var Listuser = await _synapseContext.Users
                .Include(x => x.Function)
                .ThenInclude(x => x.Department)
                .Where(x => x.Function.Department.Id == userSender.Function.Department.Id && !x.IsDeleted).OrderBy(x => x.Nom)
                .ToListAsync(cancellationToken);
            var listRecType = await _synapseContext.RecognitionTypes
                .ToListAsync(cancellationToken);
            var resultatfinal = new List<Dictionary<string, string>>();
            var dates = new FiltreDate();
            dates.getDateFiltre(request.Year, request.Quarter);
            var recs = await _synapseContext.Recognitions.Where(x => x.CreatedDate > dates.startDate && x.CreatedDate < dates.endDate).ToListAsync(cancellationToken);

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
                    var rec = recs.Where(x => x.SenderId == user.Id && x.RecognitionTypeId == type.Id).ToList();
                    int count = 0;
                    foreach (var item in rec)
                    {
                        count += item.PointsNumber;
                    }
                    next.value = count.ToString();
                    resultatdic.Add(next.Key, next.value);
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
