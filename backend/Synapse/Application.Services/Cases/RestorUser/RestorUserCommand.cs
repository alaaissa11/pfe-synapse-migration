using Application.Services.Helper;
using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Newtonsoft.Json;
using Queries.Inferface;
using System;
using System.Net.Http;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.RestorUser
{
    public class RestorUserCommand : IRequest<bool>
    {
        public Guid UserId { get; set; }

        public RestorUserCommand(Guid userId)
        {
            UserId = userId;
        }
    }


    public class RestorUserCommandHandler : IRequestHandler<RestorUserCommand, bool>
    {
        private readonly IUserReadRepository _userReadRepository;
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;

        public RestorUserCommandHandler(IUserReadRepository userReadRepository, ISynapseUnitOfWork synapseUnitOfWork)
        {
            _userReadRepository = userReadRepository;
            _synapseUnitOfWork = synapseUnitOfWork;
        }

        public async Task<bool> Handle(RestorUserCommand request, CancellationToken cancellationToken)
        {
            User user = await _synapseUnitOfWork.userRepository.FindAsync(cancellationToken, request.UserId);
            if (user != null)
            {
                user.IsDeleted = false;
                await _synapseUnitOfWork.userRepository.UpdateAsync(user, cancellationToken);


                // Resotor in spat 
                bool resultOfpublish = await RestorUserInCompany(user.Id, EnvirementVarriableHelper.GetOrganisationId());
                if (resultOfpublish)
                {
                    await _synapseUnitOfWork.SaveAsync();
                    return true;
                }

            }
            return false;
        }

        private async Task<bool> RestorUserInCompany(Guid userId, string OrganizationId)
        {
            string addUserEndpoit = "api/User/RestorUser";
            //  var url = "https://localhost:5001/api/User/AddUser";
            var url = EnvirementVarriableHelper.SpatBackendURL() + addUserEndpoit;
            HttpClient clt = new HttpClient();
            HttpResponseMessage response;
            var generateCodeRequest = new
            {
                companyId = OrganizationId,
                userId = userId

            };
            string Json = JsonConvert.SerializeObject(generateCodeRequest);
            var content = new StringContent(Json, Encoding.UTF8, "application/json");
            try
            {
                response = await clt.PostAsync(url, content);
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                throw;
            }

            if (response.IsSuccessStatusCode)
            {
                var responseString = await response.Content.ReadAsStringAsync();
                if (responseString.Equals("true"))
                {
                    return true;
                }
                else return false;

            }


            return false;

        }
    }
}
