using MediatR;
using System;

namespace Application.Services.Cases.ForgetPassword
{
    public class ForgetPasswordCommand : IRequest<int>
    {
        public ForgetPasswordCommand(string email)
        {
            Email = email;
        }

        public String Email { get; set; }
    }
}
