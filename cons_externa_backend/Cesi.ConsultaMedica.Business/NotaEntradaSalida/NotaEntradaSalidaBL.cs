using Microsoft.EntityFrameworkCore;
using Cesi.ConsultaMedica.DataBase.Model;
using Sina.App.Share.Model.EvolucionClinica;
using Cesi.Afiliacion.Share.Tokens;
using Sina.App.Historia.Clinica.Business.Ventas;
using Sina.App.Share.Model.Ventas;
using Sina.App.Share.Types.Farmacia;
using System.Linq;
using Cesi.Common.Shared.Model.Response;

namespace Sina.App.Historia.Clinica.Business.NotaEntradaSalida
{
    public class NotaEntradaSalidaBL
    {
        private readonly ConsultaMedicaContext _dbConection;
        public NotaEntradaSalidaBL(ConsultaMedicaContext dbConection)
        {
            this._dbConection = dbConection;
        }

        static public NotaEntradaSalidaBL Create(ConsultaMedicaContext dbConection)
        {
            return new NotaEntradaSalidaBL(dbConection);
        }

        #region METODOS GET

        public CompraVentaM? GetRecetaByEvolucionId(Guid evolucionId)
        {
            var recetas = this._dbConection.AlmEntradaSalida.Include(det => det.AlmEntradaSalidaDets).Where(c => c.Id == evolucionId).Select(c => new CompraVentaM() {
                Id = c.Id,
                FechaDoc=c.FechaDoc,
                FechaReg = c.CreadorFecha,
                TipoDesc = c.Tipo.Nombre,
                TipoId= c.TipoId,
                PersonaTranscritaDesc = "No hay transcipcion",
                Observaciones = "Si hubiera, pero no hay",
                ProveedorDesc = c.ProveedorDesc,
                Detalle = c.AlmEntradaSalidaDets.Select(det => new CompraVentaDetM()
                {
                    Id = det.Id,
                    Cantidad = 1.2M,
                    Codigo = det.ProductoServicio.Codigo,
                    ProductoId = det.ProductoServicioId,
                    ProductoDesc = det.ProductoServicio.Nombre,
                    Observaciones = "Alguna observacion",
                    PrecioCompra = 10.20M,
                    PrecioVenta=15.20M
                }).ToList(),
            }).FirstOrDefault();
             //var gui = Guid.NewGuid().ToString();
            return recetas;

        }

        public async Task<CompraVentaEditM> saveSalesBuy(CompraVentaEditM pConsulta, Guid usuarioId)
        {
            using (var transaction = _dbConection.Database.BeginTransaction())
            using (var db = _dbConection)
            {
                try
                {
                    Guid vReceptorReg = new("3adb39d3-2102-4343-9184-37e3be8c2438");
                    //var usuaruioDB = db.SisUsuarios.Where(u => u.Id == usuarioId).Select(u => new { Id = u.Id, UserName = u.UserName, OrganizacionId = u.OrganizacionId }).FirstOrDefault();
                    //if (usuaruioDB == null)
                    //{
                    //    return pConsulta;
                    //}
                    //crear la venta
                    CompraVentaEditM newObjVenta = new()
                    {
                        Codigo = "CMVE-" + DateTime.Now.ToString("ddMMyyyyHHmmss"), //generar el codigo
                        EsCompra = false, //Aqui tien eque ser false porque es una venta
                        //PersonaRecibeVendeId = pConsulta.PersonaRecibeVendeId,
                        //HojaEvolucionId = newConsulta.Id,
                        ProveedorId = ProveedorInstitucionalTks.SeguroUniversitario, //aquí poner el proveedor como el seguro que esta en la tabla per_persona
                        ReceptorId = vReceptorReg,
                        TipoId = AreaTrabajoInstitucionalTks.Medicina, //aqui  es para decir en que area es la venta, en este caso sera medica
                        FechaDoc = DateTime.Now
                    };

                    //Cargamos detalles
                    List<CompraVentaDetalleInputType> detalles = [];

                    //DETALLE DE LA VENTA PARA LA CONSULTA
                    CompraVentaDetalleInputType detalle = new CompraVentaDetalleInputType()
                    {
                        //Observaciones = $"Consula {pConsulta.PersonaRecibeVendeId}",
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

        public async Task<MessageInfo<CompraVentaConsultorioM>> saveMedicalAppointment(CompraVentaConsultorioM pConsulta, Guid usuarioId,string userName)
        {
            using (var transaction = _dbConection.Database.BeginTransaction())
            using (var db = _dbConection)
            {
                MessageInfo<CompraVentaConsultorioM> msgInfo = new MessageInfo<CompraVentaConsultorioM>
                {
                    DataResult = null,
                    Msg = "Error.",
                    MsgType = MessageInfo<CompraVentaConsultorioM>.ERROR,
                };
                try
                {
                    PerEntidad? proveedorDb = await db.PerEntidads.FindAsync(ProveedorInstitucionalTks.SeguroUniversitario);
                    if (proveedorDb == null)
                    {
                        msgInfo.Msg = "Debe haber un proveedor del producto/servicio.";
                    }
                    PerPersonaNatural? receptorDb = await db.PerPersonaNaturals.Include(ent => ent.Entidad)
                                                                              .Where(pers => pers.Id == pConsulta.ReceptorId)
                                                                              .FirstOrDefaultAsync();
                    if (receptorDb == null)
                    {
                        msgInfo.Msg = "Debe haber un receptor del producto/servicio.";
                    }
                    //Crear la venta
                    CvOrdenCompraVentum newObjVenta = new()
                    {
                        Id = Guid.NewGuid(),
                        Codigo = "CMVE-" + DateTime.Now.ToString("ddMMyyyyHHmmss"), //generar el codigo
                        EsCompra = false, //Aqui tien eque ser false porque es una venta
                        ProveedorId = proveedorDb.Id, //aquí poner el proveedor como el seguro que esta en la tabla per_persona
                        ProveedorDesc=proveedorDb.Nombre,
                        ReceptorId = receptorDb.EntidadId,
                        ReceptorDesc = receptorDb.Entidad.Descripcion,
                        FechaDoc =DateTime.Now,
                        AlmacenId = usuarioId,
                        EstadoId = OrdenCompraEstadoTks.PendienteDeConfirmacion,
                        CreadorId = usuarioId,
                        CreadorDesc=userName, 
                        CreadorFecha=DateTime.Now
                    };
                    //

                    //Cargamos detalles
                    List<CvOrdenCompraVentaDet> detalles = [];
                    detalles.AddRange(collection: from CompraVentaConsultorioDetM venServ in pConsulta.DetalleList//DETALLE DE LA VENTA PARA LA CONSULTA
                                      let detalle = new CvOrdenCompraVentaDet()
                                      {
                                          Id=Guid.NewGuid(),
                                          ProductoServicioId = venServ.ProductoServicioId,
                                          PrecioCompraVenta = 30.0M,
                                          PrecioVenta = 40.0M,
                                      }
                                      select detalle);
                    newObjVenta.CvOrdenCompraVentaDets = detalles;
                    await db.CvOrdenCompraVenta.AddAsync(newObjVenta);
                    await db.SaveChangesAsync();
                    transaction.Commit();
                }
                catch (Exception ex)
                {
                    transaction.Rollback();
                    msgInfo.Msg = ex.Message;
                    return msgInfo;
                }
                msgInfo.Msg = "Debe haber un receptor del producto/servicio.";
                return msgInfo;
            }
        }

        #endregion FIN METODOS GET
    }
}
