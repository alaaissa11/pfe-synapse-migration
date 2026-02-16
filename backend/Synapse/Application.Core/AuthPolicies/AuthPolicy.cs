using Microsoft.AspNetCore.Authorization;

namespace Synapse.Application.Core
{
    public class AuthPolicy
    {
        public const string _Admin = "Admin";
        public const string _Simple = "Simple";
        public static AuthorizationPolicy AdminPolicy()
        {
            return new AuthorizationPolicyBuilder().AddAuthenticationSchemes("Bearer").RequireAuthenticatedUser().RequireRole(_Admin).Build();

        }
        public static AuthorizationPolicy SimplePolicy()
        {
            return new AuthorizationPolicyBuilder().AddAuthenticationSchemes("Bearer").RequireAuthenticatedUser().RequireRole(_Simple).Build();

        }

    }
}
