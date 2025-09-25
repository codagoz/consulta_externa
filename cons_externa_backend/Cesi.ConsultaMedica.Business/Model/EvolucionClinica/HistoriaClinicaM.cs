using Cesi.Common.Shared.Model;
using Cesi.ConsultaMedica.Business.Model.EvolucionClinica;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Sina.App.Share.Model.EvolucionClinica
{
    public class HistoriaClinicaM:BaseM
    {
        public ConsultaM? ConsultaMedica { get; set; }

        [Required]
        public List<BajaMedicaM> BajasMedicas { get; set; }
        [Required]
        public List<CompraVentaM> Recetas { get; set; }
    }
}
