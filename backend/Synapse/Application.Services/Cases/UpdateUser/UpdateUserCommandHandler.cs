using Application.Services.Cases.AddIcone;
using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.Configuration;
using Queries.Data;
using Queries.Inferface;
using Queries.Services;
using Queries.Services.Helpers;
using Synapse.Application.Core;
using System;
using System.IO;
using System.Threading;
using System.Threading.Tasks;
using static Dapper.SqlMapper;

namespace Application.Services.Cases.UpdateUser
{
    public class UpdateUserCommandHandler : IRequestHandler<UpdateUserCommand, UserModelData>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IUserReadRepository _userReadRespository;
        private readonly IFunctionReadRepository _functionReadRepository;
        private readonly IConfiguration _configuration;
        private readonly IConnecteurService _connecteurService;
        private readonly IIconeReadRepository _iconeReadRepository;

        public UpdateUserCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IUserReadRepository userReadRespository, IFunctionReadRepository functionReadRepository,
            IConfiguration configuration, IConnecteurService connecteurService, IIconeReadRepository iconeReadRepository)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _userReadRespository = userReadRespository;
            _functionReadRepository = functionReadRepository;
            _configuration = configuration;
            _connecteurService = connecteurService;
            _iconeReadRepository = iconeReadRepository;
        }

        public async Task<UserModelData> Handle(UpdateUserCommand request, CancellationToken cancellationToken)
        {
            // Récupérer l'utilisateur existant
            User user = await _synapseUnitOfWork.userRepository.FindAsync(cancellationToken, request.UserId);

            if (user == null)
            {
                throw new Exception("Utilisateur non trouvé");
            }

            // Mettre à jour les propriétés de l'utilisateur si les champs ne sont pas vides
            if (!Helper.PropertyHelper.NullOrEmptyString(request.Bio))
            {
                user.Bio = request.Bio;
            }

            if (!Helper.PropertyHelper.NullOrEmptyString(request.Nom))
            {
                user.Nom = request.Nom;
            }

            if (!Helper.PropertyHelper.NullOrEmptyString(request.Prenom))
            {
                user.Prenom = request.Prenom;
            }

            if (!Helper.PropertyHelper.NullOrEmptyGuid(request.FunctionId))
            {
                user.FunctionId = request.FunctionId;
            }

            if (!Helper.PropertyHelper.NullOrEmptyString(request.PhoneNumber))
            {
                user.PhoneNumber = request.PhoneNumber;
            }

            // Mettre à jour la photo de profil si elle est présente
            if (request.PhotoProfile != null)
            {
                // Appel au handler AddIconeCommandHandler pour gérer l'icône de la photo de profil
                AddIconeCommandHandler addIconeCommandHandler = new AddIconeCommandHandler(
                    _synapseUnitOfWork, _iconeReadRepository, _configuration, _connecteurService);

                // Gérer l'ajout de l'icône pour l'utilisateur avec "U" pour "USERS"
                string photoPath = await addIconeCommandHandler.Handle(
                    new AddIconeCommand(request.PhotoProfile, user.Id.ToString(), "U"), cancellationToken);

                // Mise à jour du chemin de la photo de profil
                user.PhotoProfile = photoPath;
            }

            // Sauvegarder les modifications de l'utilisateur dans la base de données
            await _synapseUnitOfWork.userRepository.UpdateAsync(user, cancellationToken);
            await _synapseUnitOfWork.SaveAsync(cancellationToken);

            // Récupérer les données mises à jour de l'utilisateur
            UserModel userAuthResult = await _userReadRespository.GetUserById(request.UserId, cancellationToken);
            User userResult = await _synapseUnitOfWork.userRepository.FindAsync(cancellationToken, request.UserId);

            // Retourner les données de l'utilisateur mises à jour sous forme de UserModelData
            return new UserModelData
            {
                UserId = userResult.Id,
                Bio = userResult.Bio,
                Email = userAuthResult.Email,
                Nom = userResult.Nom,
                Prenom = userResult.Prenom,
                PhotoProfile = userResult.PhotoProfile != null ? await _connecteurService.GetUrlFile(userResult.PhotoProfile) : "",
                Function = userAuthResult.Function,
                PhoneNumber = userResult.PhoneNumber
            };
        }



        public static string GetFileExtension(string base64String)
        {
            var data = base64String.Substring(0, 5);

            switch (data.ToUpper())
            {
                case "IVBOR":
                    return "png";
                case "/9J/4":
                    return "jpg";
                case "AAAAF":
                    return "mp4";
                case "JVBER":
                    return "pdf";
                case "AAABA":
                    return "ico";
                case "UMFYI":
                    return "rar";
                case "E1XYD":
                    return "rtf";
                case "U1PKC":
                    return "txt";
                case "MQOWM":
                case "77U/M":
                    return "srt";
                default:
                    return string.Empty;
            }
        }
    }
}
