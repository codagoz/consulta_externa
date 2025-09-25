using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class SisClasificadorDet
{
    public Guid Id { get; set; }

    public string Nombre { get; set; } = null!;

    public string? Descripcion { get; set; }

    public string? Codigo { get; set; }

    public bool Activo { get; set; }

    public Guid SisClasificadorId { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public int? AssiId { get; set; }

    public int? AssiDbId { get; set; }

    public virtual ICollection<AfilAfiliado> AfilAfiliadoBdpaEstados { get; set; } = new List<AfilAfiliado>();

    public virtual ICollection<AfilAfiliado> AfilAfiliadoEstados { get; set; } = new List<AfilAfiliado>();

    public virtual ICollection<AfilAfiliado> AfilAfiliadoParentestos { get; set; } = new List<AfilAfiliado>();

    public virtual ICollection<AfilPlanillaAporteDet> AfilPlanillaAporteDetEstados { get; set; } = new List<AfilPlanillaAporteDet>();

    public virtual ICollection<AfilPlanillaAporteDet> AfilPlanillaAporteDetJornadaLaborals { get; set; } = new List<AfilPlanillaAporteDet>();

    public virtual ICollection<AfilPlanillaAporteDet> AfilPlanillaAporteDetSexos { get; set; } = new List<AfilPlanillaAporteDet>();

    public virtual ICollection<AfilSeguroTipo> AfilSeguroTipos { get; set; } = new List<AfilSeguroTipo>();

    public virtual ICollection<AgendaEvento> AgendaEventoAlarmas { get; set; } = new List<AgendaEvento>();

    public virtual ICollection<AgendaEvento> AgendaEventoRepetirs { get; set; } = new List<AgendaEvento>();

    public virtual ICollection<AgendaEvento> AgendaEventoTipoAgenda { get; set; } = new List<AgendaEvento>();

    public virtual ICollection<AgendaEvento> AgendaEventoTipoOrigens { get; set; } = new List<AgendaEvento>();

    public virtual ICollection<AlmEntradaSalidaDet> AlmEntradaSalidaDets { get; set; } = new List<AlmEntradaSalidaDet>();

    public virtual ICollection<AlmEntradaSalidum> AlmEntradaSalidumOrigenTipos { get; set; } = new List<AlmEntradaSalidum>();

    public virtual ICollection<AlmEntradaSalidum> AlmEntradaSalidumTipos { get; set; } = new List<AlmEntradaSalidum>();

    public virtual ICollection<AlmHojaProdServicio> AlmHojaProdServicios { get; set; } = new List<AlmHojaProdServicio>();

    public virtual ICollection<ArchivoCache> ArchivoCacheOrigenTipos { get; set; } = new List<ArchivoCache>();

    public virtual ICollection<ArchivoCache> ArchivoCacheTipos { get; set; } = new List<ArchivoCache>();

    public virtual ICollection<CcajaIngresoEgresoPagoDet> CcajaIngresoEgresoPagoDets { get; set; } = new List<CcajaIngresoEgresoPagoDet>();

    public virtual ICollection<CcajaIngresoEgreso> CcajaIngresoEgresos { get; set; } = new List<CcajaIngresoEgreso>();

    public virtual ICollection<ContImpuesto> ContImpuestoAplicacionTipos { get; set; } = new List<ContImpuesto>();

    public virtual ICollection<ContImpuesto> ContImpuestoTransaccionUsos { get; set; } = new List<ContImpuesto>();

    public virtual ICollection<ContPlanCuenta> ContPlanCuenta { get; set; } = new List<ContPlanCuenta>();

    public virtual ICollection<CvOrdenCompraVentaDet> CvOrdenCompraVentaDets { get; set; } = new List<CvOrdenCompraVentaDet>();

    public virtual ICollection<CvOrdenCompraVentum> CvOrdenCompraVentumEstados { get; set; } = new List<CvOrdenCompraVentum>();

    public virtual ICollection<CvOrdenCompraVentum> CvOrdenCompraVentumOrigenTipos { get; set; } = new List<CvOrdenCompraVentum>();

    public virtual ICollection<DocDocumentoDetPlantilla> DocDocumentoDetPlantillas { get; set; } = new List<DocDocumentoDetPlantilla>();

    public virtual ICollection<DocDocumentoDet> DocDocumentoDets { get; set; } = new List<DocDocumentoDet>();

    public virtual ICollection<DocDocumentoEtiquetum> DocDocumentoEtiqueta { get; set; } = new List<DocDocumentoEtiquetum>();

    public virtual ICollection<DocDocumentoPlantilla> DocDocumentoPlantillas { get; set; } = new List<DocDocumentoPlantilla>();

    public virtual ICollection<DocDocumento> DocDocumentos { get; set; } = new List<DocDocumento>();

    public virtual ICollection<GenContacto> GenContactoOritenTipos { get; set; } = new List<GenContacto>();

    public virtual ICollection<GenContacto> GenContactoTipoContactoDatos { get; set; } = new List<GenContacto>();

    public virtual ICollection<GenEtiquetum> GenEtiqueta { get; set; } = new List<GenEtiquetum>();

    public virtual ICollection<GenLugar> GenLugars { get; set; } = new List<GenLugar>();

    public virtual ICollection<GenUnidadMedidum> GenUnidadMedida { get; set; } = new List<GenUnidadMedidum>();

    public virtual ICollection<MedDiagnosticoCie> MedDiagnosticoCies { get; set; } = new List<MedDiagnosticoCie>();

    public virtual ICollection<MedHistoriaClinica> MedHistoriaClinicas { get; set; } = new List<MedHistoriaClinica>();

    public virtual ICollection<MedLaboInformeEstudioDet> MedLaboInformeEstudioDets { get; set; } = new List<MedLaboInformeEstudioDet>();

    public virtual ICollection<MedLaboInformeEstudioPlantillaDet> MedLaboInformeEstudioPlantillaDets { get; set; } = new List<MedLaboInformeEstudioPlantillaDet>();

    public virtual ICollection<MedLaboInformeEstudioPlantillaValRefDet> MedLaboInformeEstudioPlantillaValRefDetDesdeTipos { get; set; } = new List<MedLaboInformeEstudioPlantillaValRefDet>();

    public virtual ICollection<MedLaboInformeEstudioPlantillaValRefDet> MedLaboInformeEstudioPlantillaValRefDetHastaTipos { get; set; } = new List<MedLaboInformeEstudioPlantillaValRefDet>();

    public virtual ICollection<MsjMensaje> MsjMensajes { get; set; } = new List<MsjMensaje>();

    public virtual ICollection<PerPersonaJuridica> PerPersonaJuridicas { get; set; } = new List<PerPersonaJuridica>();

    public virtual ICollection<PerPersonaNatural> PerPersonaNaturalHcTipoSangres { get; set; } = new List<PerPersonaNatural>();

    public virtual ICollection<PerPersonaNatural> PerPersonaNaturalSexos { get; set; } = new List<PerPersonaNatural>();

    public virtual SisClasificador SisClasificador { get; set; } = null!;

    public virtual ICollection<SisLog> SisLogs { get; set; } = new List<SisLog>();

    public virtual ICollection<SisRegistroAccione> SisRegistroAcciones { get; set; } = new List<SisRegistroAccione>();
}
