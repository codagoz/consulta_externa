using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class ConsultaMedicaContext : DbContext
{
    public ConsultaMedicaContext()
    {
    }

    public ConsultaMedicaContext(DbContextOptions<ConsultaMedicaContext> options)
        : base(options)
    {
    }

    public virtual DbSet<AdmCargo> AdmCargos { get; set; }

    public virtual DbSet<AdmCargoEtiquetum> AdmCargoEtiqueta { get; set; }

    public virtual DbSet<AdmCargoProdServicio> AdmCargoProdServicios { get; set; }

    public virtual DbSet<AdmPersonaCargo> AdmPersonaCargos { get; set; }

    public virtual DbSet<AdmSucursal> AdmSucursals { get; set; }

    public virtual DbSet<AfilAfiliado> AfilAfiliados { get; set; }

    public virtual DbSet<AfilAfiliadoArchivo> AfilAfiliadoArchivos { get; set; }

    public virtual DbSet<AfilAfiliadoAutorizacion> AfilAfiliadoAutorizacions { get; set; }

    public virtual DbSet<AfilPlanillaAporte> AfilPlanillaAportes { get; set; }

    public virtual DbSet<AfilPlanillaAporteDet> AfilPlanillaAporteDets { get; set; }

    public virtual DbSet<AfilSeguroTipo> AfilSeguroTipos { get; set; }

    public virtual DbSet<AfilSeguroTipoEtiquetum> AfilSeguroTipoEtiqueta { get; set; }

    public virtual DbSet<AgendaEvento> AgendaEventos { get; set; }

    public virtual DbSet<AgendaEventoEtiquetum> AgendaEventoEtiqueta { get; set; }

    public virtual DbSet<AgendaEventoEvtExcepcion> AgendaEventoEvtExcepcions { get; set; }

    public virtual DbSet<AgendaEventoExcepcion> AgendaEventoExcepcions { get; set; }

    public virtual DbSet<AgendaReserva> AgendaReservas { get; set; }

    public virtual DbSet<AlmAlmacen> AlmAlmacens { get; set; }

    public virtual DbSet<AlmAlmacenEtiquetum> AlmAlmacenEtiqueta { get; set; }

    public virtual DbSet<AlmEntradaSalidaDet> AlmEntradaSalidaDets { get; set; }

    public virtual DbSet<AlmEntradaSalidum> AlmEntradaSalida { get; set; }

    public virtual DbSet<AlmHojaProdServicio> AlmHojaProdServicios { get; set; }

    public virtual DbSet<AlmProductoServicio> AlmProductoServicios { get; set; }

    public virtual DbSet<AlmProductoServicioEtiquetum> AlmProductoServicioEtiqueta { get; set; }

    public virtual DbSet<ArchivoCache> ArchivoCaches { get; set; }

    public virtual DbSet<CcajaIngresoEgreso> CcajaIngresoEgresos { get; set; }

    public virtual DbSet<CcajaIngresoEgresoDetImpuesto> CcajaIngresoEgresoDetImpuestos { get; set; }

    public virtual DbSet<CcajaIngresoEgresoPagoDet> CcajaIngresoEgresoPagoDets { get; set; }

    public virtual DbSet<ContFactura> ContFacturas { get; set; }

    public virtual DbSet<ContImpuesto> ContImpuestos { get; set; }

    public virtual DbSet<ContPlanCuenta> ContPlanCuentas { get; set; }

    public virtual DbSet<CvOrdenCompraVentaDet> CvOrdenCompraVentaDets { get; set; }

    public virtual DbSet<CvOrdenCompraVentaEtiquetum> CvOrdenCompraVentaEtiqueta { get; set; }

    public virtual DbSet<CvOrdenCompraVentum> CvOrdenCompraVenta { get; set; }

    public virtual DbSet<DocDocumento> DocDocumentos { get; set; }

    public virtual DbSet<DocDocumentoDestino> DocDocumentoDestinos { get; set; }

    public virtual DbSet<DocDocumentoDet> DocDocumentoDets { get; set; }

    public virtual DbSet<DocDocumentoDetPlantilla> DocDocumentoDetPlantillas { get; set; }

    public virtual DbSet<DocDocumentoEtiquetum> DocDocumentoEtiqueta { get; set; }

    public virtual DbSet<DocDocumentoPlantilla> DocDocumentoPlantillas { get; set; }

    public virtual DbSet<GenContacto> GenContactos { get; set; }

    public virtual DbSet<GenContactoGrupoRel> GenContactoGrupoRels { get; set; }

    public virtual DbSet<GenEtiquetum> GenEtiqueta { get; set; }

    public virtual DbSet<GenLugar> GenLugars { get; set; }

    public virtual DbSet<GenUnidadMedidum> GenUnidadMedida { get; set; }

    public virtual DbSet<MedCondicionMedica> MedCondicionMedicas { get; set; }

    public virtual DbSet<MedDiagnosticoCie> MedDiagnosticoCies { get; set; }

    public virtual DbSet<MedEvolucionClinicaDignosticoCie> MedEvolucionClinicaDignosticoCies { get; set; }

    public virtual DbSet<MedEvolucionClinicaEtiquetum> MedEvolucionClinicaEtiqueta { get; set; }

    public virtual DbSet<MedHistoriaClinica> MedHistoriaClinicas { get; set; }

    public virtual DbSet<MedLaboInformeEstudioDet> MedLaboInformeEstudioDets { get; set; }

    public virtual DbSet<MedLaboInformeEstudioPlantillaDet> MedLaboInformeEstudioPlantillaDets { get; set; }

    public virtual DbSet<MedLaboInformeEstudioPlantillaValRefDet> MedLaboInformeEstudioPlantillaValRefDets { get; set; }

    public virtual DbSet<MsjMensaje> MsjMensajes { get; set; }

    public virtual DbSet<MsjMensajeDestino> MsjMensajeDestinos { get; set; }

    public virtual DbSet<PerEntidad> PerEntidads { get; set; }

    public virtual DbSet<PerEntidadEtiquetum> PerEntidadEtiqueta { get; set; }

    public virtual DbSet<PerPersonaJuridica> PerPersonaJuridicas { get; set; }

    public virtual DbSet<PerPersonaNatural> PerPersonaNaturals { get; set; }

    public virtual DbSet<ProdProductoServicioDiagnosticoCie> ProdProductoServicioDiagnosticoCies { get; set; }

    public virtual DbSet<SisClasificador> SisClasificadors { get; set; }

    public virtual DbSet<SisClasificadorDet> SisClasificadorDets { get; set; }

    public virtual DbSet<SisLog> SisLogs { get; set; }

    public virtual DbSet<SisRegistroAccione> SisRegistroAcciones { get; set; }

    public virtual DbSet<SisRol> SisRols { get; set; }

    public virtual DbSet<SisRolClaim> SisRolClaims { get; set; }

    public virtual DbSet<SisUserClaim> SisUserClaims { get; set; }

    public virtual DbSet<SisUserLogin> SisUserLogins { get; set; }

    public virtual DbSet<SisUserRole> SisUserRoles { get; set; }

    public virtual DbSet<SisUserToken> SisUserTokens { get; set; }

    public virtual DbSet<SisUsuario> SisUsuarios { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<AdmCargo>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_adm_cargo_id");

            entity.ToTable("adm_cargo");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.DependenciaPadreId).HasColumnName("dependencia_padre_id");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .HasColumnName("descripcion");
            entity.Property(e => e.EmpresaId).HasColumnName("empresa_id");
            entity.Property(e => e.Etiquetas)
                .HasComment("Se puede etiquetar Tipo Cargo como de areas, de trabajo, los comites institucionales.")
                .HasColumnName("etiquetas");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .HasColumnName("nombre");
            entity.Property(e => e.SucursalId).HasColumnName("sucursal_id");

            entity.HasOne(d => d.DependenciaPadre).WithMany(p => p.InverseDependenciaPadre)
                .HasForeignKey(d => d.DependenciaPadreId)
                .HasConstraintName("fk_adm_cargo_adm_cargo_padre_id");

            entity.HasOne(d => d.Empresa).WithMany(p => p.AdmCargos)
                .HasForeignKey(d => d.EmpresaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_adm_cargo_per_persona_juridica_id");

            entity.HasOne(d => d.Sucursal).WithMany(p => p.AdmCargos)
                .HasForeignKey(d => d.SucursalId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_adm_cargo_adm_sucursal_id");
        });

        modelBuilder.Entity<AdmCargoEtiquetum>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_adm_cargo_etiqueta");

            entity.ToTable("adm_cargo_etiqueta");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo)
                .HasDefaultValue(true)
                .HasColumnName("activo");
            entity.Property(e => e.CargoId).HasColumnName("cargo_id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EtiquetaDesc)
                .HasMaxLength(250)
                .HasColumnName("etiqueta_desc");
            entity.Property(e => e.EtiquetaId).HasColumnName("etiqueta_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .HasColumnName("observaciones");

            entity.HasOne(d => d.Cargo).WithMany(p => p.AdmCargoEtiqueta)
                .HasForeignKey(d => d.CargoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_adm_cargo_etiqueta_adm_cargo_id");

            entity.HasOne(d => d.Etiqueta).WithMany(p => p.AdmCargoEtiqueta)
                .HasForeignKey(d => d.EtiquetaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_adm_cargo_etiqueta_gen_etiqueta_id");
        });

        modelBuilder.Entity<AdmCargoProdServicio>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_adm_cargo_servicio");

            entity.ToTable("adm_cargo_prod_servicio", tb => tb.HasComment("Se almacena todos los servicios que presta un cargo dentro de la institución"));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AdmCargoId).HasColumnName("adm_cargo_id");
            entity.Property(e => e.AlmProductoServicioId).HasColumnName("alm_producto_servicio_id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");

            entity.HasOne(d => d.AdmCargo).WithMany(p => p.AdmCargoProdServicios)
                .HasForeignKey(d => d.AdmCargoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_adm_cargo_servicio_adm_cargo_id");

            entity.HasOne(d => d.AlmProductoServicio).WithMany(p => p.AdmCargoProdServicios)
                .HasForeignKey(d => d.AlmProductoServicioId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_adm_cargo_servicio_alm_producto_servicio_id");
        });

        modelBuilder.Entity<AdmPersonaCargo>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_adm_persona_cargo_id");

            entity.ToTable("adm_persona_cargo");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.CargoId).HasColumnName("cargo_id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.FechaFin)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_fin");
            entity.Property(e => e.FechaIni)
                .HasComment("Fecha de inicio de la persona en el cargo que se le ha asignado")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_ini");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.PersonaNaturalId).HasColumnName("persona_natural_id");

            entity.HasOne(d => d.Cargo).WithMany(p => p.AdmPersonaCargos)
                .HasForeignKey(d => d.CargoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_adm_persona_cargo_adm_cargo_id");

            entity.HasOne(d => d.PersonaNatural).WithMany(p => p.AdmPersonaCargos)
                .HasForeignKey(d => d.PersonaNaturalId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_adm_persona_cargo_per_persona_natural_id");
        });

        modelBuilder.Entity<AdmSucursal>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_adm_sucursal_id");

            entity.ToTable("adm_sucursal");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EmpresaId).HasColumnName("empresa_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(50)
                .HasColumnName("nombre");

            entity.HasOne(d => d.Empresa).WithMany(p => p.AdmSucursals)
                .HasForeignKey(d => d.EmpresaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_adm_sucursal_empresa_id");
        });

        modelBuilder.Entity<AfilAfiliado>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_afil_matricula_id");

            entity.ToTable("afil_afiliado");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.BdpaEstadoDesc)
                .HasMaxLength(250)
                .HasColumnName("bdpa_estado_desc");
            entity.Property(e => e.BdpaEstadoFechaReg)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("bdpa_estado_fecha_reg");
            entity.Property(e => e.BdpaEstadoId).HasColumnName("bdpa_estado_id");
            entity.Property(e => e.CodigoMatricula)
                .HasMaxLength(20)
                .HasColumnName("codigo_matricula");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EstadoId)
                .HasComment("Indica si esta pre-afiliado, afiliado,")
                .HasColumnName("estado_id");
            entity.Property(e => e.EstadoObservacion)
                .HasMaxLength(250)
                .HasColumnName("estado_observacion");
            entity.Property(e => e.Etiquetas)
                .HasComment("Aqui se registran todas las etiquetas que se le pueden dar a un afiliado.\nCargo: Administrador, portero, docente, etc\nSección de trabajo: Docente, Administrativo, Estudiante SUE")
                .HasColumnName("etiquetas");
            entity.Property(e => e.FechaAfiliacion)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_afiliacion");
            entity.Property(e => e.FechaFinAtencion)
                .HasComment("Es la fecha de Finalizacion de atención del asegurado, debe contener Fecha, esta fecha es actualizada según la planilla de aporte que presente el empleador.")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_fin_atencion");
            entity.Property(e => e.FechaFinAtencionCesantia)
                .HasComment("es la fecha_fin_atencion más el periodo de cobertura que dispone la ley")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_fin_atencion_cesantia");
            entity.Property(e => e.FechaFinVigencia)
                .HasComment("Fecha en la que se termina la vigencia del carnet de asegurado.")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_fin_vigencia");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Observaciones).HasColumnName("observaciones");
            entity.Property(e => e.ParentestoId).HasColumnName("parentesto_id");
            entity.Property(e => e.PersonaId).HasColumnName("persona_id");
            entity.Property(e => e.ResidenciaId)
                .HasComment("Lugar en donde vive el asegurado")
                .HasColumnName("residencia_id");
            entity.Property(e => e.SeguroTipoId).HasColumnName("seguro_tipo_id");
            entity.Property(e => e.TitularId)
                .HasComment("cuando unicamente el afiliado es beneficiario tiene un titular en esta columna")
                .HasColumnName("titular_id");

            entity.HasOne(d => d.BdpaEstado).WithMany(p => p.AfilAfiliadoBdpaEstados)
                .HasForeignKey(d => d.BdpaEstadoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_afiliado_bdpa_estado_id");

            entity.HasOne(d => d.Estado).WithMany(p => p.AfilAfiliadoEstados)
                .HasForeignKey(d => d.EstadoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_afiliado_estado_id");

            entity.HasOne(d => d.Parentesto).WithMany(p => p.AfilAfiliadoParentestos)
                .HasForeignKey(d => d.ParentestoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_afiliado_tipo_parentesco_id");

            entity.HasOne(d => d.Persona).WithMany(p => p.AfilAfiliados)
                .HasForeignKey(d => d.PersonaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_matricula_per_persona_natural_id");

            entity.HasOne(d => d.Residencia).WithMany(p => p.AfilAfiliados)
                .HasForeignKey(d => d.ResidenciaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_matricula_lugar_lugar_id");

            entity.HasOne(d => d.SeguroTipo).WithMany(p => p.AfilAfiliados)
                .HasForeignKey(d => d.SeguroTipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_afiliado_afil_seguro_tipo_id");

            entity.HasOne(d => d.Titular).WithMany(p => p.InverseTitular)
                .HasForeignKey(d => d.TitularId)
                .HasConstraintName("fk_afil_matricula_titular_id");
        });

        modelBuilder.Entity<AfilAfiliadoArchivo>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_afil_afiliado_archivo");

            entity.ToTable("afil_afiliado_archivo", tb => tb.HasComment("Guarla la relación entre el registro del afiliado y sus archivos que se usan para habilitar su atención en el seguro"));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AfiliadoId).HasColumnName("afiliado_id");
            entity.Property(e => e.ArchivoId).HasColumnName("archivo_id");

            entity.HasOne(d => d.Afiliado).WithMany(p => p.AfilAfiliadoArchivos)
                .HasForeignKey(d => d.AfiliadoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_afiliado_archivos_afil_afiliado_id");

            entity.HasOne(d => d.Archivo).WithMany(p => p.AfilAfiliadoArchivos)
                .HasForeignKey(d => d.ArchivoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_evolucion_clinica_archivos_archivo_cache_id_0");
        });

        modelBuilder.Entity<AfilAfiliadoAutorizacion>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_afil_matricula_autorizacion_id");

            entity.ToTable("afil_afiliado_autorizacion");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AfilMatriculaId).HasColumnName("afil_matricula_id");
            entity.Property(e => e.Codigo)
                .HasMaxLength(10)
                .HasColumnName("codigo");
            entity.Property(e => e.EnteGestorDestId).HasColumnName("ente_gestor_dest_id");
            entity.Property(e => e.FechaFin)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_fin");
            entity.Property(e => e.FechaInicio)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_inicio");
            entity.Property(e => e.RegistradorDesc)
                .HasMaxLength(50)
                .HasColumnName("registrador_desc");
            entity.Property(e => e.RegistradorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("registrador_fecha");
            entity.Property(e => e.RegistradorId).HasColumnName("registrador_id");

            entity.HasOne(d => d.AfilMatricula).WithMany(p => p.AfilAfiliadoAutorizacions)
                .HasForeignKey(d => d.AfilMatriculaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_matricula_autorizacion_afil_matricula_id");

            entity.HasOne(d => d.EnteGestorDest).WithMany(p => p.AfilAfiliadoAutorizacions)
                .HasForeignKey(d => d.EnteGestorDestId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_matricula_autorizacion_per_persona_juridica_id");
        });

        modelBuilder.Entity<AfilPlanillaAporte>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_cont_planilla_aporte_id");

            entity.ToTable("afil_planilla_aporte");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Anio).HasColumnName("anio");
            entity.Property(e => e.Borrado)
                .HasDefaultValue(false)
                .HasColumnName("borrado");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.Mes).HasColumnName("mes");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Procesado)
                .HasComment("Indica si la planilla ha sido procesada para aumentar o dejar sin cambios el estado de la cobertura del afiliado o asegurado")
                .HasColumnName("procesado");
            entity.Property(e => e.PtjeAporteSeguridadSocial)
                .HasPrecision(12, 2)
                .HasComment("Es el porcentaje que se aporta a la seguridad social")
                .HasColumnName("ptje_aporte_seguridad_social");
            entity.Property(e => e.SalarioMinimoNal)
                .HasPrecision(12, 2)
                .HasColumnName("salario_minimo_nal");
            entity.Property(e => e.TipoSeguroId).HasColumnName("tipo_seguro_id");

            entity.HasOne(d => d.TipoSeguro).WithMany(p => p.AfilPlanillaAportes)
                .HasForeignKey(d => d.TipoSeguroId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_planilla_aporte_afil_seguro_tipo_id");
        });

        modelBuilder.Entity<AfilPlanillaAporteDet>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_cont_planilla_aporte_det_id");

            entity.ToTable("afil_planilla_aporte_det");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.ApMaterno)
                .HasMaxLength(50)
                .HasColumnName("ap_materno");
            entity.Property(e => e.ApPaterno)
                .HasMaxLength(50)
                .HasColumnName("ap_paterno");
            entity.Property(e => e.Aporte)
                .HasPrecision(16, 6)
                .HasColumnName("aporte");
            entity.Property(e => e.Datos)
                .HasComment("Otros datos que se adicionan a la planilla\n{\n\"carrera_desc\":\"INGENIERIA INSDUSTRIAL\"\n}")
                .HasColumnType("json")
                .HasColumnName("datos");
            entity.Property(e => e.EmpleadoId).HasColumnName("empleado_id");
            entity.Property(e => e.EstadoId).HasColumnName("estado_id");
            entity.Property(e => e.FechaNacimiento).HasColumnName("fecha_nacimiento");
            entity.Property(e => e.JornadaLaboralId)
                .HasComment("Si es tiempo completo, tiempo horario, tiempo parcial, tele-trabajo, etc.")
                .HasColumnName("jornada_laboral_id");
            entity.Property(e => e.Nombres)
                .HasMaxLength(250)
                .HasColumnName("nombres");
            entity.Property(e => e.NroDocComplemento)
                .HasMaxLength(5)
                .HasColumnName("nro_doc_complemento");
            entity.Property(e => e.NroDocumento).HasColumnName("nro_documento");
            entity.Property(e => e.Observaciones)
                .HasColumnType("json")
                .HasColumnName("observaciones");
            entity.Property(e => e.PlanillaAporteId).HasColumnName("planilla_aporte_id");
            entity.Property(e => e.Procesado).HasColumnName("procesado");
            entity.Property(e => e.ResidenciaId).HasColumnName("residencia_id");
            entity.Property(e => e.Salario)
                .HasPrecision(16, 6)
                .HasColumnName("salario");
            entity.Property(e => e.SexoId).HasColumnName("sexo_id");

            entity.HasOne(d => d.Empleado).WithMany(p => p.AfilPlanillaAporteDets)
                .HasForeignKey(d => d.EmpleadoId)
                .HasConstraintName("fk_afil_planilla_aporte_det_empleado_id");

            entity.HasOne(d => d.Estado).WithMany(p => p.AfilPlanillaAporteDetEstados)
                .HasForeignKey(d => d.EstadoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_planilla_aporte_det_estado_id");

            entity.HasOne(d => d.JornadaLaboral).WithMany(p => p.AfilPlanillaAporteDetJornadaLaborals)
                .HasForeignKey(d => d.JornadaLaboralId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_planilla_aporte_det_jornada_laboral_id");

            entity.HasOne(d => d.PlanillaAporte).WithMany(p => p.AfilPlanillaAporteDets)
                .HasForeignKey(d => d.PlanillaAporteId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_cont_planilla_aporte_det_cont_planilla_aporte_id");

            entity.HasOne(d => d.Residencia).WithMany(p => p.AfilPlanillaAporteDets)
                .HasForeignKey(d => d.ResidenciaId)
                .HasConstraintName("fk_afil_planilla_aporte_det_residencia_id");

            entity.HasOne(d => d.Sexo).WithMany(p => p.AfilPlanillaAporteDetSexos)
                .HasForeignKey(d => d.SexoId)
                .HasConstraintName("fk_afil_planilla_aporte_det_sexo_id");
        });

        modelBuilder.Entity<AfilSeguroTipo>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_afil_seguro_tipo_id");

            entity.ToTable("afil_seguro_tipo", tb => tb.HasComment("En esta tabla se guardan los diferentes tipo de seguros que se tienen acordados entre el asegurador y la aseguradora o ente gestor. Este tipo de seguro determina los alcances en las prestaciones de los diferentes seguros tanto como en assistencia médica, asistencia en servicios complementarios, en medicamentos y otros"));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AseguradorId)
                .HasComment("Los aseguradores pueden ser desde personas particulares, empleadores, instituciones publicas, aseguradores de largo plazo, en Bolivia la gestora")
                .HasColumnName("asegurador_id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .HasColumnName("descripcion");
            entity.Property(e => e.EntegestorId).HasColumnName("entegestor_id");
            entity.Property(e => e.Etiquetas)
                .HasComment("relaciona todas la propiedades que tiene un tipo de seguro por parte del asegurador y de la institucion aseguradora")
                .HasColumnName("etiquetas");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(250)
                .HasColumnName("nombre");
            entity.Property(e => e.TiempoCesantia)
                .HasComment("Se registra el tiempo de cesantia, en dias, o cobertura luego del ultimo pago de parte del asegurador, del empleador a la institucion que le brinda seguridad social")
                .HasColumnName("tiempo_cesantia");
            entity.Property(e => e.TipoSeguroId)
                .HasComment("CATEGORIAS: particulares, asegurado-seguridad social, convenio-ss,  convenio-organizaciones(SUE)\n\nTipo de afiliado ASEGURADOS TITULARES Y BENEFICIARIOS, tomar en cuenta para los covenios que permiten cuentas x cobrar.\nExtra seguro, Asegurado Ctas X Cobrar(transferencias).")
                .HasColumnName("tipo_seguro_id");

            entity.HasOne(d => d.Asegurador).WithMany(p => p.AfilSeguroTipos)
                .HasForeignKey(d => d.AseguradorId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_seguro_tipo_per_asegurador_id");

            entity.HasOne(d => d.Entegestor).WithMany(p => p.AfilSeguroTipos)
                .HasForeignKey(d => d.EntegestorId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_seguro_tipo_per_ente_gestor_id");

            entity.HasOne(d => d.TipoSeguro).WithMany(p => p.AfilSeguroTipos)
                .HasForeignKey(d => d.TipoSeguroId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_seguro_tipo_tipo_seguro_id");
        });

        modelBuilder.Entity<AfilSeguroTipoEtiquetum>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_per_entidad_etiqueta_0");

            entity.ToTable("afil_seguro_tipo_etiqueta", tb => tb.HasComment("Tabla donde se asocian todas las etiquetas de tipo de sistemas"));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo).HasColumnName("activo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EtiquetaDesc)
                .HasMaxLength(250)
                .HasColumnName("etiqueta_desc");
            entity.Property(e => e.EtiquetaId).HasColumnName("etiqueta_id");
            entity.Property(e => e.EtiquetaTipoId)
                .HasComment("Indica a que grupo de etiqueta pertenece, el valor viene de ClasificadorDet")
                .HasColumnName("etiqueta_tipo_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .HasColumnName("observaciones");
            entity.Property(e => e.SeguroTipoId).HasColumnName("seguro_tipo_id");

            entity.HasOne(d => d.Etiqueta).WithMany(p => p.AfilSeguroTipoEtiqueta)
                .HasForeignKey(d => d.EtiquetaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_per_persona_juridica_etiqueta_gen_etiqueta_id_0");

            entity.HasOne(d => d.SeguroTipo).WithMany(p => p.AfilSeguroTipoEtiqueta)
                .HasForeignKey(d => d.SeguroTipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_afil_afiliado_etiqueta_afil_seguro_tipo_id");
        });

        modelBuilder.Entity<AgendaEvento>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_agenda_evento_id");

            entity.ToTable("agenda_evento", tb => tb.HasComment("Se guardan los eventos, estos eventos pueden ser programación de atanción en consultorio, atención por parte de un servicio, eso significa que no tienen un propietario en sí sino un grupo de personas propietarias, en este cato con las etiquetas se indica el origen. para el caso de servicios se etiquetaria como una agenda de evento de servicio."));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo)
                .HasMaxLength(250)
                .HasColumnName("activo");
            entity.Property(e => e.AlarmaId)
                .HasComment("Tipo de alarma que va a tner el evento: email, notificación de sistema, sms, etc.")
                .HasColumnName("alarma_id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.Descripcion)
                .HasColumnType("character varying")
                .HasColumnName("descripcion");
            entity.Property(e => e.Dom).HasColumnName("dom");
            entity.Property(e => e.Etiquetas)
                .HasComment("Tiene una relación con etiqueta que indica la visibilidad que tiene el evento de al agenda. Si es visible sólo para mi, para la institución, para todos. etc")
                .HasColumnName("etiquetas");
            entity.Property(e => e.FechaHoraFin)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_hora_fin");
            entity.Property(e => e.FechaHoraInicio)
                .HasComment("fecha en la que las agendas comienzan a estar activas. Las horas de estas fechas, son las que sirven de inicio para todos los dias seleccionado.")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_hora_inicio");
            entity.Property(e => e.FinalizaFecha)
                .HasComment("Fecha en la que se deja de usar esta agenda")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("finaliza_fecha");
            entity.Property(e => e.FinalizaOcurrencias)
                .HasComment("Número de ocurrencias del evento")
                .HasColumnName("finaliza_ocurrencias");
            entity.Property(e => e.Jue).HasColumnName("jue");
            entity.Property(e => e.Lun).HasColumnName("lun");
            entity.Property(e => e.Mar).HasColumnName("mar");
            entity.Property(e => e.Mier).HasColumnName("mier");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(50)
                .HasColumnName("nombre");
            entity.Property(e => e.OrigenId).HasColumnName("origen_id");
            entity.Property(e => e.RepetirCada)
                .HasComment("Numero del intervalo en segundos, mnutos, horas, dias, semanas o años que se va a repetir el evento")
                .HasColumnName("repetir_cada");
            entity.Property(e => e.RepetirId)
                .HasComment("Se repite cada dias, semanas, meses o años.\ncuando se indica que se repite cada semana se indica los dias de la semana que se repite")
                .HasColumnName("repetir_id");
            entity.Property(e => e.Sab).HasColumnName("sab");
            entity.Property(e => e.TiempoEvento)
                .HasComment("El tiempo que tomara la actividad en minutos")
                .HasColumnName("tiempo_evento");
            entity.Property(e => e.TipoAgendaId)
                .HasComment("Si el calendario es personal, laboral, o de sistema")
                .HasColumnName("tipo_agenda_id");
            entity.Property(e => e.TipoOrigenId).HasColumnName("tipo_origen_id");
            entity.Property(e => e.TodoElDia).HasColumnName("todo_el_dia");
            entity.Property(e => e.Vie).HasColumnName("vie");

            entity.HasOne(d => d.Alarma).WithMany(p => p.AgendaEventoAlarmas)
                .HasForeignKey(d => d.AlarmaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_agenda_evento_alarma_id");

            entity.HasOne(d => d.Repetir).WithMany(p => p.AgendaEventoRepetirs)
                .HasForeignKey(d => d.RepetirId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_agenda_evento_repetir_id");

            entity.HasOne(d => d.TipoAgenda).WithMany(p => p.AgendaEventoTipoAgenda)
                .HasForeignKey(d => d.TipoAgendaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_agenda_evento_tipo_agenda_id");

            entity.HasOne(d => d.TipoOrigen).WithMany(p => p.AgendaEventoTipoOrigens)
                .HasForeignKey(d => d.TipoOrigenId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_agenda_evento_tipo_origen_id");
        });

        modelBuilder.Entity<AgendaEventoEtiquetum>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_agenda_evento_etiqueta");

            entity.ToTable("agenda_evento_etiqueta");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo)
                .HasDefaultValue(false)
                .HasColumnName("activo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EtiquetaDesc)
                .HasMaxLength(250)
                .HasColumnName("etiqueta_desc");
            entity.Property(e => e.EtiquetaId).HasColumnName("etiqueta_id");
            entity.Property(e => e.EtiquetaValor)
                .HasPrecision(16, 6)
                .HasComment("Valor de la etiqueta.")
                .HasColumnName("etiqueta_valor");
            entity.Property(e => e.EventoId).HasColumnName("evento_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .HasColumnName("observaciones");

            entity.HasOne(d => d.Etiqueta).WithMany(p => p.AgendaEventoEtiqueta)
                .HasForeignKey(d => d.EtiquetaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_agenda_evento_etiqueta_gen_etiqueta_id");

            entity.HasOne(d => d.Evento).WithMany(p => p.AgendaEventoEtiqueta)
                .HasForeignKey(d => d.EventoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_agenda_evento_etiqueta_agenda_evento_id");
        });

        modelBuilder.Entity<AgendaEventoEvtExcepcion>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_agenda_evento_evt_suspension");

            entity.ToTable("agenda_evento_evt_excepcion", tb => tb.HasComment("Se relacionan las agendas con las suspensiones que el usuario desee que tenga relación."));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo)
                .HasDefaultValue(true)
                .HasColumnName("activo");
            entity.Property(e => e.AgendaEventoExcepcionId).HasColumnName("agenda_evento_excepcion_id");
            entity.Property(e => e.AgendaEventoId).HasColumnName("agenda_evento_id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .HasComment("Alguna obervación de la modificación, por lo general el borrado.")
                .HasColumnName("observaciones");

            entity.HasOne(d => d.AgendaEventoExcepcion).WithMany(p => p.AgendaEventoEvtExcepcions)
                .HasForeignKey(d => d.AgendaEventoExcepcionId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_agenda_evento_evt_suspension_id");

            entity.HasOne(d => d.AgendaEvento).WithMany(p => p.AgendaEventoEvtExcepcions)
                .HasForeignKey(d => d.AgendaEventoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_agenda_evento_evt_suspension_agenda_evento_id");
        });

        modelBuilder.Entity<AgendaEventoExcepcion>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_agenda_evento_suspension_id");

            entity.ToTable("agenda_evento_excepcion", tb => tb.HasComment("Aqui se registran todos las suspensiones, las fichas que esten en medio de la fecha_hora_inicio y la fecha_hora_fin no deben estar disponibles para entrega"));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo)
                .HasDefaultValue(true)
                .HasColumnName("activo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EsIndefinido)
                .HasDefaultValue(false)
                .HasComment("indica que esta suspensión se ejecuta en la misma fecha todos los años.")
                .HasColumnName("es_indefinido");
            entity.Property(e => e.FechaHoraFin)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_hora_fin");
            entity.Property(e => e.FechaHoraInicio)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_hora_inicio");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Motivo)
                .HasMaxLength(250)
                .HasColumnName("motivo");
        });

        modelBuilder.Entity<AgendaReserva>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_agenda_reserva_id");

            entity.ToTable("agenda_reserva", tb => tb.HasComment("aqui se registra la ficha, la reserva de atención en una agenda de un médico, de afilaiciones, etc"));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AgendaEventoId).HasColumnName("agenda_evento_id");
            entity.Property(e => e.Borrado).HasColumnName("borrado");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.DatosReserva)
                .HasComment("Aqui se registran datos de la reserva, como codigo titular de reserva, para el caso que sea el tutular del grupo familiar deberá registrarse el mismo ID del titular.\ntitular_id")
                .HasColumnType("json")
                .HasColumnName("datos_reserva");
            entity.Property(e => e.FechaReserva).HasColumnName("fecha_reserva");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha).HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.NroTurno)
                .HasComment("El turno nro cero es turno de emergencia, que sale fuera de la espera.")
                .HasColumnName("nro_turno");
            entity.Property(e => e.Observacion)
                .HasMaxLength(250)
                .HasColumnName("observacion");
            entity.Property(e => e.OrigenId)
                .HasComment("El ID de identificador del origen, si fuera necesario, en el caso de las reservas de fichaje estas no tiene un origen de")
                .HasColumnName("origen_id");
            entity.Property(e => e.OrigenTipoId)
                .HasComment("De donde viene el registro de ficha, si es de fichaje, si viene de consulta medica, si viene de afiliación")
                .HasColumnName("origen_tipo_id");
            entity.Property(e => e.ReservadorDesc)
                .HasMaxLength(50)
                .HasColumnName("reservador_desc");
            entity.Property(e => e.ReservadorId).HasColumnName("reservador_id");

            entity.HasOne(d => d.AgendaEvento).WithMany(p => p.AgendaReservas)
                .HasForeignKey(d => d.AgendaEventoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_agenda_reserva_agenda_evento_id");

            entity.HasOne(d => d.Creador).WithMany(p => p.AgendaReservas)
                .HasForeignKey(d => d.CreadorId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_agenda_reserva_sis_usuario_id");

            entity.HasOne(d => d.Reservador).WithMany(p => p.AgendaReservas)
                .HasForeignKey(d => d.ReservadorId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_agenda_reserva_per_persona_natural_id");
        });

        modelBuilder.Entity<AlmAlmacen>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_alm_almacen_id");

            entity.ToTable("alm_almacen");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(500)
                .HasColumnName("descripcion");
            entity.Property(e => e.EmpresaPropietariaId).HasColumnName("empresa_propietaria_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(250)
                .HasColumnName("nombre");
            entity.Property(e => e.SucursalId).HasColumnName("sucursal_id");

            entity.HasOne(d => d.EmpresaPropietaria).WithMany(p => p.AlmAlmacens)
                .HasForeignKey(d => d.EmpresaPropietariaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_almacen_empresa_propietaria_id");

            entity.HasOne(d => d.Sucursal).WithMany(p => p.AlmAlmacens)
                .HasForeignKey(d => d.SucursalId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_almacen_adm_sucursal_id");
        });

        modelBuilder.Entity<AlmAlmacenEtiquetum>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_adm_cargo_etiqueta_0");

            entity.ToTable("alm_almacen_etiqueta");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo)
                .HasDefaultValue(true)
                .HasColumnName("activo");
            entity.Property(e => e.AlmacenId).HasColumnName("almacen_id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EtiquetaDesc)
                .HasMaxLength(250)
                .HasColumnName("etiqueta_desc");
            entity.Property(e => e.EtiquetaId).HasColumnName("etiqueta_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .HasColumnName("observaciones");

            entity.HasOne(d => d.Almacen).WithMany(p => p.AlmAlmacenEtiqueta)
                .HasForeignKey(d => d.AlmacenId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_almacen_cargo_alm_almacen_id");

            entity.HasOne(d => d.Etiqueta).WithMany(p => p.AlmAlmacenEtiqueta)
                .HasForeignKey(d => d.EtiquetaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_almacen_etiqueta_gen_etiqueta_id");
        });

        modelBuilder.Entity<AlmEntradaSalidaDet>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_doc_entrada_salida_det_id");

            entity.ToTable("alm_entrada_salida_det");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AlmEntradaSalidaId).HasColumnName("alm_entrada_salida_id");
            entity.Property(e => e.Borrado).HasColumnName("borrado");
            entity.Property(e => e.Cantidad)
                .HasPrecision(16, 6)
                .HasColumnName("cantidad");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.FechaVenc)
                .HasDefaultValueSql("CURRENT_DATE")
                .HasColumnName("fecha_venc");
            entity.Property(e => e.Lote)
                .HasMaxLength(50)
                .HasColumnName("lote");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha).HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .HasColumnName("observaciones");
            entity.Property(e => e.OrigenEntSalId).HasColumnName("origen_ent_sal_id");
            entity.Property(e => e.PrecioEntSalida)
                .HasPrecision(16, 6)
                .HasColumnName("precio_ent_salida");
            entity.Property(e => e.PrecioVenta)
                .HasPrecision(16, 6)
                .HasColumnName("precio_venta");
            entity.Property(e => e.ProductoServicioCodigo)
                .HasMaxLength(50)
                .HasColumnName("producto_servicio_codigo");
            entity.Property(e => e.ProductoServicioDesc)
                .HasMaxLength(250)
                .HasColumnName("producto_servicio_desc");
            entity.Property(e => e.ProductoServicioId).HasColumnName("producto_servicio_id");
            entity.Property(e => e.TipoDetalleId)
                .HasComment("Indica si es un detalle de producto, si es una anotación o separador")
                .HasColumnName("tipo_detalle_id");

            entity.HasOne(d => d.AlmEntradaSalida).WithMany(p => p.AlmEntradaSalidaDets)
                .HasForeignKey(d => d.AlmEntradaSalidaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_entrada_salida_det_doc_entrada_salida_id");

            entity.HasOne(d => d.OrigenEntSal).WithMany(p => p.InverseOrigenEntSal)
                .HasForeignKey(d => d.OrigenEntSalId)
                .HasConstraintName("fk_doc_entrada_salida_det_orig_ent_sal_id");

            entity.HasOne(d => d.ProductoServicio).WithMany(p => p.AlmEntradaSalidaDets)
                .HasForeignKey(d => d.ProductoServicioId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_entrada_salida_det_alm_producto_servicio_id");

            entity.HasOne(d => d.TipoDetalle).WithMany(p => p.AlmEntradaSalidaDets)
                .HasForeignKey(d => d.TipoDetalleId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_entrada_salida_det_tipo_detalle_ent_sal_id");
        });

        modelBuilder.Entity<AlmEntradaSalidum>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_doc_entrada_salida_id");

            entity.ToTable("alm_entrada_salida", tb => tb.HasComment("Aqui se registran las orden de entrega y los documentos de entregas."));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AfiliadoId).HasColumnName("afiliado_id");
            entity.Property(e => e.AlmacenId).HasColumnName("almacen_id");
            entity.Property(e => e.Codigo)
                .HasMaxLength(20)
                .HasColumnName("codigo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.CvOrdenCompraVentaId).HasColumnName("cv_orden_compra_venta_id");
            entity.Property(e => e.EmpresaPropietariaId).HasColumnName("empresa_propietaria_id");
            entity.Property(e => e.EsEntrada).HasColumnName("es_entrada");
            entity.Property(e => e.EstadoId).HasColumnName("estado_id");
            entity.Property(e => e.FechaDoc)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_doc");
            entity.Property(e => e.FechaVenc).HasColumnName("fecha_venc");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .HasColumnName("observaciones");
            entity.Property(e => e.OrigenId)
                .HasComment("Para las ordenes de laboratorio, orden de imagen, orden de odontología.")
                .HasColumnName("origen_id");
            entity.Property(e => e.OrigenTipoId).HasColumnName("origen_tipo_id");
            entity.Property(e => e.ProveedorDesc)
                .HasMaxLength(250)
                .HasColumnName("proveedor_desc");
            entity.Property(e => e.ProveedorId).HasColumnName("proveedor_id");
            entity.Property(e => e.ReceptorDesc)
                .HasMaxLength(250)
                .HasColumnName("receptor_desc");
            entity.Property(e => e.ReceptorId).HasColumnName("receptor_id");
            entity.Property(e => e.TipoId).HasColumnName("tipo_id");

            entity.HasOne(d => d.Afiliado).WithMany(p => p.AlmEntradaSalida)
                .HasForeignKey(d => d.AfiliadoId)
                .HasConstraintName("fk_alm_entrada_salida_afil_afiliado_id");

            entity.HasOne(d => d.Almacen).WithMany(p => p.AlmEntradaSalida)
                .HasForeignKey(d => d.AlmacenId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_entrada_salida_alm_almacen_id");

            entity.HasOne(d => d.CvOrdenCompraVenta).WithMany(p => p.AlmEntradaSalida)
                .HasForeignKey(d => d.CvOrdenCompraVentaId)
                .HasConstraintName("fk_alm_entrada_salida_cv_orden_compra_venta_id");

            entity.HasOne(d => d.EmpresaPropietaria).WithMany(p => p.AlmEntradaSalida)
                .HasForeignKey(d => d.EmpresaPropietariaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_entrada_salida_empresa_propietaria_id");

            entity.HasOne(d => d.OrigenTipo).WithMany(p => p.AlmEntradaSalidumOrigenTipos)
                .HasForeignKey(d => d.OrigenTipoId)
                .HasConstraintName("fk_alm_entrada_salida_tipo_origen_id");

            entity.HasOne(d => d.Proveedor).WithMany(p => p.AlmEntradaSalidumProveedors)
                .HasForeignKey(d => d.ProveedorId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_entrada_salida_proveedor_id");

            entity.HasOne(d => d.Receptor).WithMany(p => p.AlmEntradaSalidumReceptors)
                .HasForeignKey(d => d.ReceptorId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_entrada_salida_receptor_id");

            entity.HasOne(d => d.Tipo).WithMany(p => p.AlmEntradaSalidumTipos)
                .HasForeignKey(d => d.TipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_entrada_salida_tipo_entrada_salida_id");
        });

        modelBuilder.Entity<AlmHojaProdServicio>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_alm_hoja_prod_servicio_id");

            entity.ToTable("alm_hoja_prod_servicio", tb => tb.HasComment("Contiene las propuestas de servicio de todos los que venden servicios al seguro, además de contener la hoja de costos del seguro mismos.\nLa hoja de costos deberia ser actualizada cada cierto tiempo, para lo que deberia tener una funcionalidad de copia de la hoja de costo para ser editada y generar históricos de cambios"));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .HasColumnName("descripcion");
            entity.Property(e => e.EmpresaPropietariaId).HasColumnName("empresa_propietaria_id");
            entity.Property(e => e.FechaFin)
                .HasComment("fecha final de aplicación de la hoja de costos.")
                .HasColumnName("fecha_fin");
            entity.Property(e => e.FechaIni)
                .HasComment("fcha de inicio cuando se aplica la hoja de costos")
                .HasColumnName("fecha_ini");
            entity.Property(e => e.Indefinido)
                .HasDefaultValue(false)
                .HasComment("cuando la hoja de costos no tiene fin de aplciación, por lo general su uso sería para la propia entidad aseguradora.")
                .HasColumnName("indefinido");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.ModificarDesc)
                .HasMaxLength(50)
                .HasColumnName("modificar_desc");
            entity.Property(e => e.Nombre)
                .HasMaxLength(250)
                .HasColumnName("nombre");
            entity.Property(e => e.ProveedorId).HasColumnName("proveedor_id");
            entity.Property(e => e.TipoId)
                .HasComment("puede indicar que es sólo para estudiantes, sólo para un grupo de asegurados especifico, o de uso general, etc.")
                .HasColumnName("tipo_id");

            entity.HasOne(d => d.EmpresaPropietaria).WithMany(p => p.AlmHojaProdServicios)
                .HasForeignKey(d => d.EmpresaPropietariaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_cvent_hoja_prod_servicio_empresa_propietaria_id");

            entity.HasOne(d => d.Proveedor).WithMany(p => p.AlmHojaProdServicios)
                .HasForeignKey(d => d.ProveedorId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_hoja_prod_servicio_per_persona_id");

            entity.HasOne(d => d.Tipo).WithMany(p => p.AlmHojaProdServicios)
                .HasForeignKey(d => d.TipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_hoja_prod_servicio_tipo_hoja_serv_id");
        });

        modelBuilder.Entity<AlmProductoServicio>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_prod_producto_id");

            entity.ToTable("alm_producto_servicio", tb => tb.HasComment("Almacena todos los datos de productos o servicios ofrecidos.\nPara el caso de productos de tipo de servicios intangiles se deberá trabajar en conjunto con una agenda y cargo para registrar los servicios de acuerdo a una programación... pues muchos de ellos se prestan en un horario restrigido a una cantidad definida."));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AssiId).HasColumnName("assi_id");
            entity.Property(e => e.Codigo)
                .HasMaxLength(50)
                .HasColumnName("codigo");
            entity.Property(e => e.ContadorUso)
                .HasComment("Realiza un conteo de las veces que selecciona este producto/servicio")
                .HasColumnName("contador_uso");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha).HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EsServicio)
                .HasComment("consulta, ecografias, rx, laboratorios?")
                .HasColumnName("es_servicio");
            entity.Property(e => e.HojaProdServicioId).HasColumnName("hoja_prod_servicio_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(250)
                .HasColumnName("nombre");
            entity.Property(e => e.PadreId).HasColumnName("padre_id");
            entity.Property(e => e.PadrePath)
                .HasComment("este campo maneja el camino de los padres del registro.\n[padre10/padre3/padre4]\nde esta manera buscar un ancestro para un dato es mucho más sencillo")
                .HasColumnName("padre_path");
            entity.Property(e => e.PesoOrden)
                .HasComment("Número que indica como se va a mostrar en al lista, el orden para ser mostrado en la UI")
                .HasColumnName("peso_orden");
            entity.Property(e => e.PrecioBase)
                .HasPrecision(16, 6)
                .HasColumnName("precio_base");
            entity.Property(e => e.SearchVector).HasColumnName("search_vector");
            entity.Property(e => e.Texto1)
                .HasMaxLength(250)
                .HasComment("Para el caso de labotorio se describe la preparación para el estudio.\nPara farmacia describe la acción del medicamento")
                .HasColumnName("texto_1");
            entity.Property(e => e.UnidadMedidaId).HasColumnName("unidad_medida_id");

            entity.HasOne(d => d.HojaProdServicio).WithMany(p => p.AlmProductoServicios)
                .HasForeignKey(d => d.HojaProdServicioId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_producto_servicio_alm_hoja_prod_servicio_id");

            entity.HasOne(d => d.Padre).WithMany(p => p.InversePadre)
                .HasForeignKey(d => d.PadreId)
                .HasConstraintName("fk_prod_producto_servicio_padre_id");

            entity.HasOne(d => d.UnidadMedida).WithMany(p => p.AlmProductoServicios)
                .HasForeignKey(d => d.UnidadMedidaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_producto_servicio_gen_unidad_medida_id");
        });

        modelBuilder.Entity<AlmProductoServicioEtiquetum>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_alm_producto_servicio_etiqueta");

            entity.ToTable("alm_producto_servicio_etiqueta");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo)
                .HasDefaultValue(false)
                .HasColumnName("activo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EtiquetaDesc)
                .HasMaxLength(250)
                .HasColumnName("etiqueta_desc");
            entity.Property(e => e.EtiquetaId).HasColumnName("etiqueta_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .HasColumnName("observaciones");
            entity.Property(e => e.ProductoServicioId).HasColumnName("producto_servicio_id");

            entity.HasOne(d => d.Etiqueta).WithMany(p => p.AlmProductoServicioEtiqueta)
                .HasForeignKey(d => d.EtiquetaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_producto_servicio_etiqueta_gen_etiqueta_id");

            entity.HasOne(d => d.ProductoServicio).WithMany(p => p.AlmProductoServicioEtiqueta)
                .HasForeignKey(d => d.ProductoServicioId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_producto_servicio_etiqueta_alm_producto_servicio_id");
        });

        modelBuilder.Entity<ArchivoCache>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_archivo_cache_id");

            entity.ToTable("archivo_cache");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo).HasColumnName("activo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(250)
                .HasComment("Es el nombre con el que se muestra el archivo en la vista del usuario")
                .HasColumnName("nombre");
            entity.Property(e => e.OrigenId).HasColumnName("origen_id");
            entity.Property(e => e.OrigenTipoId).HasColumnName("origen_tipo_id");
            entity.Property(e => e.Path)
                .HasMaxLength(500)
                .HasComment("dirección donde buscar los archivos, incluye el nombre del archivo, el path se completa con el que se guarda en origen_tipo_id, donde en la columna descripción se indica la dirección en donde se guarda el archivo.")
                .HasColumnName("path");
            entity.Property(e => e.TipoId)
                .HasComment("Indica si los archivos son carnet de identidad, comprobante de nit, etc. Depende de donde es el origen del archivo")
                .HasColumnName("tipo_id");

            entity.HasOne(d => d.OrigenTipo).WithMany(p => p.ArchivoCacheOrigenTipos)
                .HasForeignKey(d => d.OrigenTipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_archivo_cache_origen_tipo_archivo_id");

            entity.HasOne(d => d.Tipo).WithMany(p => p.ArchivoCacheTipos)
                .HasForeignKey(d => d.TipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_archivo_cache_tipo_archivo_id");
        });

        modelBuilder.Entity<CcajaIngresoEgreso>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_doc_venta_id");

            entity.ToTable("ccaja_ingreso_egreso", tb => tb.HasComment("Todos los servicios médicos se registran como venta de servicio, tambien todos los servicios que se compran a proveedor externos se registran, pero al final se decide si cobrar o no el servicio."));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.CodigoCv)
                .HasMaxLength(20)
                .HasColumnName("codigo_cv");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.CvOrdenCompraVentaId)
                .HasComment("Se relaciona con algún servicio que se haya prestado en salud. \nTodos los servicios médicos se registran como venta de servicio, pero al final se decide si cobrar o no el servicio.")
                .HasColumnName("cv_orden_compra_venta_id");
            entity.Property(e => e.EsIngreso)
                .HasComment("es ingreso-> true\nes egreso -> false")
                .HasColumnName("es_ingreso");
            entity.Property(e => e.FacturaId).HasColumnName("factura_id");
            entity.Property(e => e.FechaDoc)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_doc");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.PersonaRecibeEntregaId).HasColumnName("persona_recibe_entrega_id");
            entity.Property(e => e.ProveedorId).HasColumnName("proveedor_id");
            entity.Property(e => e.TipoId)
                .HasComment("primero en el clasificador se registra de que araea es:\nMedicina\n     Farmacia\n     Laboratorio\n     Odontologia\nAdministiva\n    Material de escritorio\n    Material de limpieza.")
                .HasColumnName("tipo_id");

            entity.HasOne(d => d.CvOrdenCompraVenta).WithMany(p => p.CcajaIngresoEgresos)
                .HasForeignKey(d => d.CvOrdenCompraVentaId)
                .HasConstraintName("fk_ccaja_ingreso_egreso_cv_orden_compra_venta_id");

            entity.HasOne(d => d.Factura).WithMany(p => p.CcajaIngresoEgresos)
                .HasForeignKey(d => d.FacturaId)
                .HasConstraintName("fk_doc_compra_venta_con_factura_id");

            entity.HasOne(d => d.PersonaRecibeEntrega).WithMany(p => p.CcajaIngresoEgresoPersonaRecibeEntregas)
                .HasForeignKey(d => d.PersonaRecibeEntregaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_compra_venta_per_persona_id");

            entity.HasOne(d => d.Proveedor).WithMany(p => p.CcajaIngresoEgresoProveedors)
                .HasForeignKey(d => d.ProveedorId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_compra_venta_proveedor_id");

            entity.HasOne(d => d.Tipo).WithMany(p => p.CcajaIngresoEgresos)
                .HasForeignKey(d => d.TipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_ccaja_ingreso_egreso_tipo_ing_egre_id");
        });

        modelBuilder.Entity<CcajaIngresoEgresoDetImpuesto>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_ccaja_ingreso_egreso_det_impuestos");

            entity.ToTable("ccaja_ingreso_egreso_det_impuestos", tb => tb.HasComment("Registra los impuestos relacionados con cada uno de las lineas/detalles de lo que se ha registrado para las ventas."));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.CcajaIngresoEgresoDetId).HasColumnName("ccaja_ingreso_egreso_det_id");
            entity.Property(e => e.ContImpuestosId).HasColumnName("cont_impuestos_id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");

            entity.HasOne(d => d.CcajaIngresoEgresoDet).WithMany(p => p.CcajaIngresoEgresoDetImpuestos)
                .HasForeignKey(d => d.CcajaIngresoEgresoDetId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_ccaja_ingreso_egreso_det_impuestos_ccaja_ingreso_egreso_pago");

            entity.HasOne(d => d.ContImpuestos).WithMany(p => p.CcajaIngresoEgresoDetImpuestos)
                .HasForeignKey(d => d.ContImpuestosId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_ccaja_ingreso_egreso_det_impuestos_cont_impuestos_id");
        });

        modelBuilder.Entity<CcajaIngresoEgresoPagoDet>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_doc_venta_det_id");

            entity.ToTable("ccaja_ingreso_egreso_pago_det");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.CcajaIngresoEgresoId).HasColumnName("ccaja_ingreso_egreso_id");
            entity.Property(e => e.Monto).HasColumnName("monto");
            entity.Property(e => e.Observaciones).HasColumnName("observaciones");
            entity.Property(e => e.TipoCambioId).HasColumnName("tipo_cambio_id");
            entity.Property(e => e.TipoCambioMonto).HasColumnName("tipo_cambio_monto");
            entity.Property(e => e.TipoIngEgresoId).HasColumnName("tipo_ing_egreso_id");

            entity.HasOne(d => d.CcajaIngresoEgreso).WithMany(p => p.CcajaIngresoEgresoPagoDets)
                .HasForeignKey(d => d.CcajaIngresoEgresoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_venta_det_doc_venta_id");

            entity.HasOne(d => d.TipoIngEgreso).WithMany(p => p.CcajaIngresoEgresoPagoDets)
                .HasForeignKey(d => d.TipoIngEgresoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_ccaja_ingreso_egreso_det_tipo_ingreo_egreso_id");
        });

        modelBuilder.Entity<ContFactura>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_con_factura_id");

            entity.ToTable("cont_factura");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Autorizacion).HasColumnName("autorizacion");
            entity.Property(e => e.CodigoCompraVenta).HasColumnName("codigo_compra_venta");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EsCompra).HasColumnName("es_compra");
            entity.Property(e => e.FechaFactura)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_factura");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nit)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("nit");
            entity.Property(e => e.Numero).HasColumnName("numero");
            entity.Property(e => e.ProveedorId).HasColumnName("proveedor_id");

            entity.HasOne(d => d.Proveedor).WithMany(p => p.ContFacturas)
                .HasForeignKey(d => d.ProveedorId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_con_factura_proveedor_id");
        });

        modelBuilder.Entity<ContImpuesto>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_cont_impuestos");

            entity.ToTable("cont_impuestos");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo).HasColumnName("activo");
            entity.Property(e => e.AplicacionTipoId)
                .HasComment("si su aplicacioń es por división, por porcentaje, monto fijo, etc.")
                .HasColumnName("aplicacion_tipo_id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.Descripción)
                .HasMaxLength(250)
                .HasColumnName("descripción");
            entity.Property(e => e.EmpresaId).HasColumnName("empresa_id");
            entity.Property(e => e.EsBaseAfectada)
                .HasComment("Indica si la base para el calculo de los impuetos es afectada por impuestos previos")
                .HasColumnName("es_base_afectada");
            entity.Property(e => e.IncluidoPrecio)
                .HasComment("incida si el impuestos debe sumarte al total para mstarse al momento de imprimir la factura o si se suma y muestra por separado")
                .HasColumnName("incluido_precio");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Monto)
                .HasPrecision(10, 4)
                .HasColumnName("monto");
            entity.Property(e => e.MontoReal)
                .HasPrecision(10, 4)
                .HasComment("Es el monto real a facturar, sea en porcentaje o en monto fijo.")
                .HasColumnName("monto_real");
            entity.Property(e => e.Nombre)
                .HasMaxLength(50)
                .HasColumnName("nombre");
            entity.Property(e => e.Orden)
                .HasComment("Inidica el orden en que se van a aplicar los impuestos en el caso que haya varios a aplicarse")
                .HasColumnName("orden");
            entity.Property(e => e.SeIncluyeEnMontoBase)
                .HasComment("Una vez calculado el impuesto se incluye en el monto base para el posterior calculo de otros impuestos")
                .HasColumnName("se_incluye_en_monto_base");
            entity.Property(e => e.TransaccionUsoId)
                .HasComment("Se usa en la venta, en la compra, en otros lugares, etc.")
                .HasColumnName("transaccion_uso_id");

            entity.HasOne(d => d.AplicacionTipo).WithMany(p => p.ContImpuestoAplicacionTipos)
                .HasForeignKey(d => d.AplicacionTipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_cont_impuestos_monto_tipo_id");

            entity.HasOne(d => d.TransaccionUso).WithMany(p => p.ContImpuestoTransaccionUsos)
                .HasForeignKey(d => d.TransaccionUsoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_cont_impuestos_transacción_uso_id");
        });

        modelBuilder.Entity<ContPlanCuenta>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_cont_cuentas");

            entity.ToTable("cont_plan_cuentas", tb => tb.HasComment("Plan presupeustario y Plan Unico de cuenta, se determina por el tipo_id"));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.CodigoCuenta)
                .HasMaxLength(50)
                .HasColumnName("codigo_cuenta");
            entity.Property(e => e.CuentaPadreId).HasColumnName("cuenta_padre_id");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(500)
                .HasColumnName("descripcion");
            entity.Property(e => e.EsDebe)
                .HasComment("si es cuenta debe o haber, ingreso o salida")
                .HasColumnName("es_debe");
            entity.Property(e => e.NombreCuenta)
                .HasMaxLength(150)
                .HasColumnName("nombre_cuenta");
            entity.Property(e => e.TipoId)
                .HasComment("Si es plan de cuentas contable o clasificador presupuestario")
                .HasColumnName("tipo_id");

            entity.HasOne(d => d.CuentaPadre).WithMany(p => p.InverseCuentaPadre)
                .HasForeignKey(d => d.CuentaPadreId)
                .HasConstraintName("fk_cont_plan_cuentas_padre_id");

            entity.HasOne(d => d.Tipo).WithMany(p => p.ContPlanCuenta)
                .HasForeignKey(d => d.TipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_cont_plan_cuentas_tipo_plan_de_cuentas_id");
        });

        modelBuilder.Entity<CvOrdenCompraVentaDet>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_doc_entrada_salida_det_id_0");

            entity.ToTable("cv_orden_compra_venta_det");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo).HasColumnName("activo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha).HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.CvOrdenCompraVentaId).HasColumnName("cv_orden_compra_venta_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha).HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .HasColumnName("observaciones");
            entity.Property(e => e.PrecioCompraVenta)
                .HasPrecision(16, 6)
                .HasComment("Es el precio al cual se compra o vende un servicio, el precio de venta.")
                .HasColumnName("precio_compra_venta");
            entity.Property(e => e.PrecioVenta)
                .HasPrecision(16, 6)
                .HasComment("El precio de ventan cuando se trata de una compra es registrar el precio al que se estima vender el producto o servicio que se esta introducciendo a la BD")
                .HasColumnName("precio_venta");
            entity.Property(e => e.ProductoServicioCodigo)
                .HasMaxLength(50)
                .HasColumnName("producto_servicio_codigo");
            entity.Property(e => e.ProductoServicioDesc)
                .HasMaxLength(250)
                .HasColumnName("producto_servicio_desc");
            entity.Property(e => e.ProductoServicioId)
                .HasComment("Aqui se registran todos los productos y servicios que pueden agrupar a los registros realizados en la entradas a almacen.")
                .HasColumnName("producto_servicio_id");
            entity.Property(e => e.TipoDetalleId)
                .HasComment("Este campo indica que tipo de dato es este detalle de producto, una anotación, separador, etc.")
                .HasColumnName("tipo_detalle_id");

            entity.HasOne(d => d.CvOrdenCompraVenta).WithMany(p => p.CvOrdenCompraVentaDets)
                .HasForeignKey(d => d.CvOrdenCompraVentaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_cv_orden_compra_venta_det_cv_orden_compra_venta_id");

            entity.HasOne(d => d.ProductoServicio).WithMany(p => p.CvOrdenCompraVentaDets)
                .HasForeignKey(d => d.ProductoServicioId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_entrada_salida_det_alm_producto_servicio_id_0");

            entity.HasOne(d => d.TipoDetalle).WithMany(p => p.CvOrdenCompraVentaDets)
                .HasForeignKey(d => d.TipoDetalleId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_cv_orden_compra_venta_det_tipo_detalle_comp_vent_id");
        });

        modelBuilder.Entity<CvOrdenCompraVentaEtiquetum>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_agenda_evento_etiqueta_0");

            entity.ToTable("cv_orden_compra_venta_etiqueta");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo)
                .HasDefaultValue(false)
                .HasColumnName("activo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EtiquetaDesc)
                .HasMaxLength(250)
                .HasColumnName("etiqueta_desc");
            entity.Property(e => e.EtiquetaId).HasColumnName("etiqueta_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .HasColumnName("observaciones");
            entity.Property(e => e.OrdenCompraVentaId).HasColumnName("orden_compra_venta_id");

            entity.HasOne(d => d.Etiqueta).WithMany(p => p.CvOrdenCompraVentaEtiqueta)
                .HasForeignKey(d => d.EtiquetaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_agenda_evento_etiqueta_gen_etiqueta_id_0");

            entity.HasOne(d => d.OrdenCompraVenta).WithMany(p => p.CvOrdenCompraVentaEtiqueta)
                .HasForeignKey(d => d.OrdenCompraVentaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_cv_orden_compra_etiqueta_cv_orden_compra_venta_id");
        });

        modelBuilder.Entity<CvOrdenCompraVentum>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_doc_entrada_salida_id_0");

            entity.ToTable("cv_orden_compra_venta", tb => tb.HasComment("Aqui se registran las orden de entrega y los documentos de entregas."));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AfiliadoId).HasColumnName("afiliado_id");
            entity.Property(e => e.AlmacenId).HasColumnName("almacen_id");
            entity.Property(e => e.CcajaIngresoEgresoId).HasColumnName("ccaja_ingreso_egreso_id");
            entity.Property(e => e.Codigo)
                .HasMaxLength(20)
                .HasColumnName("codigo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EmpresaPropietariaId)
                .HasComment("Empresa a la que esta afiliado el creador del documento.")
                .HasColumnName("empresa_propietaria_id");
            entity.Property(e => e.EsCompra).HasColumnName("es_compra");
            entity.Property(e => e.EstadoId).HasColumnName("estado_id");
            entity.Property(e => e.FechaDoc)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_doc");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .HasColumnName("observaciones");
            entity.Property(e => e.OrigenId)
                .HasComment("Para las ordenes de laboratorio, orden de imagen, orden de odontología.")
                .HasColumnName("origen_id");
            entity.Property(e => e.OrigenTipoId)
                .HasComment("Indica el origen del que viene:\nPara el caso de venta de laboratorio es el Id de la historia clínica que genera documento.")
                .HasColumnName("origen_tipo_id");
            entity.Property(e => e.ProveedorDesc)
                .HasMaxLength(250)
                .HasColumnName("proveedor_desc");
            entity.Property(e => e.ProveedorId)
                .HasComment("Es quien entrega los productos o servicios.")
                .HasColumnName("proveedor_id");
            entity.Property(e => e.ReceptorDesc)
                .HasMaxLength(250)
                .HasColumnName("receptor_desc");
            entity.Property(e => e.ReceptorId).HasColumnName("receptor_id");

            entity.HasOne(d => d.Afiliado).WithMany(p => p.CvOrdenCompraVenta)
                .HasForeignKey(d => d.AfiliadoId)
                .HasConstraintName("fk_alm_entrada_salida_afil_afiliado_id_0");

            entity.HasOne(d => d.Almacen).WithMany(p => p.CvOrdenCompraVenta)
                .HasForeignKey(d => d.AlmacenId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_entrada_salida_alm_almacen_id_0");

            entity.HasOne(d => d.CcajaIngresoEgreso).WithMany(p => p.CvOrdenCompraVentaNavigation)
                .HasForeignKey(d => d.CcajaIngresoEgresoId)
                .HasConstraintName("fk_doc_entrada_salida_doc_compra_venta_id_0");

            entity.HasOne(d => d.EmpresaPropietaria).WithMany(p => p.CvOrdenCompraVenta)
                .HasForeignKey(d => d.EmpresaPropietariaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_entrada_salida_empresa_propietaria_id_0");

            entity.HasOne(d => d.Estado).WithMany(p => p.CvOrdenCompraVentumEstados)
                .HasForeignKey(d => d.EstadoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_cv_orden_compra_venta_estado_id");

            entity.HasOne(d => d.OrigenTipo).WithMany(p => p.CvOrdenCompraVentumOrigenTipos)
                .HasForeignKey(d => d.OrigenTipoId)
                .HasConstraintName("fk_alm_entrada_salida_tipo_origen_id_0");

            entity.HasOne(d => d.Proveedor).WithMany(p => p.CvOrdenCompraVentumProveedors)
                .HasForeignKey(d => d.ProveedorId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_alm_entrada_salida_proveedor_id");

            entity.HasOne(d => d.Receptor).WithMany(p => p.CvOrdenCompraVentumReceptors)
                .HasForeignKey(d => d.ReceptorId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_cv_orden_compra_venta_receptor_id");
        });

        modelBuilder.Entity<DocDocumento>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_doc_formulario_id");

            entity.ToTable("doc_documento");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Archivado).HasColumnName("archivado");
            entity.Property(e => e.Codigo)
                .HasMaxLength(20)
                .HasColumnName("codigo");
            entity.Property(e => e.CodigosDetalles).HasColumnName("codigos_detalles");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.Descripcion).HasColumnName("descripcion");
            entity.Property(e => e.DocDocumentoPlantillaId).HasColumnName("doc_documento_plantilla_id");
            entity.Property(e => e.Etiquetas).HasColumnName("etiquetas");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(50)
                .HasColumnName("nombre");
            entity.Property(e => e.TipoDocumentoId).HasColumnName("tipo_documento_id");

            entity.HasOne(d => d.Creador).WithMany(p => p.DocDocumentos)
                .HasForeignKey(d => d.CreadorId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_formulario_sis_usuario_id");

            entity.HasOne(d => d.DocDocumentoPlantilla).WithMany(p => p.DocDocumentos)
                .HasForeignKey(d => d.DocDocumentoPlantillaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_formulario_doc_formulario_plantilla_id");

            entity.HasOne(d => d.TipoDocumento).WithMany(p => p.DocDocumentos)
                .HasForeignKey(d => d.TipoDocumentoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_documento_sis_clasificador_det_id");
        });

        modelBuilder.Entity<DocDocumentoDestino>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_doc_documento_envio_id");

            entity.ToTable("doc_documento_destino");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.CargoId).HasColumnName("cargo_id");
            entity.Property(e => e.DocumentoId).HasColumnName("documento_id");
            entity.Property(e => e.FechaVista)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_vista");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .HasColumnName("observaciones");

            entity.HasOne(d => d.Cargo).WithMany(p => p.DocDocumentoDestinos)
                .HasForeignKey(d => d.CargoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_documento_envio_adm_cargo_id");

            entity.HasOne(d => d.Documento).WithMany(p => p.DocDocumentoDestinos)
                .HasForeignKey(d => d.DocumentoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_documento_envio_doc_documento_id");
        });

        modelBuilder.Entity<DocDocumentoDet>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_doc_formulario_det_id");

            entity.ToTable("doc_documento_det");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.DocDocumentoId).HasColumnName("doc_documento_id");
            entity.Property(e => e.TipoDatoId).HasColumnName("tipo_dato_id");
            entity.Property(e => e.Valor)
                .HasMaxLength(500)
                .HasColumnName("valor");

            entity.HasOne(d => d.DocDocumento).WithMany(p => p.DocDocumentoDets)
                .HasForeignKey(d => d.DocDocumentoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_formulario_det_doc_formulario_id");

            entity.HasOne(d => d.TipoDato).WithMany(p => p.DocDocumentoDets)
                .HasForeignKey(d => d.TipoDatoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_formulario_det_tipo_dato_id");
        });

        modelBuilder.Entity<DocDocumentoDetPlantilla>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_doc_formulario_det_plantilla_id");

            entity.ToTable("doc_documento_det_plantilla");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.DocFormularioPlantillaId).HasColumnName("doc_formulario_plantilla_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(50)
                .HasColumnName("nombre");
            entity.Property(e => e.TipoDatoId).HasColumnName("tipo_dato_id");

            entity.HasOne(d => d.DocFormularioPlantilla).WithMany(p => p.DocDocumentoDetPlantillas)
                .HasForeignKey(d => d.DocFormularioPlantillaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_formulario_det_plantilla_doc_formulario_plantilla_id");

            entity.HasOne(d => d.TipoDato).WithMany(p => p.DocDocumentoDetPlantillas)
                .HasForeignKey(d => d.TipoDatoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_formulario_det_plantilla_tipo_dato_id");
        });

        modelBuilder.Entity<DocDocumentoEtiquetum>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_doc_documento_estado_id");

            entity.ToTable("doc_documento_etiqueta");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo)
                .HasDefaultValue(false)
                .HasColumnName("activo");
            entity.Property(e => e.CargoId).HasColumnName("cargo_id");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .HasColumnName("descripcion");
            entity.Property(e => e.Name)
                .HasMaxLength(100)
                .HasColumnName("name");
            entity.Property(e => e.TipoDocumentoId).HasColumnName("tipo_documento_id");

            entity.HasOne(d => d.Cargo).WithMany(p => p.DocDocumentoEtiqueta)
                .HasForeignKey(d => d.CargoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_documento_estado_adm_cargo_id");

            entity.HasOne(d => d.TipoDocumento).WithMany(p => p.DocDocumentoEtiqueta)
                .HasForeignKey(d => d.TipoDocumentoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_documento_etiqueta_tipo_documento_id");
        });

        modelBuilder.Entity<DocDocumentoPlantilla>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_doc_formulario_plantilla_id");

            entity.ToTable("doc_documento_plantilla");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(50)
                .HasColumnName("nombre");
            entity.Property(e => e.TipoDocumentoId).HasColumnName("tipo_documento_id");

            entity.HasOne(d => d.TipoDocumento).WithMany(p => p.DocDocumentoPlantillas)
                .HasForeignKey(d => d.TipoDocumentoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_doc_documento_plantilla_tipo_documento_id");
        });

        modelBuilder.Entity<GenContacto>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_gen_contacto_id");

            entity.ToTable("gen_contacto");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .HasColumnName("descripcion");
            entity.Property(e => e.EsEntidad)
                .HasComment("Indica si el contacto se refiere un cargo de una empresa o se trata de una entidad sea una empresa o persona")
                .HasColumnName("es_entidad");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(50)
                .HasColumnName("nombre");
            entity.Property(e => e.OrigenId)
                .HasComment("almacena el identificador del registro de origen del contacto: puede ser el ID de entidad o del cargo")
                .HasColumnName("origen_id");
            entity.Property(e => e.OritenTipoId)
                .HasComment("PUede ser de tipo persona, grupos, cargos, etc")
                .HasColumnName("oriten_tipo_id");
            entity.Property(e => e.TipoContactoDatoId)
                .HasComment("Indica si es un email, un nro de celular, messenger facebook, etc")
                .HasColumnName("tipo_contacto_dato_id");

            entity.HasOne(d => d.OritenTipo).WithMany(p => p.GenContactoOritenTipos)
                .HasForeignKey(d => d.OritenTipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_gen_contacto_origen_tipo_id");

            entity.HasOne(d => d.TipoContactoDato).WithMany(p => p.GenContactoTipoContactoDatos)
                .HasForeignKey(d => d.TipoContactoDatoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_gen_contacto_tipo_contacto_id");
        });

        modelBuilder.Entity<GenContactoGrupoRel>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_gen_contacto_grupo_rel_id");

            entity.ToTable("gen_contacto_grupo_rel");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.GenContactoGrupoId).HasColumnName("gen_contacto_grupo_id");
            entity.Property(e => e.GenContactoId).HasColumnName("gen_contacto_id");

            entity.HasOne(d => d.GenContacto).WithMany(p => p.GenContactoGrupoRels)
                .HasForeignKey(d => d.GenContactoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_gen_contacto_grupo_rel_gen_contacto_id");
        });

        modelBuilder.Entity<GenEtiquetum>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_gen_etiqueta");

            entity.ToTable("gen_etiqueta", tb => tb.HasComment("Tabla para guardar todas las etiquetas."));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo).HasColumnName("activo");
            entity.Property(e => e.AssiDbId).HasColumnName("assi_db_id");
            entity.Property(e => e.AssiId).HasColumnName("assi_id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .HasColumnName("descripcion");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(50)
                .HasColumnName("nombre");
            entity.Property(e => e.OrigenTipoId)
                .HasComment("Indica que entidad es la que es propietaria de la tabla.")
                .HasColumnName("origen_tipo_id");
            entity.Property(e => e.PadreId).HasColumnName("padre_id");
            entity.Property(e => e.PadrePath).HasColumnName("padre_path");

            entity.HasOne(d => d.OrigenTipo).WithMany(p => p.GenEtiqueta)
                .HasForeignKey(d => d.OrigenTipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_gen_etiqueta_origen_tipo_id");

            entity.HasOne(d => d.Padre).WithMany(p => p.InversePadre)
                .HasForeignKey(d => d.PadreId)
                .HasConstraintName("fk_gen_etiqueta_padre_id");
        });

        modelBuilder.Entity<GenLugar>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_lugar_id");

            entity.ToTable("gen_lugar");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AssiId).HasColumnName("assi_id");
            entity.Property(e => e.CodigoIsoA2)
                .HasMaxLength(2)
                .HasColumnName("codigo_iso_a2");
            entity.Property(e => e.CodigoIsoA3)
                .HasMaxLength(3)
                .HasColumnName("codigo_iso_a3");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(250)
                .HasColumnName("nombre");
            entity.Property(e => e.NombreOficial)
                .HasMaxLength(250)
                .HasColumnName("nombre_oficial");
            entity.Property(e => e.PadreId).HasColumnName("padre_id");
            entity.Property(e => e.PadrePath).HasColumnName("padre_path");
            entity.Property(e => e.TipoId)
                .HasComment("si es pais, departamento, provincia, etc")
                .HasColumnName("tipo_id");

            entity.HasOne(d => d.Padre).WithMany(p => p.InversePadre)
                .HasForeignKey(d => d.PadreId)
                .HasConstraintName("fk_gen_lugar_padre_id");

            entity.HasOne(d => d.Tipo).WithMany(p => p.GenLugars)
                .HasForeignKey(d => d.TipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_gen_lugar_tipo_lugar_id");
        });

        modelBuilder.Entity<GenUnidadMedidum>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_gen_unidad_medica");

            entity.ToTable("gen_unidad_medida");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.CategoriaId).HasColumnName("categoria_id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.Factor)
                .HasComment("es el factor de conversión con la unidad de medica principal, por ejemplo del cm al metro es 100. 100cm hacen 1 metro")
                .HasColumnName("factor");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(50)
                .HasColumnName("nombre");
            entity.Property(e => e.PadreId).HasColumnName("padre_id");
            entity.Property(e => e.PadrePath).HasColumnName("padre_path");
            entity.Property(e => e.Redondeo).HasColumnName("redondeo");

            entity.HasOne(d => d.Categoria).WithMany(p => p.GenUnidadMedida)
                .HasForeignKey(d => d.CategoriaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_gen_unidad_medida_categoria_unidad_id");

            entity.HasOne(d => d.Padre).WithMany(p => p.InversePadre)
                .HasForeignKey(d => d.PadreId)
                .HasConstraintName("fk_gen_unidad_medida_padre_id");
        });

        modelBuilder.Entity<MedCondicionMedica>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_med_condicion_medica");

            entity.ToTable("med_condicion_medica");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasComment("Se registran todas las condiciones médicas de los afiliados: alergias, enfermedades cronicas, habitos que influyen en la salud, etc.")
                .HasColumnName("id");
            entity.Property(e => e.CondicionMedicaId).HasColumnName("condicion_medica_id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha).HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha).HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.PersonaNaturalId).HasColumnName("persona_natural_id");

            entity.HasOne(d => d.CondicionMedica).WithMany(p => p.MedCondicionMedicas)
                .HasForeignKey(d => d.CondicionMedicaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_condicion_medica_gen_etiqueta_id");

            entity.HasOne(d => d.PersonaNatural).WithMany(p => p.MedCondicionMedicas)
                .HasForeignKey(d => d.PersonaNaturalId)
                .HasConstraintName("fk_med_condicion_medica_per_persona_natural_id");
        });

        modelBuilder.Entity<MedDiagnosticoCie>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_med_diagnostico_cie_id");

            entity.ToTable("med_diagnostico_cie");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Codigo)
                .HasColumnType("character varying")
                .HasColumnName("codigo");
            entity.Property(e => e.Descipcion).HasColumnName("descipcion");
            entity.Property(e => e.GrupoCieDesc)
                .HasMaxLength(50)
                .HasColumnName("grupo_cie_desc");
            entity.Property(e => e.GrupoCieId).HasColumnName("grupo_cie_id");
            entity.Property(e => e.PadreId).HasColumnName("padre_id");
            entity.Property(e => e.Path).HasColumnName("path");

            entity.HasOne(d => d.GrupoCie).WithMany(p => p.MedDiagnosticoCies)
                .HasForeignKey(d => d.GrupoCieId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_diagnostico_cie_grupo_cie_id");
        });

        modelBuilder.Entity<MedEvolucionClinicaDignosticoCie>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_med_evolucion_clinica_dignostico_cie");

            entity.ToTable("med_evolucion_clinica_dignostico_cie");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo).HasColumnName("activo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha).HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.MedDiagnosticoCieDesc)
                .HasMaxLength(250)
                .HasColumnName("med_diagnostico_cie_desc");
            entity.Property(e => e.MedDiagnosticoCieId).HasColumnName("med_diagnostico_cie_id");
            entity.Property(e => e.MedEvolucionClinicaId).HasColumnName("med_evolucion_clinica_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha).HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");

            entity.HasOne(d => d.MedDiagnosticoCie).WithMany(p => p.MedEvolucionClinicaDignosticoCies)
                .HasForeignKey(d => d.MedDiagnosticoCieId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_evolucion_clinica_dignostico_cie_med_diagnostico_cie_id");

            entity.HasOne(d => d.MedEvolucionClinica).WithMany(p => p.MedEvolucionClinicaDignosticoCies)
                .HasForeignKey(d => d.MedEvolucionClinicaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_evolucion_clinica_dignostico_cie_med_evolucion_clinica_i");
        });

        modelBuilder.Entity<MedEvolucionClinicaEtiquetum>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_med_evolucion_clinica_etiqueta");

            entity.ToTable("med_evolucion_clinica_etiqueta");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo).HasColumnName("activo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EtiquetaDesc)
                .HasMaxLength(250)
                .HasColumnName("etiqueta_desc");
            entity.Property(e => e.EtiquetaId).HasColumnName("etiqueta_id");
            entity.Property(e => e.MedEvolucionClinicaId).HasColumnName("med_evolucion_clinica_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .HasColumnName("observaciones");

            entity.HasOne(d => d.Etiqueta).WithMany(p => p.MedEvolucionClinicaEtiqueta)
                .HasForeignKey(d => d.EtiquetaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_evolucion_clinica_etiqueta_gen_etiqueta_id");

            entity.HasOne(d => d.MedEvolucionClinica).WithMany(p => p.MedEvolucionClinicaEtiqueta)
                .HasForeignKey(d => d.MedEvolucionClinicaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_evolucion_clinica_etiqueta_med_evolucion_clinica_id");
        });

        modelBuilder.Entity<MedHistoriaClinica>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_med_evolucion_clinica_id");

            entity.ToTable("med_historia_clinica", tb => tb.HasComment("Aqui se registran todas los datos que se generan en la consulta médica, en informe de trabajo social, etc, se esta realizada en el consultorio o en internacion.\nTodos los registros se discriminan por el campo tipo_registro_id\nConsulta médica\nReceta médica,\nLaboratorio,\nBaja médica,\nCompra de servicios(Derivaciones),\nInforme de laboratorio\nInforme de imagenologia\nInforme de radiologia\nInforme de electrocardiograma"));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AfiliadoId)
                .HasComment("La matricula con la que el afiliado ha sido atendido")
                .HasColumnName("afiliado_id");
            entity.Property(e => e.ArchivoAdjuntos).HasColumnName("archivo_adjuntos");
            entity.Property(e => e.AssiId).HasColumnName("assi_id");
            entity.Property(e => e.Codigo)
                .HasColumnType("character varying")
                .HasColumnName("codigo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasComment("la fecha en la que se crea la orden")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId)
                .HasComment("el creador es el que genera la orden")
                .HasColumnName("creador_id");
            entity.Property(e => e.CvCompraVentaDetId)
                .HasComment("deveria ser orden de venta salida")
                .HasColumnName("cv_compra_venta_det_id");
            entity.Property(e => e.DatosEvolucion)
                .HasComment("Se guardan los signos vitales, bajas médicas, etc.\nSIGNOS_VITALES\nfecha_toma\nedad_texto\nedad_anio\nedad_meses\nedad_dias\ntalla\npeso\ntemperatura\nfum\npres_art_sistolica\npres_art_diastolica\nfrecuencia_cardiaca\nBAJA_MEDICA\nminutos_baja\ntipo_baja_id\nfecha_inicio\nfecha_fin\nfecha_retorno->retorno al trabajo\nlugar_reposo")
                .HasColumnType("jsonb")
                .HasColumnName("datos_evolucion");
            entity.Property(e => e.DiagnosticoCie).HasColumnName("diagnostico_cie");
            entity.Property(e => e.FechaDoc).HasColumnName("fecha_doc");
            entity.Property(e => e.MedicoDesc)
                .HasMaxLength(250)
                .HasColumnName("medico_desc");
            entity.Property(e => e.MedicoId).HasColumnName("medico_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha).HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.PacienteDesc)
                .HasMaxLength(250)
                .HasColumnName("paciente_desc");
            entity.Property(e => e.PacienteId).HasColumnName("paciente_id");
            entity.Property(e => e.PadreId).HasColumnName("padre_id");
            entity.Property(e => e.PadrePath).HasColumnName("padre_path");
            entity.Property(e => e.TipoRegistroDesc)
                .HasMaxLength(50)
                .HasColumnName("tipo_registro_desc");
            entity.Property(e => e.TipoRegistroId)
                .HasComment("Tipo de registro en la historia clinica, si es consulta externa, atencion en UTI,  visita hospitalaria, transcripcion, consulta en internacion, etc")
                .HasColumnName("tipo_registro_id");

            entity.HasOne(d => d.Afiliado).WithMany(p => p.MedHistoriaClinicas)
                .HasForeignKey(d => d.AfiliadoId)
                .HasConstraintName("fk_med_historia_clinica_afil_afiliado");

            entity.HasOne(d => d.CvCompraVentaDet).WithMany(p => p.MedHistoriaClinicas)
                .HasForeignKey(d => d.CvCompraVentaDetId)
                .HasConstraintName("fk_med_evolucion_clinica_cv_orden_compra_venta_det");

            entity.HasOne(d => d.Paciente).WithMany(p => p.MedHistoriaClinicas)
                .HasForeignKey(d => d.PacienteId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_evolucion_clinica_per_persona_natural_id");

            entity.HasOne(d => d.Padre).WithMany(p => p.InversePadre)
                .HasForeignKey(d => d.PadreId)
                .HasConstraintName("fk_med_evolucion_clinica_padre_id");

            entity.HasOne(d => d.TipoRegistro).WithMany(p => p.MedHistoriaClinicas)
                .HasForeignKey(d => d.TipoRegistroId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_evolucion_clinica_tipo_registro_id");

            entity.HasMany(d => d.Archivos).WithMany(p => p.EvolucionClinicas)
                .UsingEntity<Dictionary<string, object>>(
                    "MedEvolucionClinicaArchivo",
                    r => r.HasOne<ArchivoCache>().WithMany()
                        .HasForeignKey("ArchivoId")
                        .OnDelete(DeleteBehavior.ClientSetNull)
                        .HasConstraintName("fk_med_evolucion_clinica_archivos_archivo_cache_id"),
                    l => l.HasOne<MedHistoriaClinica>().WithMany()
                        .HasForeignKey("EvolucionClinicaId")
                        .OnDelete(DeleteBehavior.ClientSetNull)
                        .HasConstraintName("fk_med_evolucion_clinica_archivos_med_evolucion_clinica_id"),
                    j =>
                    {
                        j.HasKey("EvolucionClinicaId", "ArchivoId").HasName("pk_med_evolucion_clinica_archivos_id");
                        j.ToTable("med_evolucion_clinica_archivos");
                        j.IndexerProperty<Guid>("EvolucionClinicaId").HasColumnName("evolucion_clinica_id");
                        j.IndexerProperty<Guid>("ArchivoId").HasColumnName("archivo_id");
                    });
        });

        modelBuilder.Entity<MedLaboInformeEstudioDet>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_lab_informe_laboratorio_det_id");

            entity.ToTable("med_labo_informe_estudio_det");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AlmEntradaSalidaDetId).HasColumnName("alm_entrada_salida_det_id");
            entity.Property(e => e.Descripcion)
                .HasColumnType("character varying")
                .HasColumnName("descripcion");
            entity.Property(e => e.InformeLaboratorioId).HasColumnName("informe_laboratorio_id");
            entity.Property(e => e.TipoDatoId)
                .HasComment("Si es texto, enterio, decimal, selección, etc")
                .HasColumnName("tipo_dato_id");
            entity.Property(e => e.UnidadMedidaDesc)
                .HasColumnType("character varying")
                .HasColumnName("unidad_medida_desc");
            entity.Property(e => e.UnidadMedidaId).HasColumnName("unidad_medida_id");
            entity.Property(e => e.Valor)
                .HasMaxLength(50)
                .HasColumnName("valor");
            entity.Property(e => e.ValorRefDown)
                .HasPrecision(16, 6)
                .HasColumnName("valor_ref_down");
            entity.Property(e => e.ValorRefUp)
                .HasPrecision(16, 6)
                .HasColumnName("valor_ref_up");

            entity.HasOne(d => d.AlmEntradaSalidaDet).WithMany(p => p.MedLaboInformeEstudioDets)
                .HasForeignKey(d => d.AlmEntradaSalidaDetId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_labo_informe_estudio_det_alm_entrada_salida_det_id");

            entity.HasOne(d => d.AlmEntradaSalidaDetNavigation).WithMany(p => p.MedLaboInformeEstudioDets)
                .HasForeignKey(d => d.AlmEntradaSalidaDetId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_lab_informe_laboratorio_det_lab_informe_laboratorio_plantill");

            entity.HasOne(d => d.InformeLaboratorio).WithMany(p => p.MedLaboInformeEstudioDets)
                .HasForeignKey(d => d.InformeLaboratorioId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_labo_informe_estudio_det_informe_laboratorio_id");

            entity.HasOne(d => d.TipoDato).WithMany(p => p.MedLaboInformeEstudioDets)
                .HasForeignKey(d => d.TipoDatoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_lab_informe_estudio_det_tipo_dato_id");
        });

        modelBuilder.Entity<MedLaboInformeEstudioPlantillaDet>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_lab_informe_laboratorio_plantilla_det_id");

            entity.ToTable("med_labo_informe_estudio_plantilla_det");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Descripcion)
                .HasColumnType("character varying")
                .HasColumnName("descripcion");
            entity.Property(e => e.PadreId).HasColumnName("padre_id");
            entity.Property(e => e.PadrePath)
                .HasComment("este campo maneja el camino de los padres del registro.\n[padre10/padre3/padre4]\nde esta manera buscar un ancestro para un dato es mucho más sencillo")
                .HasColumnName("padre_path");
            entity.Property(e => e.ProductoServicioId).HasColumnName("producto_servicio_id");
            entity.Property(e => e.TipoDatoId)
                .HasComment("Si es texto, enterio, decimal, selección, etc")
                .HasColumnName("tipo_dato_id");
            entity.Property(e => e.UnidadMedidaId).HasColumnName("unidad_medida_id");

            entity.HasOne(d => d.Padre).WithMany(p => p.InversePadre)
                .HasForeignKey(d => d.PadreId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_lab_informe_estudio_plantilla_det_padre_id");

            entity.HasOne(d => d.ProductoServicio).WithMany(p => p.MedLaboInformeEstudioPlantillaDets)
                .HasForeignKey(d => d.ProductoServicioId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_lab_informe_laboratorio_plantilla_det_prod_producto_servicio");

            entity.HasOne(d => d.TipoDato).WithMany(p => p.MedLaboInformeEstudioPlantillaDets)
                .HasForeignKey(d => d.TipoDatoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_labo_informe_estudio_plantilla_det_tipo_dato_id");

            entity.HasOne(d => d.UnidadMedida).WithMany(p => p.MedLaboInformeEstudioPlantillaDets)
                .HasForeignKey(d => d.UnidadMedidaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_labo_informe_estudio_plantilla_det_gen_unidad_medida_id");
        });

        modelBuilder.Entity<MedLaboInformeEstudioPlantillaValRefDet>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_med_labo_informe_estudio_plantilla_val_ref_det");

            entity.ToTable("med_labo_informe_estudio_plantilla_val_ref_det", tb => tb.HasComment("Aqui se agrupan todos los valores normales en diferentes rangos. Las reglas se van a aplicar según la posición de la valoración, una tras otra"));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.DesdeTipoId).HasColumnName("desde_tipo_id");
            entity.Property(e => e.DesdeValor)
                .HasMaxLength(50)
                .HasColumnName("desde_valor");
            entity.Property(e => e.HastaTipoId).HasColumnName("hasta_tipo_id");
            entity.Property(e => e.HastaValor)
                .HasMaxLength(50)
                .HasColumnName("hasta_valor");
            entity.Property(e => e.LaboInformeEstudioPlantillaDetId).HasColumnName("labo_informe_estudio_plantilla_det_id");
            entity.Property(e => e.PosiciónValoracion).HasColumnName("posición_valoracion");
            entity.Property(e => e.ValorNormal)
                .HasMaxLength(50)
                .HasComment("El valor normal que se le asigna al estudio entre los rangos desde-hasta.")
                .HasColumnName("valor_normal");
            entity.Property(e => e.ValoracionTipoId)
                .HasComment("Es el tipo de valoración que se va a realizar, la idea es que por ejemplo si tienen valoración por edad, entonces se tomaran los valores desde-hasta para, tal vez, resaltar el valor que queda dentro del rango, para que el que lea los resultados lo ubique más rapido dentro de la lista")
                .HasColumnName("valoracion_tipo_id");

            entity.HasOne(d => d.DesdeTipo).WithMany(p => p.MedLaboInformeEstudioPlantillaValRefDetDesdeTipos)
                .HasForeignKey(d => d.DesdeTipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_labo_informe_estudio_plantilla_val_ref_det_desde_tipo_id");

            entity.HasOne(d => d.HastaTipo).WithMany(p => p.MedLaboInformeEstudioPlantillaValRefDetHastaTipos)
                .HasForeignKey(d => d.HastaTipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_labo_informe_estudio_plantilla_val_ref_det_hasta_tipo_id");

            entity.HasOne(d => d.LaboInformeEstudioPlantillaDet).WithMany(p => p.MedLaboInformeEstudioPlantillaValRefDets)
                .HasForeignKey(d => d.LaboInformeEstudioPlantillaDetId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_med_labo_informe_estudio_plantilla_val_ref_det_labo_informe_");
        });

        modelBuilder.Entity<MsjMensaje>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_msj_mensaje_id");

            entity.ToTable("msj_mensaje");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Asunto)
                .HasMaxLength(250)
                .HasColumnName("asunto");
            entity.Property(e => e.Codigo)
                .HasMaxLength(20)
                .HasComment("código_mensaje es un código que ayuda a identificar el origen y el nro de mensaje desde ese origen por ejemplo uno de ventas podría ser VENT-121")
                .HasColumnName("codigo");
            entity.Property(e => e.ContactoOrigenId).HasColumnName("contacto_origen_id");
            entity.Property(e => e.CreadorDesc)
                .HasColumnType("character varying")
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.DestinoDuplicadoId)
                .HasComment("Indica que ya existe otro mensaje duplicado con el mismo asunto o tienen el mismo fin, el mismo objeto")
                .HasColumnName("destino_duplicado_id");
            entity.Property(e => e.MencionesContacto)
                .HasComment("Cuando se menciona a una persona de la tabla contacto en un texto de una charla se registra en este campo")
                .HasColumnName("menciones_contacto");
            entity.Property(e => e.MencionesProdServicios)
                .HasComment("Lista de productos y servicios con los que se relaciona los mensajes(la tarea asignada). Los Ids registrados en esta columna son los registrados y habilitados en msj_mensaje_prod_servicio")
                .HasColumnName("menciones_prod_servicios");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.OrigenId)
                .HasComment("ID del origen a quien se asocia el mensaje, en el caso que sean mensajes asociados a a una venta se coloca el ID de la venta de producto.")
                .HasColumnName("origen_id");
            entity.Property(e => e.OrigenTipoId).HasColumnName("origen_tipo_id");
            entity.Property(e => e.PadreId).HasColumnName("padre_id");
            entity.Property(e => e.Path)
                .HasComment("camino del mensaje padre")
                .HasColumnName("path");
            entity.Property(e => e.PrioridadMsgId)
                .HasComment("La prioridad puede ser; baja, muy baja, media, alta, muy alta")
                .HasColumnName("prioridad_msg_id");
            entity.Property(e => e.TextoMensaje).HasColumnName("texto_mensaje");
            entity.Property(e => e.TipoGrupoMensajeId)
                .HasComment("Clasifican el origen del mensaje, este puede ser por ejm Correo, Fax, Presencial")
                .HasColumnName("tipo_grupo_mensaje_id");

            entity.HasOne(d => d.ContactoOrigen).WithMany(p => p.MsjMensajes)
                .HasForeignKey(d => d.ContactoOrigenId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_msj_mensaje_gen_contacto_origen");

            entity.HasOne(d => d.TipoGrupoMensaje).WithMany(p => p.MsjMensajes)
                .HasForeignKey(d => d.TipoGrupoMensajeId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_msj_mensaje_msj_tipo_grupo_mensajes");
        });

        modelBuilder.Entity<MsjMensajeDestino>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_msj_mensaje_destino_id");

            entity.ToTable("msj_mensaje_destino");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.ContactoDestinoId)
                .HasComment("Contacto destino del mensaje")
                .HasColumnName("contacto_destino_id");
            entity.Property(e => e.FechaApertura)
                .HasComment("Fecha en la que el destinatario abre el mensaje recibido")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_apertura");
            entity.Property(e => e.FechaFin)
                .HasComment("Fecha limite de termino de la tarea")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_fin");
            entity.Property(e => e.MensajeId).HasColumnName("mensaje_id");

            entity.HasOne(d => d.ContactoDestino).WithMany(p => p.MsjMensajeDestinos)
                .HasForeignKey(d => d.ContactoDestinoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_msj_mensaje_destino_gen_contacto_id");

            entity.HasOne(d => d.Mensaje).WithMany(p => p.MsjMensajeDestinos)
                .HasForeignKey(d => d.MensajeId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_msj_mensaje_destino_msj_mensaje_id");
        });

        modelBuilder.Entity<PerEntidad>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_per_persona_id");

            entity.ToTable("per_entidad", tb => tb.HasComment("en el caso de la persona es la suma de nombre ap am."));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AssiId).HasColumnName("assi_id");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.CuentaBanco)
                .HasMaxLength(50)
                .HasColumnName("cuenta_banco");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .HasColumnName("descripcion");
            entity.Property(e => e.DirPersonal)
                .HasMaxLength(250)
                .HasComment("se registra la dirección particular")
                .HasColumnName("dir_personal");
            entity.Property(e => e.DirTrabajo)
                .HasMaxLength(250)
                .HasComment("Se registra la dirección de trabajo")
                .HasColumnName("dir_trabajo");
            entity.Property(e => e.Email)
                .HasMaxLength(50)
                .HasColumnName("email");
            entity.Property(e => e.EsPersonaNatural)
                .HasDefaultValue(true)
                .HasColumnName("es_persona_natural");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nit)
                .HasMaxLength(20)
                .HasColumnName("nit");
            entity.Property(e => e.Nombre)
                .HasMaxLength(150)
                .HasColumnName("nombre");
            entity.Property(e => e.SearchVector).HasColumnName("search_vector");
            entity.Property(e => e.TelfCelular)
                .HasMaxLength(15)
                .HasColumnName("telf_celular");
            entity.Property(e => e.TelfFijo)
                .HasMaxLength(10)
                .HasColumnName("telf_fijo");
        });

        modelBuilder.Entity<PerEntidadEtiquetum>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_per_entidad_etiqueta");

            entity.ToTable("per_entidad_etiqueta", tb => tb.HasComment("Tabla donde se asocian todas las etiquetas de tipo de sistemas"));

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo).HasColumnName("activo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EntidadId).HasColumnName("entidad_id");
            entity.Property(e => e.EtiquetaDesc)
                .HasMaxLength(250)
                .HasColumnName("etiqueta_desc");
            entity.Property(e => e.EtiquetaId).HasColumnName("etiqueta_id");
            entity.Property(e => e.EtiquetaTipoId)
                .HasComment("Indica a que grupo de etiqueta pertenece, el valor viene de ClasificadorDet")
                .HasColumnName("etiqueta_tipo_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .HasColumnName("observaciones");

            entity.HasOne(d => d.Entidad).WithMany(p => p.PerEntidadEtiqueta)
                .HasForeignKey(d => d.EntidadId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_per_persona_juridica_etiqueta_per_entidad_id");

            entity.HasOne(d => d.Etiqueta).WithMany(p => p.PerEntidadEtiqueta)
                .HasForeignKey(d => d.EtiquetaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_per_persona_juridica_etiqueta_gen_etiqueta_id");
        });

        modelBuilder.Entity<PerPersonaJuridica>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_per_persona_juridica_id");

            entity.ToTable("per_persona_juridica");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AssiId).HasColumnName("assi_id");
            entity.Property(e => e.CodigoEmpleador)
                .HasMaxLength(10)
                .HasComment("Es el código que le asigna la OBT como codigo de empleador")
                .HasColumnName("codigo_empleador");
            entity.Property(e => e.CodigoEnteGestor)
                .HasMaxLength(10)
                .HasColumnName("codigo_ente_gestor");
            entity.Property(e => e.ConfigData)
                .HasComment("este dato contiene la configuración para las entidades de tipo empresas, por ejemplo los ssu, en esta columna se guardan datos como conexión a servidores.")
                .HasColumnType("json")
                .HasColumnName("config_data");
            entity.Property(e => e.EntidadId).HasColumnName("entidad_id");
            entity.Property(e => e.TipoId)
                .HasComment("Clasifica el tipo de persona juridica: ente gestor, empleador, otros.....")
                .HasColumnName("tipo_id");

            entity.HasOne(d => d.Entidad).WithMany(p => p.PerPersonaJuridicas)
                .HasForeignKey(d => d.EntidadId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_per_persona_juridica_per_persona");

            entity.HasOne(d => d.Tipo).WithMany(p => p.PerPersonaJuridicas)
                .HasForeignKey(d => d.TipoId)
                .HasConstraintName("fk_per_persona_juridica_tipo_organizacion_id");
        });

        modelBuilder.Entity<PerPersonaNatural>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_per_persona_natural_id");

            entity.ToTable("per_persona_natural");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.ApMaterno)
                .HasMaxLength(50)
                .HasColumnName("ap_materno");
            entity.Property(e => e.ApPaterno)
                .HasMaxLength(50)
                .HasColumnName("ap_paterno");
            entity.Property(e => e.AssiId).HasColumnName("assi_id");
            entity.Property(e => e.DirParticular)
                .HasMaxLength(500)
                .HasComment("Se registra la dirección particular")
                .HasColumnName("dir_particular");
            entity.Property(e => e.DocIdentidad)
                .HasMaxLength(10)
                .HasColumnName("doc_identidad");
            entity.Property(e => e.DocIdentidadComp)
                .HasMaxLength(3)
                .HasColumnName("doc_identidad_comp");
            entity.Property(e => e.DocIdentidadExpDesc)
                .HasMaxLength(5)
                .HasColumnName("doc_identidad_exp_desc");
            entity.Property(e => e.DocIdentidadExpId).HasColumnName("doc_identidad_exp_id");
            entity.Property(e => e.EntidadId).HasColumnName("entidad_id");
            entity.Property(e => e.FechaNac).HasColumnName("fecha_nac");
            entity.Property(e => e.HcCodigo)
                .HasMaxLength(10)
                .HasComment("Codigo historia clinica")
                .HasColumnName("hc_codigo");
            entity.Property(e => e.HcTipoSangreDesc)
                .HasMaxLength(10)
                .HasColumnName("hc_tipo_sangre_desc");
            entity.Property(e => e.HcTipoSangreId).HasColumnName("hc_tipo_sangre_id");
            entity.Property(e => e.LugarNacimientoDesc)
                .HasMaxLength(250)
                .HasColumnName("lugar_nacimiento_desc");
            entity.Property(e => e.LugarNacimientoId).HasColumnName("lugar_nacimiento_id");
            entity.Property(e => e.MedCondicionMedica)
                .HasComment("Condición medica del paciente, que incluye: alergias, patologias de base, etc.")
                .HasColumnName("med_condicion_medica");
            entity.Property(e => e.SexoDesc)
                .HasMaxLength(10)
                .HasColumnName("sexo_desc");
            entity.Property(e => e.SexoId).HasColumnName("sexo_id");

            entity.HasOne(d => d.DocIdentidadExp).WithMany(p => p.PerPersonaNaturalDocIdentidadExps)
                .HasForeignKey(d => d.DocIdentidadExpId)
                .HasConstraintName("fk_per_persona_natural_grupo_sanguineo_id");

            entity.HasOne(d => d.Entidad).WithMany(p => p.PerPersonaNaturals)
                .HasForeignKey(d => d.EntidadId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_per_persona_natural_per_persona_id");

            entity.HasOne(d => d.HcTipoSangre).WithMany(p => p.PerPersonaNaturalHcTipoSangres)
                .HasForeignKey(d => d.HcTipoSangreId)
                .HasConstraintName("fk_per_persona_natural_tipo_sangre_id");

            entity.HasOne(d => d.LugarNacimiento).WithMany(p => p.PerPersonaNaturalLugarNacimientos)
                .HasForeignKey(d => d.LugarNacimientoId)
                .HasConstraintName("fk_per_persona_natural_lugar_id");

            entity.HasOne(d => d.Sexo).WithMany(p => p.PerPersonaNaturalSexos)
                .HasForeignKey(d => d.SexoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_per_persona_natural_sexo_id");
        });

        modelBuilder.Entity<ProdProductoServicioDiagnosticoCie>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_prod_producto_servicio_diagnostico_cie_id");

            entity.ToTable("prod_producto_servicio_diagnostico_cie");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.MedDiagnosticoCieId).HasColumnName("med_diagnostico_cie_id");
            entity.Property(e => e.ProdProductoServId).HasColumnName("prod_producto_serv_id");

            entity.HasOne(d => d.MedDiagnosticoCie).WithMany(p => p.ProdProductoServicioDiagnosticoCies)
                .HasForeignKey(d => d.MedDiagnosticoCieId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_prod_producto_servicio_diagnostico_cie_med_diagnostico_cie_i");

            entity.HasOne(d => d.ProdProductoServ).WithMany(p => p.ProdProductoServicioDiagnosticoCies)
                .HasForeignKey(d => d.ProdProductoServId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_prod_producto_servicio_diagnostico_cie_prod_producto_servici");
        });

        modelBuilder.Entity<SisClasificador>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_sis_clasificador_id");

            entity.ToTable("sis_clasificador");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AssiDbId).HasColumnName("assi_db_id");
            entity.Property(e => e.AssiId).HasColumnName("assi_id");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(500)
                .HasColumnName("descripcion");
            entity.Property(e => e.Editable).HasColumnName("editable");
            entity.Property(e => e.Nombre)
                .HasMaxLength(50)
                .HasColumnName("nombre");
        });

        modelBuilder.Entity<SisClasificadorDet>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_sis_clasificador_det_id");

            entity.ToTable("sis_clasificador_det");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo).HasColumnName("activo");
            entity.Property(e => e.AssiDbId).HasColumnName("assi_db_id");
            entity.Property(e => e.AssiId).HasColumnName("assi_id");
            entity.Property(e => e.Codigo)
                .HasMaxLength(250)
                .HasColumnName("codigo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(500)
                .HasColumnName("descripcion");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(50)
                .HasColumnName("nombre");
            entity.Property(e => e.SisClasificadorId).HasColumnName("sis_clasificador_id");

            entity.HasOne(d => d.SisClasificador).WithMany(p => p.SisClasificadorDets)
                .HasForeignKey(d => d.SisClasificadorId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_sis_clasificador_det_sis_clasificador_id");
        });

        modelBuilder.Entity<SisLog>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_sis_log_id");

            entity.ToTable("sis_log");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.EntidadId).HasColumnName("entidad_id");
            entity.Property(e => e.OrigenId)
                .HasComment("El identificador del registro en la BD del que se genera el registro, puede ser de cualquier ID de un registro de una tabla")
                .HasColumnName("origen_id");
            entity.Property(e => e.OrigenTipoId)
                .HasComment("El clasificador que indica de que tabla viene el dato de la columna origen_id")
                .HasColumnName("origen_tipo_id");
            entity.Property(e => e.Registro).HasColumnName("registro");

            entity.HasOne(d => d.OrigenTipo).WithMany(p => p.SisLogs)
                .HasForeignKey(d => d.OrigenTipoId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_sis_log_origen_tipo_id");
        });

        modelBuilder.Entity<SisRegistroAccione>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_sis_registro_acciones_id");

            entity.ToTable("sis_registro_acciones");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AccionId).HasColumnName("accion_id");
            entity.Property(e => e.EventTexto).HasColumnName("event_texto");
            entity.Property(e => e.FechaReg)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("fecha_reg");
            entity.Property(e => e.UsuarioDesc)
                .HasMaxLength(50)
                .HasColumnName("usuario_desc");
            entity.Property(e => e.UsuarioId).HasColumnName("usuario_id");

            entity.HasOne(d => d.Accion).WithMany(p => p.SisRegistroAcciones)
                .HasForeignKey(d => d.AccionId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_sis_registro_acciones_accion_id");

            entity.HasOne(d => d.Usuario).WithMany(p => p.SisRegistroAcciones)
                .HasForeignKey(d => d.UsuarioId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_sis_registro_acciones_sis_usuario_id");
        });

        modelBuilder.Entity<SisRol>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_sis_role_id");

            entity.ToTable("sis_rol");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.ConcurrencyStamp)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("concurrency_stamp");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .HasColumnName("descripcion");
            entity.Property(e => e.Estado).HasColumnName("estado");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.Nombre)
                .HasMaxLength(50)
                .HasColumnName("nombre");
            entity.Property(e => e.NombreNormalizado)
                .HasMaxLength(50)
                .HasColumnName("nombre_normalizado");
        });

        modelBuilder.Entity<SisRolClaim>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_sis_role_claim_id");

            entity.ToTable("sis_rol_claim");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo).HasColumnName("activo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EtiquetaDesc)
                .HasColumnType("character varying")
                .HasColumnName("etiqueta_desc");
            entity.Property(e => e.EtiquetaId).HasColumnName("etiqueta_id");
            entity.Property(e => e.EtiquetaTipoId)
                .HasComment("Indica a que grupo de etiqueta pertenece, el valor viene de ClasificadorDet")
                .HasColumnType("character varying")
                .HasColumnName("etiqueta_tipo_id");
            entity.Property(e => e.ModificadorDesc)
                .HasColumnType("character varying")
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.RolId).HasColumnName("rol_id");

            entity.HasOne(d => d.Etiqueta).WithMany(p => p.SisRolClaims)
                .HasForeignKey(d => d.EtiquetaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_sis_rol_claim_gen_etiqueta_claim_id");

            entity.HasOne(d => d.Rol).WithMany(p => p.SisRolClaims)
                .HasForeignKey(d => d.RolId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_sis_role_claim_sis_role_id");
        });

        modelBuilder.Entity<SisUserClaim>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_sis_user_claim_id");

            entity.ToTable("sis_user_claim");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo).HasColumnName("activo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha).HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.EtiquetaDesc)
                .HasMaxLength(50)
                .HasColumnName("etiqueta_desc");
            entity.Property(e => e.EtiquetaId).HasColumnName("etiqueta_id");
            entity.Property(e => e.EtiquetaTipoId)
                .HasMaxLength(50)
                .HasComment("Indica a que grupo de etiqueta pertenece, el valor viene de ClasificadorDet")
                .HasColumnName("etiqueta_tipo_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha).HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.UserId).HasColumnName("user_id");

            entity.HasOne(d => d.Etiqueta).WithMany(p => p.SisUserClaims)
                .HasForeignKey(d => d.EtiquetaId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_sis_user_claim_gen_etiqueta_claims");

            entity.HasOne(d => d.User).WithMany(p => p.SisUserClaims)
                .HasForeignKey(d => d.UserId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_sis_user_claim_sis_usuario_id");
        });

        modelBuilder.Entity<SisUserLogin>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_user_login_id");

            entity.ToTable("sis_user_login");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.LoginProvider)
                .HasMaxLength(50)
                .HasColumnName("login_provider");
            entity.Property(e => e.ProviderDisplayName)
                .HasMaxLength(100)
                .HasColumnName("provider_display_name");
            entity.Property(e => e.ProviderKey).HasColumnName("provider_key");
            entity.Property(e => e.UserId).HasColumnName("user_id");

            entity.HasOne(d => d.User).WithMany(p => p.SisUserLogins)
                .HasForeignKey(d => d.UserId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_sis_user_login_sis_usuario_id");
        });

        modelBuilder.Entity<SisUserRole>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_sis_user_role_id");

            entity.ToTable("sis_user_role");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.Activo)
                .HasDefaultValue(false)
                .HasColumnName("activo");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasColumnType("timestamp(6) without time zone")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha)
                .HasColumnType("timestamp without time zone")
                .HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.RolDesc)
                .HasMaxLength(50)
                .HasColumnName("rol_desc");
            entity.Property(e => e.RolId).HasColumnName("rol_id");
            entity.Property(e => e.UserId).HasColumnName("user_id");

            entity.HasOne(d => d.Rol).WithMany(p => p.SisUserRoles)
                .HasForeignKey(d => d.RolId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_sis_user_role_sis_role_id");

            entity.HasOne(d => d.User).WithMany(p => p.SisUserRoles)
                .HasForeignKey(d => d.UserId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_sis_user_role_sis_usuario_id");
        });

        modelBuilder.Entity<SisUserToken>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_sis_user_token_id");

            entity.ToTable("sis_user_token");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.LoginProvider)
                .HasMaxLength(100)
                .HasColumnName("login_provider");
            entity.Property(e => e.Name)
                .HasMaxLength(100)
                .HasColumnName("name");
            entity.Property(e => e.UserId).HasColumnName("user_id");
            entity.Property(e => e.Value).HasColumnName("value");

            entity.HasOne(d => d.User).WithMany(p => p.SisUserTokens)
                .HasForeignKey(d => d.UserId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_sis_user_token_sis_usuario_id");
        });

        modelBuilder.Entity<SisUsuario>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("pk_sis_usuario_id");

            entity.ToTable("sis_usuario");

            entity.Property(e => e.Id)
                .ValueGeneratedNever()
                .HasColumnName("id");
            entity.Property(e => e.AccessFailedCount).HasColumnName("access_failed_count");
            entity.Property(e => e.Clave)
                .HasMaxLength(500)
                .HasColumnName("clave");
            entity.Property(e => e.ConcurrencyStamp)
                .HasColumnType("character varying")
                .HasColumnName("concurrency_stamp");
            entity.Property(e => e.CreadorDesc)
                .HasMaxLength(50)
                .HasColumnName("creador_desc");
            entity.Property(e => e.CreadorFecha)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnName("creador_fecha");
            entity.Property(e => e.CreadorId).HasColumnName("creador_id");
            entity.Property(e => e.Email)
                .HasMaxLength(50)
                .HasColumnName("email");
            entity.Property(e => e.EmailConfirmed).HasColumnName("email_confirmed");
            entity.Property(e => e.EmailNormalizado)
                .HasMaxLength(50)
                .HasColumnName("email_normalizado");
            entity.Property(e => e.FechaContrasenia)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnName("fecha_contrasenia");
            entity.Property(e => e.LockoutEnabled).HasColumnName("lockout_enabled");
            entity.Property(e => e.LockoutEnd).HasColumnName("lockout_end");
            entity.Property(e => e.ModificadorDesc)
                .HasMaxLength(50)
                .HasColumnName("modificador_desc");
            entity.Property(e => e.ModificadorFecha).HasColumnName("modificador_fecha");
            entity.Property(e => e.ModificadorId).HasColumnName("modificador_id");
            entity.Property(e => e.OrganizacionId).HasColumnName("organizacion_id");
            entity.Property(e => e.PasswordHash)
                .HasColumnType("character varying")
                .HasColumnName("password_hash ");
            entity.Property(e => e.PersonaNaturalId).HasColumnName("persona_natural_id");
            entity.Property(e => e.PhoneNumber)
                .HasColumnType("character varying")
                .HasColumnName("phone_number");
            entity.Property(e => e.PhoneNumberConfirmed).HasColumnName("phone_number_confirmed");
            entity.Property(e => e.RecoveryKey)
                .HasMaxLength(10)
                .HasColumnName("recovery_key");
            entity.Property(e => e.RecoveryKeyEnd).HasColumnName("recovery_key_end");
            entity.Property(e => e.SecurityStamp)
                .HasColumnType("character varying")
                .HasColumnName("security_stamp");
            entity.Property(e => e.TwoFactorEnabled).HasColumnName("two_factor_enabled");
            entity.Property(e => e.UserName)
                .HasColumnType("character varying")
                .HasColumnName("user_name");
            entity.Property(e => e.UserNameNormalizado)
                .HasMaxLength(100)
                .HasColumnName("user_name_normalizado");

            entity.HasOne(d => d.Organizacion).WithMany(p => p.SisUsuarios)
                .HasForeignKey(d => d.OrganizacionId)
                .HasConstraintName("fk_sis_usuario_per_empresa_id");

            entity.HasOne(d => d.PersonaNatural).WithMany(p => p.SisUsuarios)
                .HasForeignKey(d => d.PersonaNaturalId)
                .HasConstraintName("fk_sis_usuario_per_usuario_id");
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
