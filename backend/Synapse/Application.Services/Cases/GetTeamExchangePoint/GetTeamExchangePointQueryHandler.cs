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

namespace Application.Services.Cases.GetTeamExchangePoint
{
    public class GetTeamExchangePointQueryHandler : IRequestHandler<GetTeamExchangePointQuery, object>
    {
        private readonly ISynapseContext _synapseContext;

        public GetTeamExchangePointQueryHandler(ISynapseContext synapseContext)
        {
            _synapseContext = synapseContext;
        }
        public async Task<object> Handle(GetTeamExchangePointQuery request, CancellationToken cancellationToken)
        {
           
            var deps = await _synapseContext.Departments.ToListAsync(cancellationToken);
            var userSender = await _synapseContext.Users
               .Include(x => x.Function)
               .ThenInclude(x => x.Department)
               .Where(x => x.Id == request.Id)
               .SingleOrDefaultAsync(cancellationToken);
            if (request.IsAdmin)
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
            var ListAlluser = await _synapseContext.Users
                .Include(x => x.Function)
                .ThenInclude(x => x.Department)
                .ToListAsync(cancellationToken);
            //var users = await _synapseContext.Users.Include(x=>x.Function).ThenInclude(x=>x.Department).Where().ToListAsync(cancellationToken);
            var dates = new FiltreDate();
            dates.getDateFiltre(request.Year, request.Quarter);
            var recs = await _synapseContext.Recognitions.Where(x=>x.CreatedDate>dates.startDate && x.CreatedDate<dates.endDate).ToListAsync(cancellationToken);
            var dicx = new List<ExchangeRow>();

            var points = 0;
            var recTeamRecived = new List<Recognition>();
            var recTeamSend = new List<Recognition>();
            foreach (var u in Listuser)
            {
                
                    recTeamRecived.AddRange(recs.Where(x =>x.UserId == u.Id).ToList());
                    recTeamSend.AddRange(recs.Where(x => x.UserId == u.Id).ToList());

            }
            foreach(var departement in deps)
            {
                var pts = 0;
                var Userdep = ListAlluser.Where(x=>x.Function.DepartmentId==departement.Id);
                var AllrecWithDep = new List<Recognition>();
                foreach (var user in Userdep)
                {
                    var recSendTo = recTeamRecived.Where(x => x.SenderId == user.Id).ToList();
                    var recRecivedFrom = recTeamSend.Where(x => x.UserId == user.Id).ToList();
                    AllrecWithDep.AddRange(recSendTo);
                    AllrecWithDep.AddRange(recRecivedFrom);
                }
                foreach (var item in AllrecWithDep)
                {
                    pts += item.PointsNumber;
                }
                var items = new ExchangeRow()
                {
                    team = departement.Code,
                    value = pts
                };
                dicx.Add(items);


            };
            var resulat = dicx.OrderByDescending(x => x.value).Take(5);
            return resulat;
                            
        }
    }
    public class ExchangeRow
    {
        public string team { get; set; }
        public int value { get; set; }
    }
   
}
