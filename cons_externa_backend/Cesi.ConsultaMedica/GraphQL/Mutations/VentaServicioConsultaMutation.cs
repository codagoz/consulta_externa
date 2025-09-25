

using Cesi.Common.Shared.Model.Response;
using Cesi.ConsultaMedica.DataBase.Model;
using Microsoft.AspNetCore.Authorization;
using Sina.App.Historia.Clinica.Business.NotaEntradaSalida;
using Sina.App.Share.Model.Ventas;
using System.Security.Claims;

namespace Cesi.ConsultaMedica.GraphQL.Mutations
{
    /// <summary>
    /// Es para la venta de servicios o productos en consultorio por parte del médico.
    /// </summary>
    [ExtendObjectType(OperationTypeNames.Mutation)]
    public class VentaServicioConsultaMutation
    {

        IConfiguration _configuration;
        public VentaServicioConsultaMutation(IConfiguration configuration)
        {
            _configuration = configuration;
        }


        public async Task<MessageInfo<CompraVentaConsultorioM>> CreateMedicalAppointment(
            [Service] ConsultaMedicaContext  context, 
            ClaimsPrincipal? principal,
            CompraVentaConsultorioM inputConsultaMut)
        {
            var ident=principal.FindFirstValue(ClaimTypes.NameIdentifier);
            var identName = principal.FindFirstValue(ClaimTypes.Name);
            var userId=Guid.Parse(ident); 
            //var claims = await AuthorizationService.AuthorizeAsync(user, "my_policy");
            NotaEntradaSalidaBL historiaClinica = NotaEntradaSalidaBL.Create(context);
            var repues = await historiaClinica.saveMedicalAppointment(inputConsultaMut, userId,identName);

            return await Task.FromResult(repues);
        }
    }
}
