using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GestionGimnasio
{
    public partial class Clientes_Modifica : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            this.SqlDataSource1.DataSourceMode = SqlDataSourceMode.DataReader;
            SqlDataReader cliente;

            cliente = (SqlDataReader)SqlDataSource1.Select(DataSourceSelectArguments.Empty);
            if (cliente.Read())
            {
                this.TextBox3.Text = cliente[1].ToString();
                this.TextBox4.Text = cliente[2].ToString();
                this.TextBox5.Text = cliente[3].ToString();
                this.TextBox6.Text = cliente[4].ToString();
                this.DropDownList1.SelectedValue = cliente[5].ToString();
            }
            else
            { this.Label1.Text = "No se encontro ningun cliente con ese numero";
            }


        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            int cantidad;
            cantidad = this.SqlDataSource1.Update();
             if (cantidad == 1)
            {
                this.Label2.Text = "Cliente modificado correctamente";
                this.TextBox3.Text = this.TextBox4.Text = this.TextBox5.Text = this.TextBox6.Text ="";
            }
            else
            {
                this.Label2.Text = "No se ha podido modificar el cliente";
            }
        }
}   }