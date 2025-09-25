using Cesi.ConsultaMedica.DataBase.Model;
using Codagoz.Common.Response;
using Sina.App.Share.Model.Agenda;

namespace Sina.App.Historia.Clinica.Business.Agenda
{
    public class AgendaReservaBL
    {
        private readonly ConsultaMedicaContext _dbConection;

        public AgendaReservaBL(ConsultaMedicaContext dbConection)
        {
            this._dbConection = dbConection;
        }

        static public AgendaReservaBL Create(ConsultaMedicaContext dbConection) 
        {
            return new AgendaReservaBL(dbConection);
        }

        #region EMPIEZA METODOS GET
        /// <summary>
        /// Metodo que trae todos las personas que tiene ficha para fecha actual, debería ser get by sucursal
        /// </summary>
        /// <returns></returns>
        public async Task<ResponseM<List<AgendaReservaM>>> GetAgendaReserva()
        {
            ResponseM<List<AgendaReservaM>> resp = new ResponseM<List<AgendaReservaM>>(ResponseM<List<AgendaReservaM>>.INF_MSG, new List<AgendaReservaM>());
            // using (var db = this._dbConection)
            //using (var conex = new Npgsql.NpgsqlConnection(this._dbConection.GetConexion()))
            //using (var conex = "")
            //{
                //var conex = null;
                //conex.Open();
                try
                {

                    var clasificador = this._dbConection.SisClasificadors.ToList();
                    //using (var cmd = new Npgsql.NpgsqlCommand("CALL assi_fn_get_agenda_reserva(@fecha,@estados_id)", conex))
                    //{
                    //    cmd.CommandType = CommandType.StoredProcedure;
                    //    cmd.Parameters.AddWithValue("@fecha", NpgsqlTypes.NpgsqlDbType.Date, DateTime.Today);
                    //    cmd.Parameters.AddWithValue("@estados_id", NpgsqlTypes.NpgsqlDbType.Array | NpgsqlTypes.NpgsqlDbType.Integer,
                    //            new Int64[] { 10000 }); //usarlo cuando se necesita



                        var response = new List<AgendaReservaM>();
                        //using (var reader = await cmd.ExecuteReaderAsync())
                        //{
                            //while (await reader.ReadAsync())
                            //{

                            //   // var diagnosticoCie = reader.GetFieldValue<Guid[]>(9);
                            //    response.Add(new AgendaReservaM()
                            //    {
                            //        Id = (Guid)reader["id"],
                            //        FechaReserva = reader.GetDateTime("fecha_reserva"),
                            //        NroTurno = reader.GetInt32("nro_turno"),
                            //        ReservadorId = (Guid)reader["reservador_id"],
                            //        ReservadorDesc = reader.GetString("reservador_desc")

                            //    }); ;
                            //}
                        //}



                        resp.Data = response;
                        resp.Message = "Datos optenidos correctamente";
                        resp.Message = "Datos encontrado correctamente";

                    //}
                }
                catch (Exception ex)
                {
                    resp.Message = ex.Message;
                    Console.WriteLine("error" + ex.Message);

                }
                //finally
                //{
                //    conex.Close();
                //}


            //}
            //return await Task.FromResult(resp);
            return null;
        }

        
        #endregion FIN DE METODOS GET
    }
}
