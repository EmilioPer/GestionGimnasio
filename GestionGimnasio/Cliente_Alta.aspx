<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cliente_Alta.aspx.cs" Inherits="GestionGimnasio.Cliente_Alta" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Registro de Clientes </h2>
            <br />
            DNI:&nbsp;
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            <br />
            <br />
            Nombre:<asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            <br />
            <br />
            Apellido:<asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            <br />
            <br />
            Telefono:<asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
            <br />
            <br />
            Direccion:<asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
            <br />
            <br />
            Plan contratado:<asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataverplanes" DataTextField="nombre_plan" DataValueField="id_plan">
            </asp:DropDownList>
            <br />
            <br />
            <br />
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Grabar" />
&nbsp;
            <asp:Label ID="Label1" runat="server"></asp:Label>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Clientes_consulta.aspx">CONSULTA</asp:HyperLink>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/Clientes_Modifica.aspx">MODIFICA</asp:HyperLink>
            &nbsp;<asp:SqlDataSource ID="SqlDataSClientes" runat="server" ConnectionString="Data Source=TRON\SQLDB;Initial Catalog=DB_GYM;Integrated Security=True;Encrypt=False" InsertCommand="INSERT INTO Clientes (dni, nombre, apellido, telefono, direccion, id_plan) 
VALUES  (@dni,@nombre,@apellido,@telefono,@direccion,@id_plan)" ProviderName="System.Data.SqlClient" SelectCommand="SELECT Clientes.* FROM Clientes">
                <InsertParameters>
                    <asp:ControlParameter ControlID="TextBox1" Name="dni" PropertyName="Text" />
                    <asp:ControlParameter ControlID="TextBox2" Name="nombre" PropertyName="Text" />
                    <asp:ControlParameter ControlID="TextBox3" Name="apellido" PropertyName="Text" />
                    <asp:ControlParameter ControlID="TextBox4" Name="telefono" PropertyName="Text" />
                    <asp:ControlParameter ControlID="TextBox5" Name="direccion" PropertyName="Text" />
                    <asp:ControlParameter ControlID="DropDownList1" Name="id_plan" PropertyName="SelectedValue" />
                </InsertParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataverplanes" runat="server" ConnectionString="Data Source=TRON\SQLDB;Initial Catalog=DB_GYM;Integrated Security=True;Encrypt=False" ProviderName="System.Data.SqlClient" SelectCommand="SELECT * FROM [Planes]"></asp:SqlDataSource>
            <asp:HyperLink ID="HyperLink4" runat="server" NavigateUrl="~/Home.aspx">VOLVER AL INICIO</asp:HyperLink>
            <br />
            <br />
            <br />
        </div>
    </form>
</body>
</html>
