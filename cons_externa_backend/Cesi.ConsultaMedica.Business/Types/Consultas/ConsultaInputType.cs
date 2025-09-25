using Cesi.Common.Shared.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Cesi.ConsultaMedica.Business.Types.Consultas
{
    public class ConsultaInputType : BaseM
    {
        internal string datosEvolucion;

        public DateTime FechaConsulta { get; set; }

        public string? Codigo { get; set; }

        public string? TextoA { get; set; }

        public string? TextoB { get; set; }

        public string? TextoC { get; set; }

        public string? TextoD { get; set; }

        public Guid TipoRegistroId { get; set; }

        public Guid diagnosticoCiePrincipalId { get; set; }
        public List<Guid>? DiagnosticoCie { get; set; }
        public Guid PersonaId { get; set; }
        public bool EsEditable { get; set; } = false;
    }
}