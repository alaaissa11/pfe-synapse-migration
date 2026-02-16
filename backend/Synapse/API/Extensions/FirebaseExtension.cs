using FirebaseAdmin;
using Google.Apis.Auth.OAuth2;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Options;
using Queries.Data;
using System;
using System.Text.Json;

namespace API.Extensions
{
    public static class FirebaseExtension
    {
        public static void FireBaseExtension(this IServiceCollection services,IConfiguration configuration)
        {
            GoogleCredentials appSettingsSection = new GoogleCredentials();
            if (Environment.OSVersion.Platform == PlatformID.Unix)
            {
                appSettingsSection.type = Environment.GetEnvironmentVariable("GOOGLE_TYPE");
                appSettingsSection.client_email = Environment.GetEnvironmentVariable("GOOGLE_CLIENT_EMAIL");
                appSettingsSection.client_id = Environment.GetEnvironmentVariable("GOOGLE_CLIENT_ID");
                appSettingsSection.project_id = Environment.GetEnvironmentVariable("GOOGLE_PROJECT_ID");
                appSettingsSection.client_x509_cert_url = Environment.GetEnvironmentVariable("GOOGLE_CERT_URL");
                appSettingsSection.auth_provider_x509_cert_url = Environment.GetEnvironmentVariable("GOOGLE_PROVIDER_CERT_URL");
                appSettingsSection.auth_uri = Environment.GetEnvironmentVariable("GOOGLE_AUTH_URI");
                appSettingsSection.private_key = Environment.GetEnvironmentVariable("GOOGLE_PRIVATE_KEY");
                appSettingsSection.private_key_id = Environment.GetEnvironmentVariable("GOOGLE_PRIVATE_KEY_ID");
                appSettingsSection.token_uri = Environment.GetEnvironmentVariable("GOOGLE_TOKEN_URI");
            }
            else
            {
                appSettingsSection = configuration.GetSection("GoogleCredentials").Get<GoogleCredentials>();
            }
             
            string jsonString = JsonSerializer.Serialize(appSettingsSection);
            FirebaseApp.Create(new AppOptions()
            {
                Credential = GoogleCredential.FromJson(jsonString)
            });
        }
    }
}
