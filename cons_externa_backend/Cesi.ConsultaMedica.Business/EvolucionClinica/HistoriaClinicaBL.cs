using Cesi.Afiliacion.Share.Tokens;
using Cesi.Common.Shared.Model.Response;
using Cesi.Common.Shared.Tokens.EvolucionClinica;
using Cesi.Common.Shared.Tokens;
using Cesi.ConsultaMedica.Business.Model.EvolucionClinica;
using Cesi.ConsultaMedica.Business.Types.Consultas;
using Cesi.ConsultaMedica.DataBase.Model;
using Codagoz.Common.Response;
using Microsoft.EntityFrameworkCore;
using Newtonsoft.Json;
using Newtonsoft.Json.Serialization;
using Sina.App.Historia.Clinica.Business.Ventas;
using Sina.App.Share.Model.EvolucionClinica;
using Sina.App.Share.Model.Ventas;
using Sina.App.Share.Types.Farmacia;
using System.Data;
using System.Linq;
using System.Text.Json;

namespace Sina.App.Historia.Clinica.Business.EvolucionClinica
{
    public class HistoriaClinicaBL
    {
        private readonly ConsultaMedicaContext _dbConection;
        public HistoriaClinicaBL(ConsultaMedicaContext dbConection)
        {
            this._dbConection = dbConection;
        }

        static public HistoriaClinicaBL Create(ConsultaMedicaContext dbConection)
        {
            return new HistoriaClinicaBL(dbConection);
        }


        #region METODOS GET

        //public async Task<ResponseM<List<HistoriaClinicaM>>> GetHistoriaClinicaV2(string param, Guid pacienteId)

        //{
        //    ResponseM<List<HistoriaClinicaM>> resp = new ResponseM<List<HistoriaClinicaM>>(ResponseM<List<HistoriaClinicaM>>.INF_MSG, new List<HistoriaClinicaM>());
        //    // using (var db = this._dbConection)
        //    //using (var conex = new Npgsql.NpgsqlConnection(this._dbConection.GetConexion()))
        //    //{
        //        //conex.Open();
        //        try
        //        {

        //            // var clasificador = this._dbConection.SisClasificadors.ToList();
        //            //using (var cmd = new Npgsql.NpgsqlCommand("assi_fn_get_historia_clinica_by_persona_id", conex))
        //            //{
        //                cmd.CommandType = CommandType.StoredProcedure;
        //                cmd.Parameters.AddWithValue("@param_text", NpgsqlTypes.NpgsqlDbType.Varchar, param);
        //                cmd.Parameters.AddWithValue("@tipo_evolucion", NpgsqlTypes.NpgsqlDbType.Bigint, TipoMedEvolucionClinicaTks.Consulta);
        //                cmd.Parameters.AddWithValue("@paciente_id", NpgsqlTypes.NpgsqlDbType.Bigint, pacienteId);
        //                cmd.Parameters.AddWithValue("@tamanio", NpgsqlTypes.NpgsqlDbType.Integer, 100);
        //                cmd.Parameters.AddWithValue("@desde", NpgsqlTypes.NpgsqlDbType.Integer, 0);


        //                var response = new List<HistoriaClinicaM>();
        //                using (var reader = await cmd.ExecuteReaderAsync())
        //                {
        //                    while (await reader.ReadAsync())
        //                    {

        //                        var diagnosticoCie = reader.GetFieldValue<Guid[]>(9);
        //                        response.Add(new HistoriaClinicaM()
        //                        {
        //                            Id = (Guid)reader["id"],
        //                            ConsultaMedica = new ConsultaM()
        //                            {
        //                                Id = (Guid)reader["id"],
        //                                FechaConsulta = reader.GetDateTime("fecha_doc"),
        //                                Codigo = reader.IsDBNull(reader.GetOrdinal("codigo")) ? "" : reader["codigo"].ToString(),
        //                                DiagnosticoCie = diagnosticoCie == null ? new List<Guid>() : diagnosticoCie.ToList(),
        //                                DiagnosticoCiePrincipalId = (Guid)reader["diagnostico_cie_pincipal_id"],
        //                                PersonaId = (Guid)reader["persona_id"],
        //                                TipoRegistroId = (Guid)reader["tipo_registro_id"],
        //                                TextoA = (string)reader["texto_a"],
        //                                TextoB = (string)reader["texto_b"],
        //                                TextoC = (string)reader["texto_c"],
        //                                TextoD = (string)reader["texto_d"]
        //                            },


