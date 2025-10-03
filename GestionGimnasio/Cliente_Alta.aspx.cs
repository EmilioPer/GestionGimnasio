using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GestionGimnasio
{
    public partial class Cliente_Alta : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            // Validar que no estén vacíos
            if (string.IsNullOrWhiteSpace(TextBox1.Text))
            {
                Label1.Text = "El DNI es obligatorio.";
                return;
            }
            if (string.IsNullOrWhiteSpace(TextBox2.Text))
            {
                Label1.Text = "El Nombre es obligatorio.";
                return;
            }
            if (string.IsNullOrWhiteSpace(TextBox3.Text))
            {
                Label1.Text = "El Apellido es obligatorio.";
                return;
            }
            if (string.IsNullOrWhiteSpace(TextBox4.Text))
            {
                Label1.Text = "El Teléfono es obligatorio.";
                return;
            }

            // Validar formato de DNI (solo números)
            if (!System.Text.RegularExpressions.Regex.IsMatch(TextBox1.Text, @"^\d{9,12}$"))
            {
                Label1.Text = "El DNI debe contener solo números y entre 9 a 10 digitos.";
                return;
            }

            // Valido formato de teléfono 
            if (!System.Text.RegularExpressions.Regex.IsMatch(TextBox4.Text, @"^\d{7,10}$"))
            {
                Label1.Text = "El Teléfono debe tener entre 7 y 10 dígitos.";
                return;
            }

            this.SqlDataSClientes.Insert();
            this.Label1.Text = "Cliente dado de alta correctamente";

            // Limpiar campos
            this.TextBox1.Text = "";
            this.TextBox2.Text = "";
            this.TextBox3.Text = "";
            this.TextBox4.Text = "";
            this.TextBox5.Text = "";
        }

    }

}