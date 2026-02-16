using MediatR;
using System;

namespace Application.Services.Cases.UpdatePassword
{
    public class UpdatePasswordCommand : IRequest<Boolean>
    {
        public UpdatePasswordCommand(string emailUser, string genCode, string newPassword, bool defaultPassword)
        {
            this.emailUser = emailUser;
            this.genCode = genCode;
            this.newPassword = newPassword;
            this.defaultPassword = defaultPassword;
        }

        public string emailUser { get; set; }
        public string genCode { get; set; }
        public string newPassword { get; set; }
        public bool defaultPassword { get; set; } = false; 
    }
}
