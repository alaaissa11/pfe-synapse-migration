using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Queries.Inferface;
using Queries.Services.Helpers;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.UpdateDefaultPassword
{
    public class UpdateDefaultPasswordCommandHandler : IRequestHandler<UpdateDefaultPasswordCommand, bool>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IUserReadRepository _userReadRespository;
        private readonly IForgetPasswordReadRepository _forgetPasswordReadRepository;

        public UpdateDefaultPasswordCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IUserReadRepository userReadRespository, IForgetPasswordReadRepository forgetPasswordReadRepository)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _userReadRespository = userReadRespository;
            _forgetPasswordReadRepository = forgetPasswordReadRepository;
        }

        public async Task<bool> Handle(UpdateDefaultPasswordCommand request, CancellationToken cancellationToken)
        {
            User usr = await _userReadRespository.GetUserExistByEmail(request.Email, cancellationToken);
            if (usr == null) return false;
            var test = await _forgetPasswordReadRepository.IsValideDefaultPassword(request.DefaultPassword, usr.Id, cancellationToken);
            if (test)
            {
                usr.AuthUser.Password = ConversionHelpers.EncodePasswordToBase64(request.NewPassword);
                await _synapseUnitOfWork.userRepository.UpdateAsync(usr, cancellationToken);
                await _synapseUnitOfWork.SaveAsync(cancellationToken);
                return true;
            }
            else
                return false;
      
        }
    }
}