        //                        }); ;
        //                    }
        //                }

        //                NotaEntradaSalidaBL notaEntradaSalida = NotaEntradaSalidaBL.Create(_dbConection);
        //                foreach (var item in response)
        //                {
        //                    List<CompraVentaM> farmacias = new List<CompraVentaM>();
        //                    List<CompraVentaM> laboratorios = new List<CompraVentaM>();
        //                    List<BajaMedicaM> bajasMedicas = new List<BajaMedicaM>();

        //                    var hijos = _dbConection.MedEvolucionClinicas.Where(c => c.PadreId == item.ConsultaMedica.Id).ToList();
        //                    foreach (var evolucionClinica in hijos)
        //                    {
        //                        if (evolucionClinica?.TipoRegistroId == TipoMedEvolucionClinicaTks.Consulta)
        //                        {
        //                            break;
        //                        }
        //                        else if (evolucionClinica?.TipoRegistroId == TipoMedEvolucionClinicaTks.BajaMedica)
        //                        {
        //                            break;
        //                        }
        //                        else if (evolucionClinica?.TipoRegistroId == TipoMedEvolucionClinicaTks.Farmacia)
        //                        {
        //                            var farmacia = notaEntradaSalida.GetRecetaByEvolucionId(evolucionClinica.Id);
        //                            if (farmacia != null)
        //                            {
        //                                farmacias.Add(farmacia);
        //                            }
        //                        }
        //                        item.BajasMedicas = bajasMedicas;
        //                        item.Recetas = farmacias;
        //                    }


        //                    resp.Data = response;
        //                    resp.Message = "Datos encontrado correctamente";

        //                }
        //            //}
        //        //catch (Exception ex)
        //        //{
        //        //    resp.Message = ex.Message;
        //        //    Console.WriteLine("error" + ex.Message);

        //        //}
        //        //finally
        //        //{
        //        //    conex.Close();
        //        //}


        //    //}
        //    return await Task.FromResult(resp);
        //}



        //private BajaMedicaM? getBajaMedica(Guid evolucionId) 
        //{
        //    var bajaMedica = this._dbConection.MedBajaMedicas.Where(c => c.EvolucionClinicaId == evolucionId).Select(e => new BajaMedicaM() { 
        //    Id=e.Id,
        //    FechaFinBaja=e.FechaFin,
        //    FechaInicioTrabajo=e.FechaInicio,
        //    FechaRetorno=e.FechaRetorno,
        //    TipoBajaDesc=e.TipoBaja.Nombre,
        //    }).FirstOrDefault();
        //    return bajaMedica;
        //}
        #endregion FIN METODOS GET

