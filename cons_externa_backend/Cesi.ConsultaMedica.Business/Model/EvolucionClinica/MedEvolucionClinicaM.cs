using Cesi.Common.Shared.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime;
using System.Security.Principal;
using System.Text;
using System.Threading.Tasks;

namespace Sina.App.Share.Model.EvolucionClinica
{
    public class MedEvolucionClinicaM : BaseM
    {
        public string? Codigo { get; set; }
        public string? TextoA { get; set; }
        public string? TextoB { get; set; }
        public string? TextoC { get; set; }
        public string? TextoD { get; set; }
        public long TipoRegistroId { get; set; }
        public long diagnosticoCiePrincipalId { get; set; }
        public List<long>? DiagnosticoCie { get; set; }
        public long PersonaId { get; set; }
        public long  CodigoVentaId { get; set; } //Este codigo de venta, se tendrá que eliminar

    }
}
