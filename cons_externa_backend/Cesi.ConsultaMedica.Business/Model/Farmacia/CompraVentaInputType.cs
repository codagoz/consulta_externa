using Cesi.Common.Shared.Model;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Threading.Tasks;

namespace Sina.App.Share.Types.Farmacia
{
    public class CompraVentaInputType : BaseM
    {
        public string datosEvolucion { get; set; }

        public DateTime FechaDoc { get; set; }
        public DateTime FechaInicioTratamiento { get; set; }
        //public string CodigoCv { get; set; }
        //public bool EsCompra { get; set; }

        /// <summary>
        /// Para identificar el tipo de receta, si es liname, externa, etc
        /// </summary>
        public long TipoId { get; set; }
        /// <summary>
        /// Persona que compra o vende el servicio, en este caso nombre paciente
        /// </summary>
        public Guid PersonaRecibeVendeId { get; set; }

        /// <summary>
        /// Persona que trascribe la receta
        /// </summary>
        public long? PersonaTranscribeId { get; set; }

        /// <summary>
        /// Proveedor en este caso cuando atiende el seguro es el seguro y es venta
        /// cuando es una derivación vienes a ser una orden de compra, y ya no va el seguro
        /// </summary>
        ///public long ProveedorId { get; set; }

        /// <summary>
        /// Hoja de evolucion en este caso tiene que ser el Id de las consulta.
        /// a la que esta asociada la receta
        /// </summary>
        public Guid HojaEvolucionId { get; set; }
        public string TextA { get; set; }



        public List<CompraVentaDetalleInputType>? Detalle { get; set; }
    }
}
