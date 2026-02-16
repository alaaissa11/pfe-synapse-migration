using Application.Services.ExternalServices;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.DependencyInjection.Extensions;
using System;

namespace API.Extensions
{
    public static class MailExtension
    {
        public static void ExtensionMail(this IServiceCollection services, IConfiguration configuration)
        {
            var emailConfig1 = configuration.Get<EmailConfiguration>() ?? new EmailConfiguration();

            try
            {
                if (Environment.OSVersion.Platform == PlatformID.Unix)
                {
                    // Version sécurisée pour Docker/Linux
                    emailConfig1.From = Environment.GetEnvironmentVariable("MAIL_FROM")
                        ?? configuration.GetValue<string>("EmailConfiguration:From");

                    emailConfig1.SmtpServer = Environment.GetEnvironmentVariable("MAIL_SMTP_SERVER")
                        ?? configuration.GetValue<string>("EmailConfiguration:SmtpServer");

                    emailConfig1.UserName = Environment.GetEnvironmentVariable("MAIL_USERNAME")
                        ?? configuration.GetValue<string>("EmailConfiguration:Username");

                    emailConfig1.Password = Environment.GetEnvironmentVariable("MAIL_PASSWORD")
                        ?? configuration.GetValue<string>("EmailConfiguration:Password");

                    // Gestion sécurisée du PORT
                    if (int.TryParse(Environment.GetEnvironmentVariable("MAIL_PORT"), out int envPort))
                    {
                        emailConfig1.Port = envPort;
                    }
                    else if (int.TryParse(configuration.GetValue<string>("EmailConfiguration:Port"), out int configPort))
                    {
                        emailConfig1.Port = configPort;
                    }
                    else
                    {
                        emailConfig1.Port = 587; // Valeur par défaut
                    }
                }
                else
                {
                    // Version sécurisée pour Windows
                    emailConfig1.From = configuration.GetValue<string>("EmailConfiguration:From");
                    emailConfig1.SmtpServer = configuration.GetValue<string>("EmailConfiguration:SmtpServer");
                    emailConfig1.UserName = configuration.GetValue<string>("EmailConfiguration:Username");
                    emailConfig1.Password = configuration.GetValue<string>("EmailConfiguration:Password");

                    if (int.TryParse(configuration.GetValue<string>("EmailConfiguration:Port"), out int port))
                    {
                        emailConfig1.Port = port;
                    }
                    else
                    {
                        emailConfig1.Port = 587; // Valeur par défaut
                    }
                }
            }
            catch (Exception ex)
            {
                // Fallback vers des valeurs par défaut en cas d'erreur
                emailConfig1.From ??= "no-reply@example.com";
                emailConfig1.SmtpServer ??= "smtp.gmail.com";
                emailConfig1.UserName ??= "username";
                emailConfig1.Password ??= "password";
                emailConfig1.Port = 587;

                // Loguer l'erreur sans faire planter l'application
                Console.WriteLine($"Email configuration error: {ex.Message}");
            }

            services.TryAddSingleton(emailConfig1);
        }
    }
}