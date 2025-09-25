using Cesi.Common.Shared.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Cesi.ConsultaMedica.Business.Model.EvolucionClinica
{
    public class MedEvolucionClinicaDignosticoCieM:BaseM
    {
        public String? MedDiagnosticoCieDesc { get; set; }
        public Guid? MedDiagnosticoCieId { get; set; }
        public Guid? MedEvolucionClinicaId { get; set; }
        public bool? Activo { get; set; }
        public String? CreadorDesc { get; set; }
        public DateTime? CreadorFecha { get; set; }
        public Guid? CreadorId { get; set; }
        public String? ModificadorDesc { get; set; }
        public DateTime? ModificadorFecha { get; set; }
        public Guid? ModificadorId { get; set; }
    }
}
