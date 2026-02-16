using Microsoft.Extensions.Configuration;
using System;
using System.Globalization;

namespace Api.Extensions
{
    /// <summary>
    /// Configuration extension
    /// </summary>
    public static class ConfigurationExtension
    {
        /// <summary>
        /// Gets the appsettings value or the env value.
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="configuration">The configuration.</param>
        /// <param name="key">The key.</param>
        /// <returns></returns>
        public static T GetEnvValue<T>(this IConfiguration configuration, string key)
        {
            if (string.IsNullOrEmpty(key))
            {
                throw new ArgumentNullException("key");
            }

            if (Environment.OSVersion.Platform == PlatformID.Unix)
            {
                var keySplit = key.Split(":");
                var keyEnv = keySplit[keySplit.Length - 1];
                return (T)Convert.ChangeType(Environment.GetEnvironmentVariable(keyEnv), typeof(T), CultureInfo.InvariantCulture);
            }
            else
            {
                return configuration.GetValue<T>(key);
            }
        }
    }
}
