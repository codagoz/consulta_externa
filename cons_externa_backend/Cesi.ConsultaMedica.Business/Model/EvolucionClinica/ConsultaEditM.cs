using Cesi.Common.Shared.Model;
using Cesi.Common.Shared.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime;
using System.Text;
using System.Threading.Tasks;

namespace Sina.App.Share.Model.EvolucionClinica
{
    public class ConsultaEditM : BaseM
    {
        public DateTime FechaConsulta { get; set; }
        public string? Codigo { get; set; }
        public string? TextoA { get; set; }
        public string? TextoB { get; set; }
        public string? TextoC { get; set; }
        public string? TextoD { get; set; }
        public long TipoRegistroId { get; set; }
        public long diagnosticoCiePrincipalId { get; set; }
        public List<long>? DiagnosticoCie { get; set; }
        public long PersonaId { get; set; }
        public bool EsEditable { get; set; } = false;

    }
}
