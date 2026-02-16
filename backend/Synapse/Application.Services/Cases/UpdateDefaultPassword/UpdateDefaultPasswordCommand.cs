using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.UpdateDefaultPassword
{
    public class UpdateDefaultPasswordCommand :IRequest<bool>
    {
        public string Email { get; set; }
        public string DefaultPassword { get; set; }
        public string NewPassword { get; set; }

        public UpdateDefaultPasswordCommand(string email, string defaultPassword, string newPassword)
        {
            Email = email;
            DefaultPassword = defaultPassword;
            NewPassword = newPassword;
        }
    }
}
