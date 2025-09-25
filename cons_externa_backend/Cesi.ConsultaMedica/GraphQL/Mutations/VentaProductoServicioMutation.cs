

using Cesi.ConsultaMedica.DataBase.Model;
using Sina.App.Historia.Clinica.Business.NotaEntradaSalida;
using Sina.App.Share.Model.Ventas;

namespace Cesi.ConsultaMedica.GraphQL.Mutations
{
    [ExtendObjectType(OperationTypeNames.Mutation)]
    public class VentaProductoServicioMutation
    {
        public async Task<CompraVentaEditM> CreateProdServiceSales([Service] ConsultaMedicaContext context, CompraVentaEditM inputConsultaMut)
        {
            NotaEntradaSalidaBL historiaClinica = NotaEntradaSalidaBL.Create(context);
            var repues = await historiaClinica.saveSalesBuy(inputConsultaMut, Guid.Empty);
            return await Task.FromResult(repues);
        }
    }
}
