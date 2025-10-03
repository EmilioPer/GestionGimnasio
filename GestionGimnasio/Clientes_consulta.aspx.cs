using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GestionGimnasio
{
    public partial class Clientes_consulta : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            this.SqlDataSource1.DataSourceMode = SqlDataSourceMode.DataReader;
            SqlDataReader cliente;

            cliente= (SqlDataReader)SqlDataSource1.Select(DataSourceSelectArguments.Empty);
            if (string.IsNullOrWhiteSpace(TextBox1.Text))
            {
                Label1.Text = "Debe ingresar Dni para la busqueda.";
                return;
            }
            if (!System.Text.RegularExpressions.Regex.IsMatch(TextBox1.Text, @"^\d+$"))
            {
                Label1.Text = "El DNI debe contener solo números";
                return;
            }
            if (cliente.Read()) {

                this.Label1.Text = "DNI:"     + cliente[0] + "<br>" +
                                    "Nombre:"    + cliente[1] + "<br>" +
                                    "Apellido:"   + cliente[2] + "<br>" +
                                    "Telefono:"   + cliente[3] + "<br>" +
                                    "Direccion:"  + cliente[4] + "<br>" +
                                    "Plan Contratado:"   + cliente[5];

            }
            else 
               
             this.Label1.Text = "No se encontro ningun cliente con ese numero";
        }
    }
}