        #region METODOS SAVE
        public async Task<MessageInfo<ConsultaM>> RegistrarConsulta(ConsultaM pConsulta, Guid usuarioId)
        {
            var resp = new MessageInfo<ConsultaM>
            {
                DataResult = null,
                Msg = "Error.",
                MsgType = MessageInfo<ConsultaM>.ERROR,
            };

            try
            {
                using (var db = _dbConection)
                {
                    var usuarioDB = await db.SisUsuarios
                        .Where(u => u.Id == usuarioId)
                        .Select(u => new { u.Id, u.UserName, u.OrganizacionId }) // Select only needed properties
                        .FirstOrDefaultAsync();

                    if (usuarioDB == null)
                    {
                        resp.Msg = "Usuario no encontrado, consulte al administrador";
                        resp.MsgType = ResponseM<ConsultaEditM>.ERROR_MSG; // Consider using a dedicated enum for Message Types
                        return resp;
                    }

                    var jsonSerializerSettings = new JsonSerializerSettings { ContractResolver = new CamelCasePropertyNamesContractResolver() };

                    MedHistoriaClinica newConsulta;
                    bool isNew = pConsulta.Id == null || pConsulta.Id==Guid.Empty;

                    if (isNew)
                    {
                        newConsulta = new MedHistoriaClinica
                        {
                            Id = Guid.NewGuid(),
                            Codigo = pConsulta.Codigo,
                            FechaDoc = DateTime.UtcNow,
                            PacienteId = pConsulta.PacienteId,
                            CreadorId = usuarioDB.Id,
                            CreadorDesc = usuarioDB.UserName,
                            CreadorFecha = DateTime.UtcNow
                        };
                        db.MedHistoriaClinicas.Add(newConsulta);
                    }
                    else
                    {
                        newConsulta = await db.MedHistoriaClinicas.FindAsync(pConsulta.Id);
                        if (newConsulta == null)
                        {
                            resp.Msg = "No se ha encontrado el registro de consulta externa que pediste cambiar.";
                            resp.MsgType = ResponseM<ConsultaEditM>.ERROR_MSG;
                            return resp;
                        }
                    }
                    var pacienteBd=await db.PerPersonaNaturals.Include(pn=>pn.Entidad).Where(pn=>pn.Id== pConsulta.PacienteId).FirstOrDefaultAsync();
                    newConsulta.PacienteId = pacienteBd.Id;
                    newConsulta.PacienteDesc = pacienteBd?.Entidad.Descripcion;
                    newConsulta.Paciente = pacienteBd;
                    newConsulta.DatosEvolucion = JsonConvert.SerializeObject(pConsulta.DatosEvolucion, jsonSerializerSettings);
                    var tipoRegDb= await db.SisClasificadorDets.FindAsync(pConsulta.TipoRegistroId);
                    newConsulta.TipoRegistroId = tipoRegDb.Id;
                    newConsulta.TipoRegistroDesc = tipoRegDb.Nombre;
                    newConsulta.ModificadorId = usuarioDB.Id;
                    newConsulta.ModificadorDesc = usuarioDB.UserName;
                    newConsulta.ModificadorFecha = DateTime.UtcNow;


                    // Refactor DiagnosticoCie handling
                    await HandleDiagnosticoCies(db, newConsulta, pConsulta, usuarioDB);

                    await db.SaveChangesAsync();

                    pConsulta.CreadorDesc = usuarioDB.UserName;
                    pConsulta.CreadorId = newConsulta.CreadorId;
                    pConsulta.CreadorFecha = newConsulta.CreadorFecha;
                    pConsulta.Id = newConsulta.Id;

                    resp.DataResult = pConsulta;
                    resp.Msg = "Datos creado correctamente";
                    resp.MsgType = MessageInfo<string>.INFO; // Consistent type
                } // End of using block
            }
            catch (Exception ex)
            {
                resp.Msg = ex.Message; // Consider logging the full exception details
                resp.MsgType = ResponseM<ConsultaEditM>.ERROR_MSG;
            }

            return resp;
        }

