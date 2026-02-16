using Microsoft.Extensions.Configuration;
using System;

namespace Queries.Services.Helpers
{
    public class EnvirementVarriableHelper
    {
        /// <summary>
        /// Rsult : /LOCAL/ or /DEV/ ...
        /// </summary>
        /// <param name="configuration"></param>
        /// <returns></returns>
        public static string GetDomain(IConfiguration configuration)
        {
            return Environment.OSVersion.Platform == PlatformID.Unix ? Environment.GetEnvironmentVariable("DOMAIN") : configuration["Minio:DOMAIN"];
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
        /// <summary>
        /// Result exmple : LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/ICONES/SKILLS/
        /// </summary>
        /// <param name="configuration"></param>
        /// <param name="Entiy"></param>
        /// <returns></returns>
        public static string GetPath(IConfiguration configuration, string Entiy)
        {
            //Result exemple : LOCAL/3dd5cfe1-025d-4d66-8833-c88601c8a99e/ICONES/SKILLS/
            
           string path = $"{GetDomain(configuration)}{GetOrganisationId()}/"; 

            if (Entiy.ToUpper().Equals("IS")) { return "/LOCAL/ICONESD/IS/"; }
            if (Entiy.ToUpper().Equals("IM")) { return "/LOCAL/ICONESD/IM/"; }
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
        /// <summary>
        /// exemple : https://synapse-connecteur-api.staging.addinn.com/
        /// </summary>
        /// <param name="configuration"></param>
        /// <returns></returns>
        public static string GetMinioURL(IConfiguration configuration)
        {
           // return Environment.OSVersion.Platform == PlatformID.Unix ? Environment.GetEnvironmentVariable("URL") : configuration["Minio:URL"];
            return Environment.OSVersion.Platform == PlatformID.Unix ? Environment.GetEnvironmentVariable("URL") : "http://localhost:5000/";
        }

        public static string GetGiftsPath(IConfiguration configuration)
        {
            return $"{GetDomain(configuration)}/{GetOrganisationId()}/GIFTS/";

        }

    }
}
