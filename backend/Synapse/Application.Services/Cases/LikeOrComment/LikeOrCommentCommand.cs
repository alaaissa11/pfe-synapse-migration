using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.LikeOrComment
{
    public class LikeOrCommentCommand :IRequest<bool>
    {
        public bool IsLike { get; set; }
        public string Comment { get; set; }
        public Guid Sender { get; set; }
        public Guid Recognition{ get; set; }

        public LikeOrCommentCommand(bool isLike, string comment, Guid sender, Guid recognition)
        {
            IsLike = isLike;
            Comment = comment;
            Sender = sender;
            Recognition = recognition;
        }
    }
}
