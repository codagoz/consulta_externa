using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Cesi.ConsultaMedica.Business.Model.EvolucionClinica
{
    public class ConsultaDatosM
    {
        /// <summary>
        /// Para consulta externa motivo de consulta, para UTI:No poner nada
        /// </summary>
        public string? MotivoConsulta { get; set; }
        /// <summary>
        /// Examen Fisico
        /// </summary>
        public string? ExamenFisico { get; set; }
        /// <summary>
        /// Motivo de diagnostico
        /// </summary>
        public string? DiagnosticoExt { get; set; }

        /// <summary>
        /// Motivo de diagnostico
        /// </summary>
        public string? Tratamiento { get; set; }
        /// <summary>
        /// Tratamiento
        /// </summary>
        public string? Recomendaciones { get; set; }
        /// <summary>
        /// Recomendaciones
        /// </summary>
        public string? Observaciones { get; set; }

    }
}
