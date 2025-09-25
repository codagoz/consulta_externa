using Cesi.Common.Shared.Model.Response;
using Cesi.ConsultaMedica.Business.Model.EvolucionClinica;
using Cesi.ConsultaMedica.Business.Types.Consultas;
using Cesi.ConsultaMedica.DataBase.Model;
using Sina.App.Historia.Clinica.Business.EvolucionClinica;
using Sina.App.Share.Model.EvolucionClinica;
using System.Security.Claims;

namespace Sina.App.Historia.Clinica.GraphQL.Mutations.Consulta
{
    [ExtendObjectType(OperationTypeNames.Mutation)]
    public class ConsultaMedicaMutation
    {
        public async Task<ConsultaInputType> CreateConsulta([Service] ConsultaMedicaContext context, ConsultaInputType inputConsulta)
        {
            HistoriaClinicaBL historiaClinica = HistoriaClinicaBL.Create(context);
            var repues = await historiaClinica.RegistrarConsutlaV2(inputConsulta, Guid.Empty);
            return await Task.FromResult(repues);
        }

        public async Task<MessageInfo<ConsultaM>> SaveMedicalEvolution([Service] ConsultaMedicaContext context,
            ClaimsPrincipal? principal, ConsultaM inputConsultaMut)
        {
            var ident = principal.FindFirstValue(ClaimTypes.NameIdentifier);
            var identName = principal.FindFirstValue(ClaimTypes.Name);
            var userId = Guid.Parse(ident);
            HistoriaClinicaBL historiaClinica = HistoriaClinicaBL.Create(context);
            var repues = await historiaClinica.RegistrarConsulta(inputConsultaMut, userId);
            return repues;
        }

        public async Task<MessageInfo<RecetaMedicaM>> SaveRecetaMedica([Service] ConsultaMedicaContext context,
            ClaimsPrincipal? principal, RecetaMedicaM inputRecetaMut)
        {
            var ident = principal.FindFirstValue(ClaimTypes.NameIdentifier);
            var identName = principal.FindFirstValue(ClaimTypes.Name);
            var userId = Guid.Parse(ident);
            HistoriaClinicaBL historiaClinica = HistoriaClinicaBL.Create(context);
            var repues = await historiaClinica.RegistrarRecetaMedica(inputRecetaMut, userId);
            return repues;
        }

    //    public async Task<MessageInfo<RecetaMedicaM>> SaveLaboratorioMedica([Service] ConsultaMedicaContext context,
    //ClaimsPrincipal? principal, Labr inputRecetaMut)
    //    {
    //        var ident = principal.FindFirstValue(ClaimTypes.NameIdentifier);
    //        var identName = principal.FindFirstValue(ClaimTypes.Name);
    //        var userId = Guid.Parse(ident);
    //        HistoriaClinicaBL historiaClinica = HistoriaClinicaBL.Create(context);
    //        var repues = await historiaClinica.RegistrarRecetaMedica(inputRecetaMut, userId);
    //        return repues;
    //    }
    }
}
