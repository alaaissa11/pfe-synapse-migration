using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.CommentOnObjectif
{
    public class CommentOnObjectifCommand :IRequest<bool>
    {
     
        public string Description { get; set; }
        public Nullable<System.Guid> ObjectfId { get; set; }
        public Guid? WriterId { get; set; }

        public CommentOnObjectifCommand( string description, Guid? objectfId, Guid? writerId)
        {
            Description = description;
            ObjectfId = objectfId;
            WriterId = writerId;
        }
    }
}
