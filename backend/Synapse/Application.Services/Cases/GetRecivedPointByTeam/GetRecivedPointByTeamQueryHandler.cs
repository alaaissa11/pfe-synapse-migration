using Application.Services.ExternalServices.FiltreDate;
using Domain.Entities;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Queries.Data;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetRecivedPointByTeam
{
    public class GetRecivedPointByTeamQueryHandler : IRequestHandler<GetRecivedPointByTeamQuery, object>
    {
        private readonly ISynapseContext _synapseContext;
        private readonly IRecognitionTypeReadRepository _recognitionTypeReadRepository ;

        public GetRecivedPointByTeamQueryHandler(ISynapseContext synapseContext, IRecognitionTypeReadRepository recognitionTypeReadRepository)
        {
            _synapseContext = synapseContext;
            _recognitionTypeReadRepository = recognitionTypeReadRepository;
        }

        public async Task<object> Handle(GetRecivedPointByTeamQuery request, CancellationToken cancellationToken)
        {
            User userSender = await _synapseContext.Users
                .Include(x => x.Function)
                .ThenInclude(x=>x.Department)
                .Where(x => x.Id == request.Id)
                .SingleOrDefaultAsync(cancellationToken);
            if (request.IsAdmin == false)
            {
                if (userSender == null)
                    return null;
            }
            List<User> Listuser = new List<User>();
            if (request.IsAdmin)
            {
                Listuser = await _synapseContext.Users
               .Include(x => x.Function)
               .ThenInclude(x => x.Department)
               .Where(x => x.Function.Department.Id == request.Id && !x.IsDeleted).OrderBy(x => x.Nom)
               .ToListAsync(cancellationToken);
            }
            else
            {
                Listuser = await _synapseContext.Users
                .Include(x => x.Function)
                .ThenInclude(x => x.Department)
                .Where(x => x.Function.Department.Id == userSender.Function.Department.Id && !x.IsDeleted).OrderBy(x => x.Nom)
                .ToListAsync(cancellationToken);
            }
            List<RecognitionTypeRow> listRecType = await _recognitionTypeReadRepository.GetAllRecognitionType(cancellationToken);
            FiltreDate dates = new ();
            dates.getDateFiltre(request.Year, request.Quarter);

            List<Recognition> recs = await _synapseContext.Recognitions
                .Where(x => x.CreatedDate > dates.startDate && x.CreatedDate < dates.endDate)
                .ToListAsync(cancellationToken);

            List<TypePoint> resultat = new List<TypePoint>();
            foreach(var typeRec in listRecType)
            {
                TypePoint res = new TypePoint();
                setting setting = new();
                res.name = typeRec.Libelle;
                res.value = 0;
                setting.src = typeRec.Url;
                res.bulletSettings = setting;
                foreach(var user in Listuser)
                {
                    var rec = recs.Where(x => x.UserId == user.Id && x.RecognitionTypeId==typeRec.Id).ToList();
                    foreach(var item in rec)
                    {
                        res.value += item.PointsNumber;
                    }

                }
                resultat.Add(res);
            }

            return resultat;


        }
    
      
    }
}
