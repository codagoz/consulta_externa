using Sina.App.Share.Model.ClasificadorDet;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime;
using System.Security.Principal;
using System.Text;
using System.Text.Json;
using System.Threading.Tasks;

namespace Cesi.ConsultaMedica.Business.Model.EvolucionClinica
{

    public class ConsultaM
    {
        public Guid Id { get; set; }
        public string Codigo { get; set; }  

        public Guid TipoRegistroId {  get; set; }
        public string TipoRegistroDesc { get; set; }
        public SisClasificadorDetM TipoRegistro { get; set; } = new SisClasificadorDetM();

        public ConsultaDatosM DatosEvolucion { get; set; } = new ConsultaDatosM();

        public Guid PacienteId { get; set; } = Guid.Empty; // Assuming GenTokens.GenericTokens is a string constant

        public DateTime? FechaConsulta { get; set; } = DateTime.Now;

        public Guid? MedicoId { get; set; } = Guid.Empty; // Assuming GenTokens.GenericTokens is a string constant

        public List<HcRecetaMedicaM>? RecetasList { get; set; } = new List<HcRecetaMedicaM>();

        public List<CompraVentaServicioM>? LaboratorioList { get; set; } = new List<CompraVentaServicioM>();


        public Guid? CvCompraVentaDetId { get; set; }

        public List<MedEvolucionClinicaDiagCieM> MedEvolucionClinicaDignosticoCies { get; set; } = new List<MedEvolucionClinicaDiagCieM>();

        public PersonaMedicoDatoM? PersonaMedico { get; set; }
        public string CreadorDesc { get; internal set; }
        public Guid CreadorId { get; internal set; }
        public DateTime CreadorFecha { get; internal set; }
        public Guid? ModificadorId { get; internal set; }
        public string? ModificadorDesc { get; internal set; }
        public DateTime? ModificadorFecha { get; internal set; }

        public ConsultaM()
        {
        }

    }

    public class HcRecetaMedicaM
    {
        public Guid? Id { get; set; }
        public string? Descripcion { get; set; }
        public List<HcRecetaMedicaDetM>? RecetasList { get; set; } = new List<HcRecetaMedicaDetM>();

    }

    //dummy class to support the transformation
    public class SisClasificadorDetM
    {
        public Guid? Id { get; set; }
        public string? Codigo { get; set; }
        public string? Nombre { get; set; }
        public string? Descripcion { get; set; }
        public Guid? ClasificadorId { get; set; }
    }

    public class HcRecetaMedicaDetM
    {
        public Guid? Id { get; set; }

        Guid? productoId;

        string? productoCodigo;

        string? medicamentoDesc;

        string? productoTipoDesc;

        double? cantidad;

        string? indicaciones;

        bool? isManual;

        double? cantidadExistente;

        ProductoServicioListM? producto;

    }

    //dummy class to support the transformation
    public class ProductoServicioListM
    {
        public Guid? Id { get; set; }
        public string Nombre { get; set; }

        public string Codigo { get; set; }
        public double PrecioBase { get; set; }
        public string Texto1 { get; set; }
        public string UnidadMedidaId { get; set; }
    }

    //dummy class to support the transformation
    public class CompraVentaServicioM 
    {
        public Guid? Id { get; set; }
        public string? Descripcion { get; set; }
    }

    //dummy class to support the transformation
    public class MedEvolucionClinicaDiagCieM
    {
        public Guid? Id { get; set; }
        private string? medDiagnosticoCieDesc;
        private Guid? medDiagnosticoCieId;
        private Guid? medEvolucionClinicaId;
        private bool? activo;
        private string? creadorDesc;
        private DateTime? creadorFecha;
        private Guid? creadorId;
        private string? modificadorDesc;
        private DateTime? modificadorFecha;
        private Guid? modificadorId;

        public string? MedDiagnosticoCieDesc { get => MedDiagnosticoCieDesc1; set => MedDiagnosticoCieDesc1 = value; }
        public string? MedDiagnosticoCieDesc1 { get => medDiagnosticoCieDesc; set => medDiagnosticoCieDesc = value; }
        public Guid? MedDiagnosticoCieId { get => medDiagnosticoCieId; set => medDiagnosticoCieId = value; }
        public Guid? MedEvolucionClinicaId { get => medEvolucionClinicaId; set => medEvolucionClinicaId = value; }
        public bool? Activo { get => activo; set => activo = value; }
        public string? CreadorDesc { get => creadorDesc; set => creadorDesc = value; }
        public DateTime? CreadorFecha { get => creadorFecha; set => creadorFecha = value; }
        public Guid? CreadorId { get => creadorId; set => creadorId = value; }
        public string? ModificadorDesc { get => modificadorDesc; set => modificadorDesc = value; }
        public DateTime? ModificadorFecha { get => modificadorFecha; set => modificadorFecha = value; }
        public Guid? ModificadorId { get => modificadorId; set => modificadorId = value; }
    }

    //dummy class to support the transformation
    public class PersonaMedicoDatoM
    {
        public Guid? Id { get; set; }
        public string? Descripcion { get; set; }
    }

    //dummy class to support the transformation
    public class HcConsultaExternaDatosM
    {
        public string? Id { get; set; }
        public string? Descripcion { get; set; }

    }
}
