using Application.Services.Cases.NewCreateUser;
using Domain.Entities;
using Domain.Interfaces;
using Google.Apis.Logging;
using MediatR;
using Microsoft.Extensions.Logging;
using Queries.Inferface;
using Queries.Services.Helpers;
using System;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.UpdatePassword
{
    public class UpdatePasswordCommandHandler : IRequestHandler<UpdatePasswordCommand, Boolean>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IUserReadRepository _userReadRespository;
        private readonly IForgetPasswordReadRepository _forgetPasswordReadRepository;
        private readonly ILogger<UpdatePasswordCommand> _logger;


        public UpdatePasswordCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IUserReadRepository userReadRespository, IForgetPasswordReadRepository forgetPasswordReadRepository, ILogger<UpdatePasswordCommand> logger)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _userReadRespository = userReadRespository;
            _forgetPasswordReadRepository = forgetPasswordReadRepository;
            _logger = logger;
        }

        public async Task<bool> Handle(UpdatePasswordCommand request, CancellationToken cancellationToken)
        {
            // Vérifier si l'utilisateur existe par son email
            User usr = await _userReadRespository.GetUserExistByEmail(request.emailUser, cancellationToken);
            if (usr == null)
            {
                _logger.LogWarning("User with email {Email} not found.", request.emailUser);
                return false;
            }

            // Cas où on réinitialise le mot de passe (pas un mot de passe par défaut)
            if (!request.defaultPassword)
            {
                _logger.LogInformation("Checking if the password reset code is valid for user: {Email}", request.emailUser);

                // Vérifier si le code de réinitialisation est valide
                var isValidCode = await _forgetPasswordReadRepository.IsValideGencode(request.genCode, usr.Id, cancellationToken);
                if (isValidCode)
                {
                    _logger.LogInformation("Password reset code is valid for user: {Email}", request.emailUser);

                    // Hacher le mot de passe avant de le stocker (recommandé)
                    var encodedPassword = ConversionHelpers.EncodePasswordToBase64(request.newPassword);

                    // Mettre à jour le mot de passe de l'utilisateur
                    usr.AuthUser.Password = encodedPassword;

                    // Sauvegarder les modifications dans la base de données
                    await _synapseUnitOfWork.userRepository.UpdateAsync(usr, cancellationToken);
                    await _synapseUnitOfWork.SaveAsync(cancellationToken);

                    // Connexion immédiate après mise à jour (si nécessaire, générer un token)
                    // Par exemple, si tu utilises un système de token JWT, tu peux en générer un nouveau ici

                    _logger.LogInformation("Password updated successfully for user: {Email}", request.emailUser);
                    return true; // Succès
                }
                else
                {
                    _logger.LogWarning("Invalid password reset code for user: {Email}", request.emailUser);
                    return false; // Code invalide
                }
            }
            else
            {
                // Cas où on travaille avec un mot de passe par défaut (activation de compte)
                _logger.LogInformation("Checking if the default password code matches for user: {Email}", request.emailUser);

                // Vérifier si le code de réinitialisation correspond au mot de passe par défaut
                if (request.genCode.Equals(usr.AuthUser.DefaultPassword))
                {
                    _logger.LogInformation("Default password code matches for user: {Email}", request.emailUser);

                    // Hacher le nouveau mot de passe et le stocker
                    usr.AuthUser.Password = ConversionHelpers.EncodePasswordToBase64(request.newPassword);

                    // Mettre à jour l'utilisateur avec le nouveau mot de passe
                    await _synapseUnitOfWork.userRepository.UpdateAsync(usr, cancellationToken);
                    await _synapseUnitOfWork.SaveAsync(cancellationToken);

                    // Connexion immédiate après mise à jour (similaire à ci-dessus)
                    _logger.LogInformation("Password updated successfully for user: {Email}", request.emailUser);
                    return true;
                }
                else
                {
                    _logger.LogWarning("Default password code does not match for user: {Email}", request.emailUser);
                    return false; // Code par défaut incorrect
                }
            }
        }

    }
}
