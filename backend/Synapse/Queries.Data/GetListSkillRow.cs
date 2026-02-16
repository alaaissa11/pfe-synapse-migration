using Domain.Entities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace Queries.Data
{
    public class GetListSkillRow
    {
     
            public Guid Id { get; set; }
            public string Icon { get; set; }
            public string IconPath { get; set; }
            public string Description { get; set; }
            public string titre { get; set; }
            public List<TaskRow> Tasks { get; set; }

    }
    public class TaskRow
    {
        public Guid Id { get; set; }
        public string Description { get; set; }
        public string Points { get; set; }
        public Boolean Done { get; set; }
    }
    public class CommentRow
    {
        public string userName { get; set; }
        public string Description { get; set; }
        public string pic { get; set; }
        public DateTimeOffset date { get; set; }
    }
    public class ObjectRow
    {
        public System.Guid Id { get; set; }
        public string Description { get; set; }
        public string Nom { get; set; }
        public string Note { get; set; }
        public string Points { get; set; }
        public string Comment { get; set; }
        public string DeadLine { get; set; }
        public DateTimeOffset DeadLineBeta { get; set; }
        public string Libelle { get; set; }
        public string Badge { get; set; }
        public List<CommentRow> listComment{get;set; }
        public Boolean IsClosed { get; set; }
        public UserRows UserSender { get; set; }
        public UserRows UserRec { get; set; }
        public List<TaskRow> Tasks { get; set; }

    }
    public class ObjectRowBeta
    {
        public System.Guid Id { get; set; }
        public string Description { get; set; }
        public string Nom { get; set; }
        public string Note { get; set; }
        public string Points { get; set; }
        public string Comment { get; set; }
        public DateTimeOffset DeadLine { get; set; }
        public string Libelle { get; set; }
        public string Badge { get; set; }
        public List<CommentRow> listComment { get; set; }
        public Boolean IsClosed { get; set; }
        public UserRows UserSender { get; set; }
        public UserRows UserRec { get; set; }
        public List<TaskRow> Tasks { get; set; }

    }
    public class UserRows
    {
        public Guid Id { get; set; }
        public string Nom { get; set; }
        public string prenom { get; set; }
        public string Function { get; set; }
        public string department { get; set; }
    }
}
