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
    public class RecetaMedicaM:BaseM
    {
        public DateTime? FechaReg { get; set; }
        public Guid PacienteId { get; internal set; }
        public string? PacienteDesc { get; set; }
        public string? TipoDesc { get; set; }
        public Guid TipoId { get; set; }
        public Guid HistoriaClinicaId { get; set; }
        public string? PersonaTranscritaDesc { get; set; }
        public string? Observaciones { get; set; }

        public List<RecetaMedicaDetM> DetalleList { get; set; } = new List<RecetaMedicaDetM>();
        public DateTime FechaDoc { get; internal set; }
        public string Codigo { get; internal set; }

        public string CreadorDesc { get; internal set; }
        public Guid CreadorId { get; internal set; }
        public DateTime CreadorFecha { get; internal set; }
        public Guid? ModificadorId { get; internal set; }
        public string? ModificadorDesc { get; internal set; }
        public DateTime? ModificadorFecha { get; internal set; }
    }
}
