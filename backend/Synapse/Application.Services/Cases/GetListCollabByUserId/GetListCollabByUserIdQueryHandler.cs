using Application.Services.Cases.NewCreateUser;
using Application.Services.Helper;
using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using Infrastructure.Persistence.Repository;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;
using Newtonsoft.Json;
using Queries.Data;
using Queries.Inferface;
using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListCollabByUserId
{
    public class GetListCollabByUserIdQueryHandler : IRequestHandler<GetListCollabByUserIdQuery, List<UserModel>>
    {
        private readonly IUserReadRepository _userReadRepository;
        private readonly IUserAuthReadRepository _userAuthRepository;
        private ISynapseContext _synapseContext;
        private readonly ILogger<GetListCollabByUserIdQueryHandler> _logger;

        public GetListCollabByUserIdQueryHandler(IUserReadRepository userReadRepository,IUserAuthReadRepository userAuthRepository, ISynapseContext synapseContext, ILogger<GetListCollabByUserIdQueryHandler> logger) 
        {
            _userReadRepository = userReadRepository;
            _userAuthRepository = userAuthRepository;
            _synapseContext = synapseContext;
            _logger = logger;
        }

        public async Task<List<UserModel>> Handle(GetListCollabByUserIdQuery request, CancellationToken cancellationToken)
        {
            var user = _userReadRepository.GetUserById(request.Id,cancellationToken);
            var isAdmin = await IsAdminAsync(user.Result.Email);
            _logger.LogInformation("IsAdmin status for user {Email}: {IsAdmin}", user.Result.Email, isAdmin);
            return await  _userReadRepository.GetListCollabByUserId(request.Id,isAdmin, cancellationToken);
        }
        public async Task<bool> IsAdminAsync(string email)
        {
            
            var userAuth = await _userAuthRepository.GetUserAuthByEmailAsync(email, CancellationToken.None);
             return userAuth != null && userAuth.CreatedBy == "admin";



        }
    }
}
