<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Clientes_bajas.aspx.cs" Inherits="GestionGimnasio.Clientes_bajas" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Baja de Cliente</h2>
            <br />
            Ingrese DNI:
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            <br />
            <br />
            <br />
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="BAJA" />
            <asp:Label ID="Label1" runat="server"></asp:Label>
            <br />
            <br />
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:DB_GYMConnectionString %>" SelectCommand="SELECT Clientes.dni AS DNI, Clientes.nombre AS Nombre, Clientes.apellido AS Apellido, Clientes.telefono AS Telefono, Clientes.direccion AS Direccion, Planes.nombre_plan AS [Plan] FROM Clientes INNER JOIN Planes ON Clientes.id_plan = Planes.id_plan WHERE (Clientes.dni = @dni)" DeleteCommand="DELETE FROM Clientes WHERE (dni = @dni)">
                <DeleteParameters>
                    <asp:ControlParameter ControlID="TextBox1" Name="dni" PropertyName="Text" />
                </DeleteParameters>
                <SelectParameters>
                    <asp:ControlParameter ControlID="TextBox1" Name="dni" PropertyName="Text" />
                </SelectParameters>
            </asp:SqlDataSource>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/Clientes_consulta.aspx">CONSULTA</asp:HyperLink>
            &nbsp;&nbsp;&nbsp;
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Home.aspx">VOLVER AL INICIO </asp:HyperLink>
        </div>
    </form>
</body>
</html>