        private async Task HandleDiagnosticoCies(ConsultaMedicaContext db, MedHistoriaClinica newConsulta, ConsultaM pConsulta, dynamic usuarioDB)
        {
            if (pConsulta.MedEvolucionClinicaDignosticoCies != null) // Check for null
            {
                if (newConsulta.Id != null) // Check if it's an update
                {
                    var existingDiagnosticos = await db.MedEvolucionClinicaDignosticoCies
                        .Where(ecdc => ecdc.MedEvolucionClinicaId == newConsulta.Id && ecdc.Activo)
                        .ToListAsync();
                    // Deactivate removed Diagnosticos
                    foreach (var existing in existingDiagnosticos)
                    {
                        existing.Activo = false;
                        existing.ModificadorId = usuarioDB.Id;
                        existing.ModificadorDesc = usuarioDB.UserName;
                        existing.ModificadorFecha = DateTime.UtcNow;
                    }
                }
                foreach (var item in pConsulta.MedEvolucionClinicaDignosticoCies)
                {
                    var diagCies = await db.MedDiagnosticoCies.FindAsync(item.MedDiagnosticoCieId);
                    if (diagCies != null)
                    {
                        db.MedEvolucionClinicaDignosticoCies.Add(new MedEvolucionClinicaDignosticoCie
                        {
                            Id = Guid.NewGuid(),
                            MedEvolucionClinica = newConsulta,
                            MedDiagnosticoCieId = diagCies.Id,
                            MedDiagnosticoCieDesc = diagCies.Descipcion,
                            Activo = true,
                            CreadorId = usuarioDB.Id,
                            CreadorDesc = usuarioDB.UserName,
                            CreadorFecha = DateTime.UtcNow,
                        });
                    }
                }

            }
        }
        /// <summary>
        /// Se registra la receta medica como orden de venta para que sea entregado en almacen de farmacia.
        /// </summary>
        /// <param name="pRecetaMedica"></param>
        /// <param name="usuarioId"></param>
        /// <returns></returns>
        public async Task<MessageInfo<RecetaMedicaM>> RegistrarRecetaMedica(RecetaMedicaM pRecetaMedica, Guid usuarioId)
        {
            var resp = new MessageInfo<RecetaMedicaM>
            {
                DataResult = null,
                Msg = "Error.",
                MsgType = MessageInfo<RecetaMedicaM>.ERROR, // Usar el tipo de mensaje correcto desde MessageInfo
            };

            try
            {
                using (var db = _dbConection)
                {
                    // Verificar y obtener usuario
                    var usuarioDB = await db.SisUsuarios
                        .Include(u => u.Organizacion)
                        .Include(uo => uo.Organizacion.Entidad)
                        .Where(u => u.Id == usuarioId)
                        .Select(u => new { u.Id, u.UserName, u.OrganizacionId, u.Organizacion.EntidadId, u.Organizacion.Entidad.Descripcion })
                        .FirstOrDefaultAsync();

                    if (usuarioDB == null)
                    {
                        resp.Msg = "Usuario no encontrado. Por favor, contacte al administrador.";
                        resp.MsgType = MessageInfo<RecetaMedicaM>.ERROR; // Usar el tipo de mensaje correcto desde MessageInfo
                        return resp;
                    }

                    // Verificar y obtener historial clínico
                    var histClinicaIdDB = await db.MedHistoriaClinicas
                        .Where(histCli => histCli.Id == pRecetaMedica.HistoriaClinicaId)
                        .Select(u => new { u.Id,u.AfiliadoId })
                        .FirstOrDefaultAsync();

                    if (histClinicaIdDB == null)
                    {
                        resp.Msg = "Historial clínico no encontrado. Por favor, verifique la información.";
                        resp.MsgType = MessageInfo<RecetaMedicaM>.ERROR; // Usar el tipo de mensaje correcto desde MessageInfo
                        return resp;
                    }

                    // Verificar y obtener paciente
                    var personaNatDB = await db.PerPersonaNaturals
                        .Where(u => u.Id == pRecetaMedica.PacienteId)
                        .Select(u => new { u.Id, u.Entidad.Descripcion, u.EntidadId })
                        .FirstOrDefaultAsync();

                    if (personaNatDB == null)
                    {
                        resp.Msg = "Paciente no encontrado. Por favor, verifique la información.";
                        resp.MsgType = MessageInfo<RecetaMedicaM>.ERROR; // Usar el tipo de mensaje correcto desde MessageInfo
                        return resp;
                    }

                    // Determinar si es una nueva receta o una actualización
                    CvOrdenCompraVentum newRecetaMedica;
                    bool isNew = pRecetaMedica.Id == null || pRecetaMedica.Id == Guid.Empty;

                    if (isNew)
                    {
                        newRecetaMedica = new CvOrdenCompraVentum
                        {
                            Id = Guid.NewGuid(),
                            Codigo = pRecetaMedica.Codigo,
                            FechaDoc = DateTime.UtcNow,
                            EsCompra = false,
                            ProveedorId = usuarioDB.EntidadId,
                            ProveedorDesc = usuarioDB.Descripcion,
                            ReceptorId = personaNatDB.Id,
                            ReceptorDesc = personaNatDB.Descripcion,
                            CreadorId = usuarioDB.Id,
                            CreadorDesc = usuarioDB.UserName,
                            CreadorFecha = DateTime.UtcNow,
                            OrigenId = histClinicaIdDB.Id,
                            OrigenTipoId = ClasificadorTablasTks.HistoriaClinica,
                            AfiliadoId = histClinicaIdDB.AfiliadoId,
                        };
                        db.CvOrdenCompraVenta.Add(newRecetaMedica);
                    }
                    else
                    {
                        newRecetaMedica = await db.CvOrdenCompraVenta.FindAsync(pRecetaMedica.Id);
                        if (newRecetaMedica == null)
                        {
                            resp.Msg = "No se encontró la receta médica que desea actualizar.";
                            resp.MsgType = MessageInfo<RecetaMedicaM>.ERROR; 
                            return resp;
                        }
                    }

                    // Verificar y obtener tipo de receta
                    var etiquetaMedRecetaDb = await db.GenEtiqueta
                        .Where(cd => cd.Id == pRecetaMedica.TipoId && cd.OrigenTipoId == RecetaMedicaTipoTks.Id)
                        .FirstOrDefaultAsync();

                    if (etiquetaMedRecetaDb == null)
                    {
                        resp.Msg = "Tipo de receta médica no encontrado. Por favor, verifique la información.";
                        resp.MsgType = MessageInfo<RecetaMedicaM>.ERROR; 
                        return resp;
                    }
                    //Borramos etiquetas si es que la receta tendria alguna asociada.
                    // Agregar etiqueta.
                    CvOrdenCompraVentaEtiquetum cvOrdenCompraEtiqueta = new CvOrdenCompraVentaEtiquetum() { 
                        OrdenCompraVenta=newRecetaMedica,
                        EtiquetaId=etiquetaMedRecetaDb.Id,
                        EtiquetaDesc=etiquetaMedRecetaDb.Nombre,
                        CreadorId = newRecetaMedica.CreadorId,
                        CreadorDesc = usuarioDB.UserName,
                        CreadorFecha = newRecetaMedica.CreadorFecha
                    };
                    db.CvOrdenCompraVentaEtiqueta.Add(cvOrdenCompraEtiqueta);

                    // Actualizar propiedades de la receta médica
                    //newRecetaMedica.TipoId = etiquetaMedRecetaDb.Id;
                    //newRecetaMedica.TipoDesc = etiquetaMedRecetaDb.Nombre;
                    newRecetaMedica.ModificadorId = usuarioDB.Id;
                    newRecetaMedica.ModificadorDesc = usuarioDB.UserName;
                    newRecetaMedica.ModificadorFecha = DateTime.UtcNow;


                    // Refactor DetalleReceta handling
                    await HandleRecetaDetalle(db, newRecetaMedica, pRecetaMedica, usuarioDB);
                    await db.SaveChangesAsync();

                    // Actualizar pRecetaMedica con los datos de la base de datos (esto es opcional, depende de si quieres reflejar los cambios generados por la BD en el objeto de entrada)
                    pRecetaMedica.CreadorDesc = usuarioDB.UserName; // Mantener si se desea retornar estos datos
                    pRecetaMedica.CreadorId = newRecetaMedica.CreadorId; // Mantener si se desea retornar estos datos
                    pRecetaMedica.CreadorFecha = newRecetaMedica.CreadorFecha; // Mantener si se desea retornar estos datos
                    pRecetaMedica.Id = newRecetaMedica.Id; // Mantener si se desea retornar el ID generado

                    resp.DataResult = pRecetaMedica;
                    resp.Msg = "Receta médica registrada correctamente."; // Mensaje más claro
                    resp.MsgType = MessageInfo<string>.INFO; // Usar el tipo de mensaje INFO para éxito, aunque aquí deberías usar MessageInfo<RecetaMedicaM>.INFO si es que existe. Si no, MessageInfo<string>.INFO está bien si solo el MsgType es lo importante.
                }
            }
            catch (Exception ex)
            {
                resp.Msg = "Ocurrió un error al registrar la receta médica. Consulte con el administrador."; // Mensaje genérico para el usuario final
                resp.MsgType = MessageInfo<RecetaMedicaM>.ERROR;
                // **Recomendación importante:** Loggear el error completo para depuración.
                // _logger.LogError(ex, "Error al registrar receta médica"); // Ejemplo si tienes un logger disponible
            }

            return resp;
        }


