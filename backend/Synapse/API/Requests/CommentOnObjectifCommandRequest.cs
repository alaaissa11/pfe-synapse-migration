using Application.Services.Cases.CommentOnObjectif;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests
{
    public class CommentOnObjectifCommandRequest
    {

        public string Description { get; set; }
        public Nullable<System.Guid> ObjectfId { get; set; }
        public Guid WriterId { get; set; }



        internal CommentOnObjectifCommand ToCommand()
        {
            return new CommentOnObjectifCommand(Description,ObjectfId,WriterId);
        }
    }
}
