using Cesi.Common.Shared.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Principal;
using System.Text;
using System.Threading.Tasks;

namespace Sina.App.Share.Model.EvolucionClinica
{
    public class BajaMedicaM:BaseM
    {
        public  DateTime FechaInicioTrabajo { get; set; }
        public DateTime FechaFinBaja { get; set; }
        public DateTime FechaRetorno { get; set; }
        public string? TipoBajaDesc { get; set; }
        public string? MedicoExternoDesc { get; set; }
        public string? Diagnostico { get; set; }
        public string? MotivoBaja { get; set; }
        public string? RecomendacionMedica { get; set; }
        public string? DireccionPacientDesc { get; set; }
        public string? Observacion { get; set; }



    }
}