        private async Task HandleRecetaDetalle(ConsultaMedicaContext db, CvOrdenCompraVentum newRecetaMedica, RecetaMedicaM pConsulta, dynamic usuarioDB)
        {
            if (pConsulta.DetalleList == null) return; // Salir si la lista es null

            if (newRecetaMedica.Id == null || newRecetaMedica.Id == Guid.Empty) // Es una actualización
            {
                var diagnosticosCieIdsEnviados = pConsulta.DetalleList.Select(d => d.ProductoId).ToList();

                // 1. Desactivar diagnósticos existentes que NO están en la lista enviada
                var ordenCompraDetParaDesactivar = await db.CvOrdenCompraVentaDets
                    .Where(ecdc => ecdc.CvOrdenCompraVentaId == newRecetaMedica.Id &&
                                   ecdc.Activo==true &&
                                   !diagnosticosCieIdsEnviados.Contains(ecdc.ProductoServicioId))
                    .ToListAsync();

                foreach (var ordenCompraDet in ordenCompraDetParaDesactivar)
                {
                    ordenCompraDet.Activo = false;
                    ordenCompraDet.ModificadorId = usuarioDB.Id;
                    ordenCompraDet.ModificadorDesc = usuarioDB.UserName;
                    ordenCompraDet.ModificadorFecha = DateTime.UtcNow;
                }

                // 2 y 3. Crear nuevos diagnósticos (incluyendo reactivaciones históricas)
                var ordenCompraVentCieIds = await db.CvOrdenCompraVentaDets
                    .Where(ecdc => ecdc.CvOrdenCompraVentaId == newRecetaMedica.Id)
                    .Select(ecdc => ecdc.ProductoServicioId)
                    .ToListAsync();
                var diagnosticosCieIdsExistentesSet = new HashSet<Guid>(ordenCompraVentCieIds); // Para búsqueda rápida

                var ordenCompDetCieParaCrear = await db.CvOrdenCompraVentaDets
                    .Where(dc => pConsulta.DetalleList.Select(d => d.ProductoId).Contains(dc.Id))
                    .ToListAsync();
                var diagnosticosCieLookup = ordenCompDetCieParaCrear.ToDictionary(dc => dc.Id, dc => dc.ProductoServicioDesc); // Lookup para evitar N+1 queries


                foreach (var item in pConsulta.DetalleList)
                {
                    if (diagnosticosCieLookup.ContainsKey(item.ProductoId)) // Asegurarse que el MedDiagnosticoCie existe
                    {
                        db.CvOrdenCompraVentaDets.Add(new CvOrdenCompraVentaDet
                        {
                            Id = Guid.NewGuid(),
                            CvOrdenCompraVentaId = newRecetaMedica.Id, // Usar Value porque ya verificamos HasValue
                            ProductoServicioId = item.ProductoId,
                            ProductoServicioDesc = diagnosticosCieLookup[item.ProductoId], // Usar el lookup
                            ProductoServicioCodigo= diagnosticosCieLookup[item.ProductoId],
                            Activo = true,
                            CreadorId = usuarioDB.Id,
                            CreadorDesc = usuarioDB.UserName,
                            CreadorFecha = DateTime.UtcNow,
                        });
                    }
                    // Si el MedDiagnosticoCieId no se encuentra en diagnosticosCieLookup,
                    // podrías considerar loggear o manejar el error, dependiendo de tu lógica.
                }
            }
            else // Es una nueva consulta (newConsulta.Id es null)
            {
                // Simplemente crear todos los diagnósticos como nuevos
                var diagnosticosCieParaCrear = await db.CvOrdenCompraVentaDets
                    .Where(dc => pConsulta.DetalleList.Select(d => d.ProductoId).Contains(dc.Id))
                    .ToListAsync();
                var diagnosticosCieLookup = diagnosticosCieParaCrear.ToDictionary(dc => dc.Id, dc => dc.ProductoServicioDesc);

                foreach (var item in pConsulta.DetalleList)
                {
                    if (diagnosticosCieLookup.ContainsKey(item.ProductoId))
                    {
                        db.CvOrdenCompraVentaDets.Add(new CvOrdenCompraVentaDet
                        {
                            Id = Guid.NewGuid(),
                            CvOrdenCompraVenta = newRecetaMedica, // Asignar la entidad completa para nuevas consultas
                            ProductoServicioId = item.ProductoId,
                            ProductoServicioDesc = diagnosticosCieLookup[item.ProductoId],
                            Activo = true,
                            CreadorId = usuarioDB.Id,
                            CreadorDesc = usuarioDB.UserName,
                            CreadorFecha = DateTime.UtcNow,
                        });
                    }
                }
            }
        
        }


