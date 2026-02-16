using Application.Services.Cases.NewCreateUser;
using Application.Services.Helper;
using Domain.Entities;
using Domain.Interfaces;
using Google.Apis.Logging;
using Infrastructure.Persistence.Repository;
using MediatR;
using Microsoft.Extensions.Logging;
using Queries.Inferface;
using Queries.Services;
using System.Net.Http;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.DeleteUserById
{
    public class DeleteUserByIdCommandHandler : IRequestHandler<DeleteUserByIdCommand, bool>
    {

        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IUserReadRepository _userReadRepository;
        private readonly ILogger<DeleteUserByIdCommandHandler> _logger;

        public DeleteUserByIdCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IUserReadRepository userReadRepository, ILogger<DeleteUserByIdCommandHandler> logger)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _userReadRepository = userReadRepository;
            _logger = logger;
        }

        public async Task<bool> Handle(DeleteUserByIdCommand request, CancellationToken cancellationToken)
        {
            User user = await _userReadRepository.GetUserEntityById(request.Id, cancellationToken);
            if (user != null)
            {
                _logger.LogInformation($"Found user {user.Id}, marking as deleted.");

                user.IsDeleted = true;
                await _synapseUnitOfWork.userRepository.UpdateAsync(user, cancellationToken);

                _logger.LogInformation($"User {user.Id} marked as deleted. Saving changes.");

                int res = await _synapseUnitOfWork.SaveAsync(cancellationToken);
                if (res > 0)
                {
                    _logger.LogInformation($"User {user.Id} successfully deleted.");
                    return true; // Suppression réussie
                }
                else
                {
                    _logger.LogError($"Failed to save changes for user {user.Id}. No rows affected.");
                }
            }
            else
            {
                _logger.LogWarning($"User with ID {request.Id} not found.");
            }

            return false;
        }

        public async Task<string> DeleteUserFromSpat(string email)
        {
            string param = $"api/User/RemoveUserFromTenant?email={email}";
            string responseString;
            var url = EnvirementVarriableHelper.SpatBackendURL() + param;
            HttpClient clt = new HttpClient();
            HttpResponseMessage response;
            try
            {
                response = await clt.DeleteAsync(url);
                responseString = await response.Content.ReadAsStringAsync();
            }
            catch
            {
                return "false";
            }

            response.EnsureSuccessStatusCode();
            return responseString;
        }
    }
}
