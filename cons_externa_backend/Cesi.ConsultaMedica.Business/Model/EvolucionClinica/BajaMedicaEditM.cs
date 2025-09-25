using Cesi.Common.Shared.Model;

namespace Sina.App.Share.Model.EvolucionClinica
{
    public class BajaMedicaEditM : BaseM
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
