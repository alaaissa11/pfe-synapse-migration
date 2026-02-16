using Application.Services.ExternalServices.SendMail;
using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Queries.Inferface;
using System;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.ForgetPassword
{
    class ForgetPasswordCommandHandler : IRequestHandler<ForgetPasswordCommand, int>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IEmailSender _emailSender;
        private readonly IUserReadRepository _userReadRespository;

        public ForgetPasswordCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IEmailSender emailSender, IUserReadRepository userReadRespository)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _emailSender = emailSender;
            _userReadRespository = userReadRespository;
        }

        public async Task<int> Handle(ForgetPasswordCommand request, CancellationToken cancellationToken)
        {
            var user = await _userReadRespository.GetUserExistByEmail(request.Email, cancellationToken);
            var code = genCodeD6();
            if (user != null)
            {
                UserForgetPassword ufp = new UserForgetPassword();
                ufp.GenCode = code;
                ufp.Expired_At = DateTime.Now.AddMinutes(10);
                ufp.user = user;
                ufp.UserId = user.Id;
                await _synapseUnitOfWork.forgetPasswordUserRepository.AddAsync(ufp, cancellationToken);
                await _synapseUnitOfWork.SaveAsync();
                var message = new Message(new string[] { request.Email }, "Récupération du code vérification / Verification code recovery", "Bonjour, \r\n\r\n \r\n\r\nNous avons reçu une demande de réinitialisation de votre mot de passe Synapse-HR. \r\n\r\n \r\n\r\nEntrez le code de réinitialisation du mot de passe suivant :"+code+" \r\n\r\n \r\n\r\nEquipe Synapse-HR. \r\n\r\n \r\n\r\n******************************************************************* \r\n\r\nHello, \r\n\r\n \r\n\r\nWe have received a request to reset your Synapse-HR password. \r\n\r\n \r\n\r\nPlease enter the following password reset code:"+code+" \r\n\r\n \r\n\r\nSynapse-HR Team");
                _emailSender.SendEmail(message);
                return int.Parse(code);

            }


            return 0;


        }
        public string genCodeD6()
        {
            Random r = new Random();
            int randNum = r.Next(1000000);
            string sixDigitNumber = randNum.ToString("D6");
            return sixDigitNumber;

        }
    }
}
