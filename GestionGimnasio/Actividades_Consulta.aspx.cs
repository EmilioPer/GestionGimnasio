using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GestionGimnasio
{
    public partial class Actividades_Consulta : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            this.SqlDataSource1.DataSourceMode = SqlDataSourceMode.DataReader;
            SqlDataReader actividad;

            actividad = (SqlDataReader)SqlDataSource1.Select(DataSourceSelectArguments.Empty);
            if (string.IsNullOrWhiteSpace(DropDownList1.Text))
            {
                Label1.Text = "Debe Seleccionar una Actividad";
                return;
            }
            if (actividad.Read())
            {

                this.Label1.Text =  "Nombre de Actividad:    " + actividad[1] + "<br>" +
                                    "Descripcion:   " + actividad[2] + "<br>" +
                                    "Dias:  " + actividad[3] + "<br>" +
                                    "Horario:   " + actividad[4] + "<br>" +
                                    "Plan asignado: " + actividad[5] + "<br>";
                                    

            }
        }
    }
}