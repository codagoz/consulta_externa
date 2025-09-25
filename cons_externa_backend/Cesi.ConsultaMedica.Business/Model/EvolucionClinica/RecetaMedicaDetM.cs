using Cesi.Common.Shared.Model;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Sina.App.Share.Model.EvolucionClinica
{
    public class RecetaMedicaDetM : BaseM
    {
        public string? Codigo { get; set; }
        public string? ProductoDesc { get; set; }
        public Guid ProductoId { get; set; }
        public string? Observaciones { get; set; }
        public decimal Cantidad { get; set; } = 0.0M;
        public decimal PrecioCompra { get; set; } = 0.0M;
        public decimal PrecioVenta { get; set; } = 0.0M;
    }
}
