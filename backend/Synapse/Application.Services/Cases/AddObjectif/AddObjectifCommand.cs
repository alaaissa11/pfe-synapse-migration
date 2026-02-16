using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.AddObjectif
{
    public class AddObjectifCommand :IRequest<Guid>
    {
        public AddObjectifCommand(string note, string points, string comment, string deadLine, bool badge, Guid? userId, List<Guid> taskIds, Guid userSenderId, bool isClosed, string nom)
        {
            Note = note;
            Points = points;
            Comment = comment;
            DeadLine = deadLine;
            Badge = badge;
            UserId = userId;
            TaskIds = taskIds;
            UserSenderId = userSenderId;
            IsClosed = isClosed;
            Nom = nom;
        }
        public Guid UserSenderId { get; set; }
        public string Note { get; set; }
        public string Nom { get; set; }
        public string Points { get; set; }
        public string Comment { get; set; }
        public string DeadLine { get; set; }
        public Boolean Badge { get; set; }
        public Boolean IsClosed { get; set; }
        public Nullable<Guid> UserId { get; set; }
        public List<Guid> TaskIds { get; set; }
    }
}
