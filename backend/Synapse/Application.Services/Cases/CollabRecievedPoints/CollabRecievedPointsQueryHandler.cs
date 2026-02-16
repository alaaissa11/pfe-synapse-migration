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

namespace Application.Services.Cases.CollabRecievedPoints
{
    public class CollabRecievedPointsQueryHandler : IRequestHandler<CollabRecievedPointsQuery, object>
    {
        private readonly ISynapseContext _synapseContext;

        public CollabRecievedPointsQueryHandler(ISynapseContext synapseContext)
        {
            _synapseContext = synapseContext;
        }
        public async Task<object> Handle(CollabRecievedPointsQuery request, CancellationToken cancellationToken)
        {
            var user = await _synapseContext.Users.Where(x => x.Id == request.Id).SingleOrDefaultAsync(cancellationToken);
            if (user == null)
                return null;
            var alluser = await _synapseContext.Users.ToListAsync(cancellationToken);
            var dates = new FiltreDate();
            dates.getDateFiltre(request.Year, request.Quarter);
            var recs = await _synapseContext.Recognitions.Where(x => x.CreatedDate > dates.startDate && x.CreatedDate < dates.endDate).ToListAsync(cancellationToken);

            if (request.Type==0)
            {
               
                var rec = recs.Where(x => x.UserId == user.Id).ToList();
                var resultatfinal = new List<ResponseRow>();

                foreach (var u in alluser)
                {
                    var itemDic = new ResponseRow();
                    itemDic.Collab = u.Nom+" "+u.Prenom;
                    var recss = rec.Where(x => x.SenderId == u.Id).ToList();
                    int count = 0;
                    foreach (var item in recss)
                    {
                        count += item.PointsNumber;
                    }
                    itemDic.Points = count;
                    resultatfinal.Add(itemDic);
                }
                var resultat = new List<ResponseRow>();
                foreach (var i in resultatfinal.ToList())
                {
                    if(i.Points != 0)
                    {
                        resultat.Add(i);
                    }
                }
                return resultat.OrderByDescending(x => x.Points).Take(5); 
            }
            if(request.Type==1)
            {
                var recsend =recs.Where(x => x.SenderId == user.Id).ToList();
                var resultatfinal = new List<ResponseRow>();

                foreach (var u in alluser)
                {
                    var itemDic = new ResponseRow();
                    itemDic.Collab = u.Nom + " " + u.Prenom;
                    var rec = recsend.Where(x => x.UserId == u.Id).ToList();
                    int count = 0;
                    foreach (var item in rec)
                    {
                        count += item.PointsNumber;
                    }
                    itemDic.Points = count;
                    resultatfinal.Add(itemDic);
                }
                var resultat = new List<ResponseRow>();
                foreach (var i in resultatfinal.ToList())
                {
                    if (i.Points != 0)
                    {
                        resultat.Add(i);
                    }
                }
                return resultat.OrderByDescending(x => x.Points).Take(5) ;
              
            }

            return null;





        }
    }

    public class ResponseRow
    {
        public int Points { get; set; }
        public string Collab { get; set; }
    }
}
