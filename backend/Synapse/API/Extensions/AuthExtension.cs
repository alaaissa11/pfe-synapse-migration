using AspNet.Security.OpenIdConnect.Primitives;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.IdentityModel.Tokens;
using Synapse.Application.Core;
using System;

namespace SmartClaims.Extension
{
    public static class AuthExtension
    {
        public static void AuthConfig(this IServiceCollection services, IConfiguration configuration)
        {
            if (Environment.OSVersion.Platform == PlatformID.Unix)
            {
                services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
              .AddJwtBearer(options =>
              {
                  options.RequireHttpsMetadata = false;
                  options.SaveToken = true;
                  options.TokenValidationParameters = new TokenValidationParameters
                  {
                      ValidateIssuer = true,
                      ValidateAudience = true,
                      ValidateLifetime = true,
                      ValidateIssuerSigningKey = true,
                      ValidIssuer = Environment.GetEnvironmentVariable("ISSUER"),
                      ValidAudience = Environment.GetEnvironmentVariable("AUDIENCE"),
                      IssuerSigningKey = new SymmetricSecurityKey(System.Text.Encoding.UTF8.GetBytes(Environment.GetEnvironmentVariable("SECRET_KEY"))),
                      ClockSkew = TimeSpan.Zero,
                      RoleClaimType = OpenIdConnectConstants.Claims.Role


                  };
              });
            }
            else
            {
                services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
           .AddJwtBearer(options =>
           {
               options.RequireHttpsMetadata = false;
               options.SaveToken = true;
               options.TokenValidationParameters = new TokenValidationParameters
               {
                   ValidateIssuer = true,
                   ValidateAudience = true,
                   ValidateLifetime = true,
                   ValidateIssuerSigningKey = true,
                   ValidIssuer = configuration["Jwt:Issuer"],
                   ValidAudience = configuration["Jwt:Audience"],
                   IssuerSigningKey = new SymmetricSecurityKey(System.Text.Encoding.UTF8.GetBytes(configuration["Jwt:SecretKey"])),
                   ClockSkew = TimeSpan.Zero,
                   RoleClaimType = OpenIdConnectConstants.Claims.Role


               };
           });
            }
            services.AddAuthorization(config =>
            {
                config.AddPolicy(AuthPolicy._Admin, AuthPolicy.AdminPolicy());
                config.AddPolicy(AuthPolicy._Simple, AuthPolicy.SimplePolicy());
            });
        }

    }
}
