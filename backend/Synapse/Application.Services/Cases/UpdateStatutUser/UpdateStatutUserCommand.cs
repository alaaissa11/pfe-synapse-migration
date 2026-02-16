using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.UpdateStatutUser
{
    public class UpdateStatutUserCommand : IRequest<bool>
    {
        public Guid UserId { get; set; }
        public DateTimeOffset? StartMute { get; set; } = null;
        public DateTimeOffset? EndMute { get; set; } = null;

        public UpdateStatutUserCommand(Guid userId, DateTimeOffset? startMute, DateTimeOffset? endMute)
        {
            UserId = userId;
            StartMute = startMute;
            EndMute = endMute;
        }
    }
}
