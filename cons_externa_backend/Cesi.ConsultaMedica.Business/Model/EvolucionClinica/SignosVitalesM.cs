using Cesi.Common.Shared.Model;
using Cesi.Common.Shared.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Sina.App.Share.Model.EvolucionClinica
{
    public class SignosVitalesM:BaseM
    {
        public DateTime FechaReg { get; set; }
        public string? Peso { get; set; }
        public string? FrecCardiaca { get; set; }
        public string? FrecRespiratoria { get; set; }
        public string? Edad { get; set; }
        public string? Talla { get; set; }
        public string? Temperatura { get; set; }
        public string? PArterial { get; set; }
    }
}
