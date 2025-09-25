
using Cesi.ConsultaMedica.DataBase.Model;
using Cesi.ConsultaMedica.Interceptors;
using HotChocolate.AspNetCore;
using Microsoft.AspNetCore.Authentication.BearerToken;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Options;
using Microsoft.IdentityModel.Tokens;

namespace Cesi.ConsultaMedica
{
    public class Program
    {
        public static void Main(string[] args)
        {
            var builder = WebApplication.CreateBuilder(args);
            // Add services to the container.
            var vConection = builder.Configuration.GetConnectionString("ConsultaMedicaDB");

            // 1. Define una política CORS para permitir orígenes localhost
            var DevelopmentCorsPolicy = "_developmentCorsPolicy";

            builder.Services.AddCors(options =>
            {
                options.AddPolicy(name: DevelopmentCorsPolicy,
                                  policy =>
                                  {
                                      // ¡Esta es la parte clave!
                                      // Permite cualquier origen que COMIENCE con http://localhost
                                      policy.SetIsOriginAllowed(origin => origin.StartsWith("http://localhost"))
                                            .AllowAnyHeader() // Permite cualquier cabecera (Content-Type, Authorization, etc.)
                                            .AllowAnyMethod(); // Permite cualquier método HTTP (GET, POST, PUT, DELETE, OPTIONS)

                                      // Si necesitas enviar/recibir credenciales (cookies, encabezados de autenticación)
                                      // descomenta la siguiente línea. Recuerda que AllowCredentials() no es compatible
                                      // con AllowAnyOrigin() si alguna vez usaras esa opción (que no es recomendable).
                                      // policy.AllowCredentials();
                                  });

                // Puedes añadir otras políticas aquí si es necesario, por ejemplo, para producción:
                // options.AddPolicy(name: "ProductionPolicy", ...)
            });

            //PARA CONEXION NORMAL
            builder.Services.AddDbContextPool<ConsultaMedicaContext>(options => options.UseNpgsql(vConection));

            // Add services to the container.
            builder.Services.AddControllers();

            // Learn more about configuring Swagger/OpenAPI at https://aka.ms/aspnetcore/swashbuckle
            builder.Services.AddEndpointsApiExplorer();
            builder.Services.AddSwaggerGen();

            //Configurando la configurando el path para los archivos estaticos
            string signingKeyString = builder.Configuration["Jwt:SSUT:Key"];
            string issuer = builder.Configuration["Jwt:SSUT:Issuer"];
            string audience = builder.Configuration["Jwt:SSUT:Audience"];
            string urls = builder.Configuration["UrlsFile:url"];

            SymmetricSecurityKey signingKeySK = new SymmetricSecurityKey(System.Text.Encoding.UTF8.GetBytes(signingKeyString));

            //Register the JWT authentication scheme
            //https://chillicream.com/docs/hotchocolate/v13/security/authentication
            var securityKeysList = new List<SecurityKey>
            {
                signingKeySK
            };
            
            builder.Services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
            .AddJwtBearer(options =>
            {
                // Replace with your Identity Server's address
                options.TokenValidationParameters = new TokenValidationParameters
                {
                    // Configure validation parameters as needed
                    ValidIssuer = issuer,
                    ValidAudience = audience,
                    ValidateIssuerSigningKey = true,
                    IssuerSigningKey = signingKeySK, // Replace with your Identity Server's signing keys
                    //ValidateIssuer = true,
                    //ValidateAudience = true,
                    //ValidateLifetime = true,
                    //ClockSkew = TimeSpan.Zero
                };
            }).Services.AddAuthorization();

            builder.Services.AddGraphQLServer()
            .AddAuthorization()
            .AddConsultaTypes()
            .AddQueryType()
            .AddMutationType()
            .AddProjections()
            .AddFiltering()
            .AddSorting()
           .RegisterDbContextFactory<ConsultaMedicaContext>()
           .AddHttpRequestInterceptor<CustomHttpRequestInterceptor>(); 


            var app = builder.Build();
            //app.UseCors(options =>
            //            options.AllowAnyOrigin()
            //           .AllowAnyMethod()
            //           .AllowAnyHeader());

            // Configure the HTTP request pipeline.
            if (app.Environment.IsDevelopment())
            {
                app.UseSwagger();
                app.UseSwaggerUI();
            }

            app.UseAuthentication();
            app.UseAuthorization();
            app.MapGraphQL();
            app.MapControllers();

            app.Run();
        }
    }
}
