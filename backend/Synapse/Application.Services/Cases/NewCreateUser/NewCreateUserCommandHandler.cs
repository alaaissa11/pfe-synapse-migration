using Application.Services.Helper;
using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Microsoft.Extensions.Logging;
using Nancy;
using Newtonsoft.Json;
using Queries.Data;
using Queries.Inferface;
using System;
using System.Net.Http;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
namespace Application.Services.Cases.NewCreateUser
{
    public class NewCreateUserCommandHandler : IRequestHandler<NewCreateUserCommand, CreateUserResponseModel>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IFunctionReadRepository _functionReadRepository;
        private readonly IUserReadRepository _userReadRepository;
        private readonly ILogger<NewCreateUserCommandHandler> _logger;

        public NewCreateUserCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IFunctionReadRepository functionReadRepository, IUserReadRepository userReadRepository, ILogger<NewCreateUserCommandHandler> logger)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _functionReadRepository = functionReadRepository;
            _userReadRepository = userReadRepository;
            _logger = logger;
        }

        async Task<CreateUserResponseModel> IRequestHandler<NewCreateUserCommand, CreateUserResponseModel>.Handle(NewCreateUserCommand request, CancellationToken cancellationToken)
        {

            _logger.LogInformation($"[SYNAPSE][TENANT ID = '{EnvirementVarriableHelper.GetOrganisationId()}'] 'NewCreateUser' ");



            User UserExisit = await _userReadRepository.GetUserByEmail(request.Email, cancellationToken);
            if (UserExisit != null)
            {
                if (!UserExisit.IsDeleted)
                {
                    _logger.LogInformation($"[SYNAPSE][TENANT][NewCreateUser] User already exists! ");
                    return null;
                }
                else
                {
                    FunctionData functionDataRes = await _functionReadRepository.GetFunctionById(UserExisit.FunctionId.Value, cancellationToken);
                    return new CreateUserResponseModel
                    {
                        UserExist = true,
                        IsActive = false,
                        User = new UserModel
                        {
                            UserId = UserExisit.Id,
                            Email = UserExisit.AuthUser.Email,
                            Nom = UserExisit.Nom,
                            Prenom = UserExisit.Prenom,
                            PhoneNumber = UserExisit.PhoneNumber,
                            Function = functionDataRes
                        }

                    };
                }

            }

            User user = request.toEntityUser();
            FunctionData functionData = await _functionReadRepository.GetFunctionById(request.FunctionId, cancellationToken);
            UserAuth userAuth = request.toEntityUserAuth(user, request.IsAdmin);

            try
            {
                await _synapseUnitOfWork.userRepository.AddAsync(user, cancellationToken);
                await _synapseUnitOfWork.userAuthRepository.AddAsync(userAuth, cancellationToken);




                var usertosend = new UserModel
                {
                    UserId = user.Id,
                    Email = userAuth.Email,
                    Nom = user.Nom,
                    Prenom = user.Prenom,
                    PhoneNumber = user.PhoneNumber,
                    Function = functionData

                };


                await _synapseUnitOfWork.SaveAsync();
                _logger.LogInformation($"L'utilisateur admin est bien crée ");

                return new CreateUserResponseModel
                    {

                        IsActive = true,
                        User = usertosend

                    };
                

            }

            catch (Exception ex)
            {
                _logger.LogInformation($"[SPAT][Exception][GET] {ex.Message} ");

                throw;
            }
            

        }


       
    }
}