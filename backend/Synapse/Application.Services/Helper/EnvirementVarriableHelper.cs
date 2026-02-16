using Microsoft.Extensions.Configuration;
using System;

namespace Application.Services.Helper
{
    public class EnvirementVarriableHelper
    {

        public static string UrlAutoDeploy()
        {
            if (Environment.OSVersion.Platform == PlatformID.Unix)
            {
                return Environment.GetEnvironmentVariable("URL_DEPLOY");
            }
            else
                return "https://auto-deploy.dev2.addinn.com/process?id=";
        }
        public static string GetGlobalDomain()
        {
            if (Environment.OSVersion.Platform == PlatformID.Unix)
            {
                return Environment.GetEnvironmentVariable("GLOBAL_DOMAIN");
            }
            else
                return "dev2.addinn-group.com";
        }
        public static string ChartVersion()
        {
            if (Environment.OSVersion.Platform == PlatformID.Unix)
            {
                return Environment.GetEnvironmentVariable("CHART_VERSION");
            }
            else
                return "v0.0.2";
        }
        public static string AppBackendUrl(string NameSpace)
        {
            if (Environment.OSVersion.Platform == PlatformID.Unix)
            {
                return Environment.GetEnvironmentVariable("APP_BACKEND_URL");
                //https://"+ company.Name + ".dev2.addinn-group.com/api/User/NewCreateUser
            }
            else
                return "http://localhost:5000/";
        }
        public static string SpatBackendURL()
        {
            //if (Environment.OSVersion.Platform == PlatformID.Unix)
            //{
                //return Environment.GetEnvironmentVariable("SPAT_BACKEND_URL");

            //}
            //else
                return "https://localhost:5001/";
        }
        public static string GetOrganisationId()
        {
            if (Environment.OSVersion.Platform == PlatformID.Unix)
            {
                
                return Environment.GetEnvironmentVariable("ORGANISATION_ID");

            }
            else
                return "3dd5cfe1-025d-4d66-8833-c88601c8a99e";
        }

        public static string GetMinioURL(IConfiguration configuration)
        {
            // return Environment.OSVersion.Platform == PlatformID.Unix ? Environment.GetEnvironmentVariable("URL") : configuration["Minio:URL"];
            return Environment.OSVersion.Platform == PlatformID.Unix ? Environment.GetEnvironmentVariable("URL") : "https://synapse-connecteur-api.staging.addinn.com/";
        }

        public static string GetPath(IConfiguration configuration, string Entiy)
        {
            //Result exemple : LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/ICONES/SKILLS/

             string path = $"{GetDomain(configuration)}{GetOrganisationId()}/"; 
          //  string path = $"{GetDomain(configuration)}";

            if (Entiy.ToUpper().Equals("IS")) { return path + "ICONES/SKILLS/"; }
            if (Entiy.ToUpper().Equals("IM")) { return path + "ICONES/METRICS/"; }
            if (Entiy.ToUpper().Equals("R")) { return path + "RECS/"; }
            if (Entiy.ToUpper().Equals("G")) { return path + "GIFTS/"; }
            if (Entiy.ToUpper().Equals("U")) { return path + "USERS/"; }
            return path;
        }
        public static string GetSenderId()
        {
            if (Environment.OSVersion.Platform == PlatformID.Unix)
            {
                return Environment.GetEnvironmentVariable("SENDER_ID");
            }
            else
                return "";
        }
        public static string GetServerKey()
        {
            if (Environment.OSVersion.Platform == PlatformID.Unix)
            {
                return Environment.GetEnvironmentVariable("SERVER_KEY");
            }
            else
                return "AAAAYdAHNQE:APA91bHczjrRtuOfLmd6OByZhkuJW-AeHbEbXIXD6lsjEcjV7e1qYEeksE2wl-XkH7AVfEcj9OEa3IeY6QGKBT3rP4qKmMtod2cotAo392xyBJaljraIrZQiF4f4TFL5_zf-hGp50Goo";
        }
        public static string GetDomain(IConfiguration configuration)
        {
            return Environment.OSVersion.Platform == PlatformID.Unix ? Environment.GetEnvironmentVariable("DOMAIN") : configuration["Minio:DOMAIN"];
        }
        public static string GetURL(IConfiguration configuration)
        {
            return Environment.OSVersion.Platform == PlatformID.Unix ? Environment.GetEnvironmentVariable("URL") : configuration["Minio:URL"];
        }

   

    }
}
