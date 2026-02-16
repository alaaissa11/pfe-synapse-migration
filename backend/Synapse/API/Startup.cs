using Api.Extensions;
using API.Extensions;
using API.Filters;
using Application.Services.Module;
using Autofac;
using CorePush.Apple;
using CorePush.Google;
using FirebaseAdmin;
using Google;
using Google.Apis.Auth.OAuth2;
using Hangfire;
using Hangfire.PostgreSql;
using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Mvc.Formatters;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Options;
using Queries.Data;
using Queries.Inferface;
using Queries.Services;
using SmartClaims.Extension;
using System.Net;
using System;
using System.Text.Json;
using System.Text.Json.Serialization;
using Microsoft.Extensions.FileProviders;
using System.IO;
using Prometheus;

namespace API
{
    public class Startup
    {
        private readonly string _policyName = "Synapse.Api";
        public Startup(IConfiguration configuration)
        {
            Configuration = configuration;

        }

        public IConfiguration Configuration { get; }
       

        // This method gets called by the runtime. Use this method to add services to the container.
        public void ConfigureServices(IServiceCollection services)
        {
            services.AddScoped<IUserAuthReadRepository, UserAuthReadRepository>();

            services.ExtensionMail(Configuration);
            services.AddTransient<INotificationService, NotificationService>();
            services.AddHttpClient<FcmSender>();
            services.AddHttpClient<ApnSender>();
            
            //services.FireBaseExtension(Configuration);

            var appSettingsSection = Configuration.GetSection("FcmNotification");
            services.Configure<FcmNotificationSetting>(appSettingsSection);
            services.AddControllers(options =>
            {
                options.Filters.Add(new ApiExceptionFilterAttribute());
             }
         
            );
            
            services.ConfigureAuthentication(Configuration);
            services.ConfigureCors(_policyName);
            services.AuthConfig(Configuration);
            services.ConfigureSwagger();
            services.ConfigureMediatR();
            services.ConfigureContext(Configuration);
            services.ConfigureContextServices();

         

        }
        /// <summary>
        /// Configures the container.
        /// </summary>
        /// <param name="builder">The builder.</param>
        public void ConfigureContainer(ContainerBuilder builder)
        {
            builder.RegisterModule(new AutofacModule());
        }
        // This method gets called by the runtime. Use this method to configure the HTTP request pipeline.
        public void Configure(IApplicationBuilder app, IWebHostEnvironment env)
        {
            //app.UseHangfireDashboard("/hangfire"); //Will be available under http://localhost:5000/hangfire"
            //app.UseHangfireServer();

            app.UseMetricServer();    // Active /metrics
            app.UseHttpMetrics();     // Métriques HTTP automatiques

            if (env.IsDevelopment())
            {
                app.UseDeveloperExceptionPage();
            }
            else
            {
                // Autorest/NSwag won't work if redirect are enabled     
            }

            // DÉTERMINER LE BON CHEMIN SELON L'ENVIRONNEMENT
            string filesPath;

            if (Environment.OSVersion.Platform == PlatformID.Unix)
            {
                // DOCKER/LINUX - utiliser le chemin du volume
                filesPath = "/data/files";
            }
            else
            {
                // WINDOWS LOCAL - utiliser le chemin Windows
                filesPath = @"C:\LOCAL";
            }

            // Vérifier si le dossier existe, le créer si nécessaire
            if (!Directory.Exists(filesPath))
            {
                Directory.CreateDirectory(filesPath);
            }

            app.UseStaticFiles(new StaticFileOptions
            {
                FileProvider = new PhysicalFileProvider(filesPath),
                RequestPath = "/files"
            });
            app.UseRouting();

                   // Attention Authentication before Authorization

            
            app.UseCors(_policyName);
            //app.UseAuthentication();
            app.UseAuthorization();
            app.UseEndpoints(endpoints =>
            {
                endpoints.MapControllers();
            });
            app.ConfigureSwagger();
        }
    }
}
