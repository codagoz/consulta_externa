using HotChocolate.AspNetCore;
using HotChocolate.Execution;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authentication.JwtBearer;

namespace Cesi.ConsultaMedica.Interceptors
{
    public class CustomHttpRequestInterceptor : DefaultHttpRequestInterceptor
    {
        private readonly IConfiguration _configuration;

        public CustomHttpRequestInterceptor(IConfiguration configuration)
        {
            _configuration = configuration;
        }

        public override async ValueTask OnCreateAsync(
        HttpContext context,
        IRequestExecutor requestExecutor,
        OperationRequestBuilder requestBuilder,
        CancellationToken cancellationToken)
        {
            // Assuming you have the access token as a string
            if (context.Request.Headers.TryGetValue("Authorization", out var accessToken))
            {
                try
                { 
                    AuthenticateResult authenticateResult = await context.AuthenticateAsync(JwtBearerDefaults.AuthenticationScheme);
                    await base.OnCreateAsync(context, requestExecutor, requestBuilder, cancellationToken);
                }
                catch (Exception ex)
                {
                    Console.WriteLine($"{ex.Message}");
                }
            }
        }
    }
}