        public async Task<ConsultaInputType> RegistrarConsutlaV2(ConsultaInputType pConsulta, Guid usuarioId)
        {
            using (var transaction = _dbConection.Database.BeginTransaction())
            using (var db = _dbConection)
            {
                try
                {

                    var usuaruioDB = db.SisUsuarios.Where(u => u.Id == usuarioId).Select(u => new { Id = u.Id, UserName = u.UserName, OrganizacionId = u.OrganizacionId }).FirstOrDefault();
                    if (usuaruioDB == null)
                    {

                        return pConsulta;
                    }
                    //crear la venta
                    CompraVentaEditM newObjVenta = new CompraVentaEditM()
                    {
                        CodigoCv = "CMVE-" + DateTime.Now.ToString("ddMMyyyyHHmmss"), //generar el codigo
                        EsCompra = false, //Aqui tien eque ser false porque es una venta
                        //PersonaRecibeVendeId = pConsulta.PersonaRecibeVendeId,
                        //HojaEvolucionId = newConsulta.Id,
                        ProveedorId = ProveedorInstitucionalTks.SeguroUniversitario, //aquí poner el proveedor como el seguro que esta en la tabla per_persona
                        TipoId = AreaTrabajoInstitucionalTks.Medicina, //aqui  es para decir en que area es la venta, en este caso sera medica
                        Detalle = new List<CompraVentaDetalleEditM>()
                    };
                    List<CompraVentaDetalleInputType> detalles = new List<CompraVentaDetalleInputType>();

                    //DETALLE DE LA VENTA PARA LA CONSULTA
                    CompraVentaDetalleInputType detalle = new CompraVentaDetalleInputType()
                    {
                        Observaciones = $"Consula {pConsulta.PersonaId}",
                        PrecioCompra = 30.0M,
                        PrecioVenta = 40.0M,
                        //ProductoServicioId = item.ProductoServicioId,
                    };
                    detalles.Add(detalle);

                    //newObjVenta.Detalle = detalles;

                    CompraVentasBL cventaBl = CompraVentasBL.Create(db);
                    if (!cventaBl.SaveCompraVentaDesdeEvolucion(newObjVenta))
                    {
                        throw new Exception("No se puede guardar la receta");
                    }

                    //var dateUtc = pConsulta.FechaConsulta.ToUniversalTime();
                    MedHistoriaClinica newConsulta = new MedHistoriaClinica()
                    {
                        Codigo = pConsulta.Codigo,
                        FechaDoc = pConsulta.FechaConsulta.ToLocalTime(),
                        DatosEvolucion = pConsulta.datosEvolucion,
                        //falta el tipo de consulta
                        TipoRegistroId = pConsulta.TipoRegistroId, // Tipo Registro gen clasificador
                        DiagnosticoCie = pConsulta.DiagnosticoCie == null ? Array.Empty<Guid>().ToList() : pConsulta.DiagnosticoCie.ToList(),
                        PacienteId = pConsulta.PersonaId,
                        //CodigoVentaId=1, //aquí va el codigo de venta lo que significa que la veta se registra primero, va ser nulo
                        CreadorId = usuaruioDB.Id,
                        CreadorDesc = usuaruioDB.UserName,
                        CreadorFecha = DateTime.Now, //No acepta utc

                    };
                    db.MedHistoriaClinicas.Add(newConsulta);
                    //if (pConsulta.TipoRegistroId==TipoMedEvolucionClinicaTks.BajaMedica) 
                    //{

                    //}
                    await db.SaveChangesAsync();


                    transaction.Commit();


                }
                catch (Exception ex)
                {

                    transaction.Rollback();
                }
                return pConsulta;
            }
        }


