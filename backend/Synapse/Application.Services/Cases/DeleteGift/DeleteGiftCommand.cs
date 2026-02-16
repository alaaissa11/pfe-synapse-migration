using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.DeleteGift
{
    public class DeleteGiftCommand :IRequest<bool>
    {
        public Guid GiftId { get; set; }
        public DeleteGiftCommand(Guid id)
        {
            GiftId = id;
        }

       
    }
}
