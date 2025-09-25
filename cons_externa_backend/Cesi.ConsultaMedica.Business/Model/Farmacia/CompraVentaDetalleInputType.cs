using Cesi.Common.Shared.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Principal;
using System.Text;
using System.Threading.Tasks;

namespace Sina.App.Share.Types.Farmacia
{
    public class CompraVentaDetalleInputType : BaseM
    {
        public Guid ProductoServicioId { get; set; }
        public decimal Cantidad { get; set; }
        public decimal PrecioCompra { get; set; }
        public decimal PrecioVenta { get; set; }
        public string Observaciones { get; set; }
    }
}
