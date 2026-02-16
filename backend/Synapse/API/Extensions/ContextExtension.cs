

using Application.Services.ExternalServices.InitTenant;
using Application.Services.ExternalServices.NotificationService;
using Application.Services.ExternalServices.SendMail;
using Domain.Interfaces;
using Hangfire;
using Hangfire.PostgreSql;
using Infrastructure.Persistence;
using Infrastructure.Persistence.Repository;
using Microsoft.AspNetCore.Http;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.DependencyInjection.Extensions;
using Queries.Inferface;
using Queries.Services;
using Synapse.Application.Core;
using Synapse.Application.Core.Security;
using System;

namespace Api.Extensions
{
    /// <summary>
    /// Context extension
    /// </summary>
    public static class ContextExtension
    {
        /// <summary>
        /// Configure the context.
        /// </summary>
        /// <param name="services">The service collection.</param>
        /// <param name="configuration">The configuration.</param>
        public static void ConfigureContext(this IServiceCollection services, IConfiguration configuration)
        {
            services.AddDbContext<SynapseContext>(options => options.UseNpgsql(GetConnectionInfo(configuration).ToString()));
           // services.AddHangfire(x => x.UsePostgreSqlStorage(GetConnectionInfo(configuration).ToString()));
            services.TryAddScoped<ISynapseContext, SynapseContext>();
            services.TryAddScoped<ISynapseUnitOfWork, SynapseUnitOfWork>();
            services.AddScoped<IEmailSender, EmailSender>();
            services.TryAddScoped<IIinitTenant,InitTenant>();

            // Create / Update repository
            services.TryAddScoped<IUserRepository, UserRepository>();
            services.TryAddScoped<IForgetPasswordUserRepository, ForgetPasswordUserRepository>();
            services.TryAddScoped<ICollectedPointsRepository, CollectedPointsRepository>();
            services.TryAddScoped<ICommentaireObjectifRepository, CommentaireObjectifRepository>();
            services.TryAddScoped<IEventTypeRepository, EventTypeRepository>();
            services.TryAddScoped<IFileRepository, FileRepository>();
            services.TryAddScoped<IGiftedPointsRepository, GiftedPointsRepository>();
            services.TryAddScoped<INotificationRepository, NotificationRepository>();
            services.TryAddScoped<IObjectifRepository, ObjectifRepository>();
            services.TryAddScoped<IPointRepository, PointRepository>();
            services.TryAddScoped<IRecognitionEventRepository, RecognitionEventRepository>();
            services.TryAddScoped<IRecognitionReposiotry, RecognitionReposiotry>();
            services.TryAddScoped<IRecognitionTypeRepository, RecognitionTypeRepository>();
            services.TryAddScoped<IStatutRepository, StatutRepository>();
            services.TryAddScoped<ITaskRepository, TaskRepository>();
            services.TryAddScoped<IUserAuthRepository, UserAuthRepository>();
            services.TryAddScoped<IGivebalePointRepository,  GivebalePointRepository>(); 
            services.TryAddScoped<ISkillRepository, SkillRepository>();
            services.TryAddScoped<ITaskObjectifRepository, TaskObjectifRepository>(); 
            services.TryAddScoped<IGiftShopRepository,  GiftShopRepository>(); 
            services.TryAddScoped<IDepartmentRepository,  DepartmentRepository>();
            services.TryAddScoped<IFunctionRepository, FunctionRepository>(); 
            services.TryAddScoped<IDeviceRepository, DeviceRepository>(); 
            services.TryAddScoped<IDemandeGiftShopRepository,  DemandeGiftShopRepository>(); 
            services.TryAddScoped<IWorkflowDemandeRepository,  WorkflowDemandeRepository>(); 
            services.TryAddScoped<IIconRepository, IconRepository>(); 
            services.TryAddScoped<IBadgeRepository, BadgeRepository>(); 


            // Read repository
            services.TryAddScoped<IUserReadRepository, UserReadRepository>();
            services.TryAddScoped<IForgetPasswordReadRepository, ForgetPasswordReadRepository>(); 
            services.TryAddScoped<IRecognitionReadRepository, RecognitionReadRepository>(); 
            services.TryAddScoped<IRecognitionTypeReadRepository,  RecognitionTypeReadRepository>(); 
            services.TryAddScoped<IPointReadRepository,  PointReadRepository>(); 
            services.TryAddScoped<IDepartmentReadRepository,  DepartmentReadRepository>(); 
            services.TryAddScoped<IFunctionReadRepository, FunctionReadRepository>(); 
            services.TryAddScoped<IPointReadRepository,  PointReadRepository>();
            services.TryAddScoped<ISkillReadRepository, SkillReadRepository>();
            services.TryAddScoped<IObjectifReadRepository, ObjectifReadRepository>();
            services.TryAddScoped<IGiftReadRepository,  GiftReadRepository>();
            services.TryAddScoped<IDeviceReadRepository, DeviceReadRepository>();
            services.TryAddScoped<IIconeReadRepository, IconeReadRepository>();
            services.TryAddScoped<IConnecteurService, ConnecteurService>();

            services.TryAddScoped<INotificationServices, NotificationServices>();

            // Useful for auditable entity
            services.AddHttpContextAccessor();
            services.AddTransient<IUserService>(x => new UserService(() => x.GetService<IHttpContextAccessor>().HttpContext?.User));
        }

        /// <summary>
        /// Configures the context services (repositories).
        /// </summary>
        /// <param name="services">The service collection.</param>
        public static void ConfigureContextServices(this IServiceCollection services)
        {
            // Read repository
            //services.TryAddScoped<IMyReadRepository, MyReadRepository>();

            // Create / Update repository
            // services.TryAddScoped<IDemandeDechargementRepository, DemandeDechargementRepository>();

        }

        /// <summary>
        /// Gets the connection information.
        /// </summary>
        /// <param name="configuration">The configuration.</param>
        /// <returns></returns>
        public static DbConnectionInfo GetConnectionInfo(IConfiguration configuration)
        {

            DbConnectionInfo dbConnectionInfo;

            if (Environment.OSVersion.Platform == PlatformID.Unix)
            {
                dbConnectionInfo = new DbConnectionInfo
                {
                    Host = Environment.GetEnvironmentVariable("PG_HOST"),
                    Database = Environment.GetEnvironmentVariable("PG_DATABASE"),
                    Username = Environment.GetEnvironmentVariable("PG_USERNAME"),
                    Password = Environment.GetEnvironmentVariable("PG_PASSWORD")

                    //Host = configuration.GetValue<string>("DataConnection:PG_HOST"),
                    //Database = configuration.GetValue<string>("DataConnection:PG_DATABASE"),
                    //Username = configuration.GetValue<string>("DataConnection:PG_USERNAME"),
                    //Password = configuration.GetValue<string>("DataConnection:PG_PASSWORD")
                };
            }
            else
            {
                dbConnectionInfo = new DbConnectionInfo
                {
                    Host = configuration.GetValue<string>("DataConnection:PG_HOST"),
                    Database = configuration.GetValue<string>("DataConnection:PG_DATABASE"),
                    Username = configuration.GetValue<string>("DataConnection:PG_USERNAME"),
                    Password = configuration.GetValue<string>("DataConnection:PG_PASSWORD")
                };
            }
            return dbConnectionInfo;
        }
    }
}
