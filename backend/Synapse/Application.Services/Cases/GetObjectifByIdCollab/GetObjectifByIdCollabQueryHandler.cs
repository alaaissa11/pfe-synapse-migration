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

namespace Application.Services.Cases.GetObjectifByIdCollab
{
    public class GetObjectifByIdCollabQueryHandler : IRequestHandler<GetObjectifByIdCollabQuery, List<ObjectRow>>
    {
        private readonly IObjectifReadRepository _objectReadRepository;
        private readonly ISynapseContext _synapseContext;
        private readonly IConnecteurService _connecteurService;
        private readonly IUserReadRepository _userReadRepository;

        public GetObjectifByIdCollabQueryHandler(IObjectifReadRepository objectReadRepository, ISynapseContext synapseContext, IConnecteurService connecteurService, IUserReadRepository userReadRepository)
        {
            _objectReadRepository = objectReadRepository;
            _synapseContext = synapseContext;
            _connecteurService = connecteurService;
            _userReadRepository = userReadRepository;
        }

        public async Task<List<ObjectRow>> Handle(GetObjectifByIdCollabQuery request, CancellationToken cancellationToken)
        {
            string urlBadge = "";
            List<Objectif> objs = await _objectReadRepository.GetObjectifByIdCollab(request.Id, cancellationToken);
            if(objs==null)
            {
                return null;
            }
            List<SimpleUser> AllUsers = await _userReadRepository.GetUserDetails(cancellationToken);

            List<ObjectRow> listObject = new List<ObjectRow>();
            foreach(var obj in objs)
            {
                urlBadge = "";
                try
                {
                    List<TaskRow> list = new List<TaskRow>();
                    var userSender = _synapseContext.Users.Include(x => x.Function).ThenInclude(x => x.Department).Where(x => x.Id == obj.UserSenderId).SingleOrDefault();
                    var userSenderInfo = new UserRows()
                    {
                        Id = userSender.Id,
                        Nom = userSender.Nom,
                        prenom = userSender.Prenom,
                        Function = userSender.Function.Description,
                        department = userSender.Function.Department.Libelle

                    };
                    var userRec = _synapseContext.Users.Include(x => x.Function).ThenInclude(x => x.Department).Where(x => x.Id == obj.UserId).SingleOrDefault();
                    var userRecinfo = new UserRows()
                    {
                        Id = userRec.Id,
                        Nom = userRec.Nom,
                        prenom = userRec.Prenom,
                        Function = userRec.Function.Description,
                        department = userRec.Function.Department.Libelle

                    };

                    foreach (var item in obj.TaskObjectifs)
                    {
                        var ts = _synapseContext.Tasks.Where(x => x.Id == item.TaskId).SingleOrDefault();
                        TaskRow taskRow = new TaskRow()
                        {
                            Id = ts.Id,
                            Description = ts.Description,
                            Points = ts.Points,
                            Done=item.Done
                        };
                        list.Add(taskRow);
                    }
                    if (obj.Badge)
                    {
                        string  icone = obj.TaskObjectifs.First().Task.Skill.Icon;
                         urlBadge = await _connecteurService.GetUrlFile(icone);
                    }
                    var listcomment = _synapseContext.CommentaireObjectifs.Where(x => x.ObjectfId == obj.Id).OrderBy(x => x.CreatedDate).ToList();
                    var listCommentRow = new List<CommentRow>();
                    foreach (var c in listcomment)
                    {
                        SimpleUser username = AllUsers.Where(x => x.UserId == c.WriterId).FirstOrDefault();
                        var cr = new CommentRow();
                        cr.date = c.CreatedDate;
                        cr.Description = c.Description;
                        cr.userName = username.Prenom + " " + username.Nom;
                        cr.pic = username.ProfilePicture;
                        listCommentRow.Add(cr);

                    }
                    var res = new ObjectRow()
                    {
                        Id = obj.Id,
                        Badge = urlBadge,
                        Nom = obj.Nom,
                        Comment = obj.Comment,
                        DeadLine = obj.DeadLine,
                        DeadLineBeta= DateTimeOffset.Parse(obj.DeadLine),
                        Description = obj.Description,
                        Libelle = obj.Libelle,
                        UserRec = userRecinfo,
                        UserSender = userSenderInfo,
                        Note = obj.Note,
                        IsClosed = obj.IsClosed,
                        Points = obj.Points,
                        Tasks = list,
                        listComment=listCommentRow

                    };
                    listObject.Add(res);
                }
                catch
                {
                    continue;
                }
               
            };
            // tri with deadline
            var retour = new List<ObjectRow>();
            var liveObj = new List<ObjectRow>();
            var expiredObj = new List<ObjectRow>();
            foreach(var item in listObject)
            {
                if(DateTimeOffset.Compare(DateTimeOffset.Now,item.DeadLineBeta)>0)
                {
                    expiredObj.Add(item);
                }
                else
                {
                    liveObj.Add(item);
                }
            }
            retour.AddRange(liveObj.OrderBy(x => x.DeadLineBeta).ToList());
            retour.AddRange(expiredObj.OrderByDescending(x=>x.DeadLineBeta).ToList());

            return retour;
        }
    }
}
