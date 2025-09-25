using Cesi.Common.Shared.Utils;
using Cesi.ConsultaMedica.Business.Model;
using Cesi.ConsultaMedica.DataBase.Model;
using Sina.App.Historia.Clinica.Business.Ventas;
using Sina.App.Share.Model.Persona;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Cesi.ConsultaMedica.Business.Ventas
{
    internal class ProductoServiciosBL
    {
        private readonly ConsultaMedicaContext _dbConection;
        public ProductoServiciosBL(ConsultaMedicaContext dbConection)
        {
            this._dbConection = dbConection;
        }

        static public ProductoServiciosBL Create(ConsultaMedicaContext dbConection)
        {
            return new ProductoServiciosBL(dbConection);
        }
        public IEnumerable<AlmProductoServicio> SeachPersonByParam(int limit, string param, Guid pEmpConfig)
        {
            //     var nombreFiltro = ConverterString.paramFiltro(param)
            //.Select(filtro => "%" + filtro.ToLowerInvariant() + "%")
            //.ToArray();

            //param = param.ToLowerInvariant();
            //return _dbConection.Personas
            //    .Where(afi =>
            //        afi.Entidad.NombreCompleto.Contains(param) && afi.Entidad.EmpresaConfId == pEmpConfig).Take(10);


            //return _dbConection.Personas
            //   .Where(afi => nombreFiltro.All(filtro =>
            //       afi.Entidad.NombreCompleto.Contains(filtro)) && afi.Entidad.EmpresaConfId == pEmpConfig).Take(10);

            var nombreFiltro = ConverterString.paramFiltro(param);

            return _dbConection.AlmProductoServicios.Where(prodServ => nombreFiltro.All(filtro => prodServ.Nombre.Contains(filtro))).ToList();

            //    return _dbConection.Personas
            //        .Where(afi => nombreFiltro.All(filtro => afi.Entidad.NombreCompleto.Contains(filtro)) // Contains dentro de Any
            //&& afi.Entidad.EmpresaConfId == pEmpConfig);
        }
    }
}
