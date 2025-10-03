<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Clientes_consulta.aspx.cs" Inherits="GestionGimnasio.Clientes_consulta" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
           <h2>Consulta de Clientes</h2> 
        </div>
        <p>
            Ingrese DNI :<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
        </p>
        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Buscar" />
        <br />
        <asp:Label ID="Label1" runat="server"></asp:Label>
        <br />
        <br />
        <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Cliente_Alta.aspx">ALTAS</asp:HyperLink>
&nbsp;&nbsp;&nbsp;
        <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/Clientes_Modifica.aspx">MODIFICA</asp:HyperLink>
&nbsp;&nbsp;&nbsp;
        <asp:HyperLink ID="HyperLink3" runat="server" NavigateUrl="~/Clientes_bajas.aspx">BAJAS</asp:HyperLink>
        <br />
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:DB_GYMConnectionString %>" SelectCommand="SELECT Clientes.dni AS DNI, Clientes.nombre AS Nombre, Clientes.apellido AS Apellido, Clientes.telefono AS Telefono, Clientes.direccion AS Direccion, Planes.nombre_plan AS [Plan] FROM Clientes INNER JOIN Planes ON Clientes.id_plan = Planes.id_plan WHERE (Clientes.dni = @dni)">
            <SelectParameters>
                <asp:ControlParameter ControlID="TextBox1" Name="dni" PropertyName="Text" />
            </SelectParameters>
        </asp:SqlDataSource>
        <br />
        <asp:HyperLink ID="HyperLink4" runat="server" NavigateUrl="~/Home.aspx">VOLVER AL INICIO</asp:HyperLink>
    </form>
</body>
</html>
