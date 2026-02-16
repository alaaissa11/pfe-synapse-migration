using Domain.Entities;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Queries.Data;
using Queries.Inferface;
using Queries.Services;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetObjectifById
{
    public class GetObjectifByIdCommandHandler : IRequestHandler<GetObjectByIdCommand, ObjectRow>
    {
        private readonly IObjectifReadRepository _objectReadRepository;
        private readonly IUserReadRepository _userReadRepository;
        private readonly ISynapseContext _synapseContext;
        private readonly IConnecteurService _connecteurService;

        public GetObjectifByIdCommandHandler(IObjectifReadRepository objectReadRepository, ISynapseContext synapseContext, IConnecteurService connecteurService, IUserReadRepository userReadRepository)
        {
            _objectReadRepository = objectReadRepository;
            _synapseContext = synapseContext;
            _connecteurService = connecteurService;
            _userReadRepository = userReadRepository;
        }

        public async Task<ObjectRow> Handle(GetObjectByIdCommand request, CancellationToken cancellationToken)
        {
            string urlBadge = "";
            Objectif obj = await _objectReadRepository.GetObjectifById(request.Id, cancellationToken);
            if (obj == null)
                return null;
            List<SimpleUser> AllUsers = await _userReadRepository.GetUserDetails(cancellationToken);
            List<TaskRow> list = new List<TaskRow>();
            try
            {
                foreach (var item in obj.TaskObjectifs)
                {
                    var ts = _synapseContext.Tasks.Where(x => x.Id == item.TaskId).SingleOrDefault();
                    TaskRow taskRow = new TaskRow()
                    {
                        Id = ts.Id,
                        Description = ts.Description,
                        Points = ts.Points,
                        Done = item.Done

                    };
                    list.Add(taskRow);
                }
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
                if (obj.Badge)
                {
                    string icone = obj.TaskObjectifs.First().Task.Skill.Icon;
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
                    DeadLineBeta = DateTimeOffset.Parse(obj.DeadLine),
                    Description = obj.Description,
                    Libelle = obj.Libelle,
                    UserRec = userRecinfo,
                    UserSender = userSenderInfo,
                    Note = obj.Note,
                    IsClosed = obj.IsClosed,
                    Points = obj.Points,
                    Tasks = list,
                    listComment = listCommentRow

                };

                return res;
            }
            catch
            {
                return null;
            }

        }
    }
}
