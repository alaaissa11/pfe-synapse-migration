using Application.Services.Cases.LikeOrComment;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests
{
    public class LikeOrCommentCommandRequest
    {
        public bool isLike { get; set; }
        public string comment { get; set; }
        public Guid sender { get; set; }
        public Guid recognition { get; set; }
        internal LikeOrCommentCommand ToCommand()
        {
            return new LikeOrCommentCommand(isLike, comment, sender, recognition);
        }
    }
}