        public async Task<CompraVentaInputType> RegistrarFarmacia(CompraVentaInputType pConsulta, Guid usuarioId)
        {
            using (var transaction = _dbConection.Database.BeginTransaction())
            using (var db = _dbConection)
            {
                try
                {
                    var usuaruioDB = db.SisUsuarios.Where(u => u.Id == usuarioId).Select(u => new { Id = u.Id, UserName = u.UserName, OrganizacionId = u.OrganizacionId }).FirstOrDefault();
                    if (usuaruioDB == null)
                    {

                        return pConsulta;
                    }
                    //var dateUtc = pConsulta.FechaConsulta.ToUniversalTime();
                    MedHistoriaClinica newConsulta = new MedHistoriaClinica()
                    {
                        Codigo = "FA-" + DateTime.Now.ToString("ddMMyyyyHHmmss"), //Generar automaticamente
                        FechaDoc = pConsulta.FechaDoc,
                        PadreId = pConsulta.HojaEvolucionId,
                        DatosEvolucion = pConsulta.datosEvolucion,
                        //falta el tipo de consulta
                        TipoRegistroId = EvolucionClinicaTipoMedTks.RecetaMedica, // Tipo Registro gen clasificador
                                                                                  // DiagnosticoCiePincipalId = pConsulta.diagnosticoCiePrincipalId,
                        DiagnosticoCie = Array.Empty<Guid>().ToList(),
                        PadrePath = Array.Empty<Guid>().ToList(),
                        PacienteId = pConsulta.PersonaRecibeVendeId,
                        //CodigoVentaId=1, //aquí va el codigo de venta lo que significa que la veta se registra primero, va ser nulo
                        CreadorId = usuaruioDB.Id,
                        CreadorDesc = usuaruioDB.UserName,
                        CreadorFecha = DateTime.UtcNow,

                    };
                    db.MedHistoriaClinicas.Add(newConsulta);
                    await db.SaveChangesAsync();
                    //crear la venta
                    CompraVentaEditM newObjVenta = new CompraVentaEditM()
                    {
                        CodigoCv = "VE-" + DateTime.Now.ToString("ddMMyyyyHHmmss"), //generar el codigo
                        EsCompra = false, //Aqui tien eque ser false porque es una venta
                        PersonaRecibeVendeId = pConsulta.PersonaRecibeVendeId,
                        HojaEvolucionId = newConsulta.Id,
                        ProveedorId = ProveedorInstitucionalTks.SeguroUniversitario, //aquí poner el proveedor como el seguro que esta en la tabla per_persona
                        TipoId = AreaTrabajoInstitucionalTks.Medicina, //aqui  es para decir en que area es la venta, en este caso sera medica
                        Detalle = new List<CompraVentaDetalleEditM>()
                    };
                    List<CompraVentaDetalleEditM> detalles = new List<CompraVentaDetalleEditM>();

                    foreach (var item in pConsulta.Detalle)
                    {
                        CompraVentaDetalleEditM detalle = new CompraVentaDetalleEditM()
                        {
                            Observaciones = item.Observaciones,
                            PrecioCompra = item.PrecioCompra,
                            PrecioVenta = item.PrecioVenta,
                            ProductoServicioId = item.ProductoServicioId,
                        };
                        detalles.Add(detalle);
                    }
                    newObjVenta.Detalle = detalles;

                    CompraVentasBL cventaBl = CompraVentasBL.Create(db);
                    if (!cventaBl.SaveCompraVentaDesdeEvolucion(newObjVenta))
                    {
                        throw new Exception("No se puede guardar la receta");
                    }

                    transaction.Commit();


                }
                catch (Exception ex)
                {

                    transaction.Rollback();
                }
                return pConsulta;
            }
        }


        public async Task<CompraVentaInputType> EsitarFarmacia(CompraVentaInputType pConsulta, Guid usuarioId)
        {
            using (var transaction = _dbConection.Database.BeginTransaction())
            using (var db = _dbConection)
            {


                try
                {

                    var usuaruioDB = db.SisUsuarios.Where(u => u.Id == usuarioId).Select(u => new { Id = u.Id, UserName = u.UserName, OrganizacionId = u.OrganizacionId }).FirstOrDefault();
                    if (usuaruioDB == null)
                    {

                        return pConsulta;
                    }
                    //var dateUtc = pConsulta.FechaConsulta.ToUniversalTime();

                    transaction.Commit();


                }
                catch (Exception ex)
                {

                    transaction.Rollback();
                }
                return pConsulta;
            }
        }




        #endregion
    }
}
