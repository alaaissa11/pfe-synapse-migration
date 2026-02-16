using Application.Services.Helper;
using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Microsoft.Extensions.Configuration;
using Microsoft.IdentityModel.Tokens;
using Queries.Data;
using Queries.Inferface;
using Queries.Services.Helpers;
using System;
using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.AuthUser
{
    public class AuthUserCommandHandler : IRequestHandler<AuthUserCommand, LoginResponse>
    {
        private readonly IUserReadRepository _ueurReadRespository;
        private readonly IConfiguration _config;
        private readonly IDeviceReadRepository _deviceReadRepository;
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IConnecteurService  _connecteurService;

        public AuthUserCommandHandler(IUserReadRepository ueurReadRespository, IConfiguration config, IDeviceReadRepository deviceReadRepository, ISynapseUnitOfWork synapseUnitOfWork, IConnecteurService connecteurService)
        {
            _ueurReadRespository = ueurReadRespository;
            _config = config;
            _deviceReadRepository = deviceReadRepository;
            _synapseUnitOfWork = synapseUnitOfWork;
            _connecteurService = connecteurService;
        }

        public async Task<LoginResponse> Handle(AuthUserCommand request, CancellationToken cancellationToken)
        {
            User UserExisit = await _ueurReadRespository.GetUserExistByEmail(request.Email, cancellationToken);

            if (UserExisit != null)
            {
                #region Test if First login 
                if (request.Password.Equals(UserExisit.AuthUser.DefaultPassword))
                {
                    var Token = GenerateJWTToken(UserExisit);

                    var response = new LoginResponse();
                    response.FirstLogin = true;
                    response.user = new UserModel
                    {
                        UserId = UserExisit.Id,
                        Email = UserExisit.AuthUser.Email,
                        Nom = UserExisit.Nom,
                        Prenom = UserExisit.Prenom,
                        Bio = UserExisit.Bio,
                        PhotoProfile = UserExisit.PhotoProfile != null ? await _connecteurService.GetUrlFile(UserExisit.PhotoProfile) : "",
                        PhoneNumber = UserExisit.PhoneNumber,
                        Function = UserExisit.FunctionId != null ? new FunctionData
                        {
                            Id = UserExisit.Function.Id,
                            Description = UserExisit.Function.Description,
                            ResponsabilityLevel = UserExisit.Function.ResponsabiltyLevel,
                            department = new DepartmentRow
                            {
                                Id = UserExisit.Function.Department.Id,
                                Code = UserExisit.Function.Department.Code,
                                Libelle = UserExisit.Function.Department.Libelle,
                            }
                        } : new FunctionData()
                    };
                    response.token = Token;
                    return response;
                }

                #endregion



                string DecodedPassword = ConversionHelpers.DecodeFrom64(UserExisit.AuthUser.Password);
                if (DecodedPassword.Equals(request.Password))
                {
                    var Token = GenerateJWTToken(UserExisit);
                  


                    var response = new LoginResponse();
                    response.FirstLogin = false;
                    response.user = new UserModel
                    {
                        UserId = UserExisit.Id,
                        Email = UserExisit.AuthUser.Email,
                        Nom = UserExisit.Nom,
                        Prenom = UserExisit.Prenom,
                        Bio = UserExisit.Bio,
                        PhotoProfile = UserExisit.PhotoProfile != null ? await _connecteurService.GetUrlFile(UserExisit.PhotoProfile) :"",
                        PhoneNumber = UserExisit.PhoneNumber,
                        Function= UserExisit.FunctionId != null ? new FunctionData
                        {
                            Id = UserExisit.Function.Id,
                            Description = UserExisit.Function.Description,
                            ResponsabilityLevel = UserExisit.Function.ResponsabiltyLevel,
                            department = new DepartmentRow
                            {
                                Id = UserExisit.Function.Department.Id,
                                Code = UserExisit.Function.Department.Code,
                                Libelle = UserExisit.Function.Department.Libelle,
                            }
                        } : new FunctionData()

                    };
                    response.token = Token;
                    return response;
                }
            }

            var responseError = new LoginResponse();
            responseError.token = null;
            return responseError;




        }
        public string GenerateJWTToken(User userInfo)
        {
            var securityKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(_config["Jwt:SecretKey"]));
            var credentials = new SigningCredentials(securityKey, SecurityAlgorithms.HmacSha256);
            var claims = new[]
            {
                new Claim(JwtRegisteredClaimNames.Sub, userInfo.AuthUser.Email),
                new Claim("ResponsabilityLevel",userInfo.Function.ResponsabiltyLevel.ToString()),
                new Claim(JwtRegisteredClaimNames.Jti, Guid.NewGuid().ToString()),
            };
            var token = new JwtSecurityToken(
            issuer: _config["Jwt:Audience"],
            audience: _config["Jwt:Audience"],
            claims: claims,
            expires: DateTime.Now.AddMinutes(30),
            signingCredentials: credentials
            );
            return new JwtSecurityTokenHandler().WriteToken(token);
        }

       

    }
}
