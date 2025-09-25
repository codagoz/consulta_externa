using Cesi.ConsultaMedica.DataBase.Model;
using Sina.App.Historia.Clinica.Business.EvolucionClinica;
using Sina.App.Share.Model.Ventas;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Sina.App.Historia.Clinica.Business.Ventas
{
    public class CompraVentasBL
    {
        private readonly ConsultaMedicaContext _dbConection;
        public CompraVentasBL(ConsultaMedicaContext dbConection)
        {
            this._dbConection = dbConection;
        }

        static public CompraVentasBL Create(ConsultaMedicaContext dbConection)
        {
            return new CompraVentasBL(dbConection);
        }

        #region METODOS CUD
        public bool SaveCompraVentaDesdeEvolucion(CompraVentaEditM pCompraVenta) 
        {
            using (var db = this._dbConection) 
            {
                try 
                {
                    CvOrdenCompraVentum newCompraVenta = new CvOrdenCompraVentum() 
                    {
                        Codigo=pCompraVenta.CodigoCv,
                        EsCompra=pCompraVenta.EsCompra,
                        FechaDoc=pCompraVenta.FechaDoc,
                        ProveedorId=pCompraVenta.PersonaRecibeVendeId,
                    };

                    foreach (var item in pCompraVenta.Detalle) 
                    {
                        CvOrdenCompraVentaDet newItem = new()
                        {
                            ProductoServicioId=item.ProductoServicioId,
                            PrecioCompraVenta=item.PrecioCompra,
                            PrecioVenta=item.PrecioVenta,
                            Observaciones=item.Observaciones,
                        };
                        newCompraVenta.CvOrdenCompraVentaDets.Add(newItem);
                    }
                    db.CvOrdenCompraVenta.Add(newCompraVenta);
                    db.SaveChanges();
                    return true;
                }catch (Exception ex) 
                {
                    return false;
                }
            }
        }
        #endregion FIN METODOS CUD
    }
}
