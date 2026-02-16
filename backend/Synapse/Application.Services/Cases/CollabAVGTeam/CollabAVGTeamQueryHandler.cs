using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using Application.Services.ExternalServices.FiltreDate;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using static Application.Services.Cases.GetRecivedPointByTeam.GetRecivedPointByTeamQueryHandler;

namespace Application.Services.Cases.CollabAVGTeam
{
    public class CollabAVGTeamQueryHandler : IRequestHandler<CollabAVGTeamQuery, object>
    {
        private readonly ISynapseContext _synapseContext;

        public CollabAVGTeamQueryHandler(ISynapseContext synapseContext)
        {
            _synapseContext = synapseContext;
        }
        public async  Task<object> Handle(CollabAVGTeamQuery request, CancellationToken cancellationToken)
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
                .Where(x => x.Function.Department.Id == userSender.Function.Department.Id)
                .ToListAsync(cancellationToken);
            var listRecType = await _synapseContext.RecognitionTypes
                .ToListAsync(cancellationToken);
            var dates = new FiltreDate();
            dates.getDateFiltre(request.Year, request.Quarter);
            var recs = await _synapseContext.Recognitions.Where(x => x.CreatedDate > dates.startDate && x.CreatedDate < dates.endDate).ToListAsync(cancellationToken);

            var resultat = new List<TypePointAVG>();
            if(request.type==1)
            {
                foreach (var typeRec in listRecType)
                {
                    var res = new TypePointAVG();
                    res.label = typeRec.Libelle;
                    res.teamPoints = 0;
                    var somme = 0;
                    foreach (var user in Listuser)
                    {

                        var rec =  recs.Where(x => x.UserId == user.Id && x.RecognitionTypeId == typeRec.Id).ToList();
               
                        foreach (var item in rec)
                        {
                            res.teamPoints += item.PointsNumber;
                        }
                       

                    }
                    var recuser = recs.Where(x => x.UserId == request.Id && x.RecognitionTypeId == typeRec.Id).ToList();

                    foreach (var item in recuser)
                    {
                        somme += item.PointsNumber;
                    }
                    res.teamPoints = res.teamPoints / Listuser.Count;
                    res.collabPoints = somme;

                    resultat.Add(res);
                }
            }
            if(request.type==0)
            {
                foreach (var typeRec in listRecType)
                {
                    var res = new TypePointAVG();
                    res.label = typeRec.Libelle;
                    res.teamPoints = 0;
                    var somme = 0;
                    foreach (var user in Listuser)
                    {

                        var rec = recs.Where(x => x.SenderId == user.Id && x.RecognitionTypeId == typeRec.Id).ToList();
                       
                        foreach (var item in rec)
                        {
                            res.teamPoints += item.PointsNumber;
                        }

                      

                    }
                    var recuser = recs.Where(x => x.SenderId == request.Id && x.RecognitionTypeId == typeRec.Id).ToList();

                    foreach (var item in recuser)
                    {
                        somme += item.PointsNumber;
                    }
                    res.teamPoints = res.teamPoints / Listuser.Count;
                    res.collabPoints = somme;
                    resultat.Add(res);
                }
            }
            

            return resultat;
        }
    }
    public class TypePointAVG
    {
        public string label { get; set; }
        public int teamPoints { get; set; }
        public int collabPoints { get; set; }
    }

}
