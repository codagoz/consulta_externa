using Cesi.Common.Shared.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Sina.App.Share.Model.EvolucionClinica
{
    /// <summary>
    /// la nota de entrada será utilizada para recetas
    /// derivaciones, imagenologia y laboratorio y algunas cosas mas
    /// </summary>
    public class CompraVentaM:BaseM
    {
        public DateTime? FechaReg { get; set; }
        public string? PacienteDesc { get; set; }
        public string? ProveedorDesc { get; set; }
        public string? TipoDesc { get; set; }
        public Guid TipoId { get; set; }
        public string? PersonaTranscritaDesc { get; set; }
        public string? Observaciones { get; set; }

        public List<CompraVentaDetM> Detalle { get; set; } = new List<CompraVentaDetM>();
        public DateTime FechaDoc { get; internal set; }
    }
}
