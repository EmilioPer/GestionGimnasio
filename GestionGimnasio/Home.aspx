<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="GestionGimnasio.Home" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Gestion Gimnasio</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Gestion de Gimnasios</h2>
            <h3>Altas </h3>
            <p style="margin-left: 40px">
                <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Cliente_Alta.aspx">CLIENTES</asp:HyperLink>
            </p>
            <p style="margin-left: 40px">
                &nbsp;<asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/Actividades_Alta.aspx">ACTIVIDADES</asp:HyperLink>
            </p>
            <p style="margin-left: 40px">
                <asp:HyperLink ID="HyperLink5" runat="server" NavigateUrl="~/Planes_Altas.aspx">PLANES</asp:HyperLink>
            </p>
            <h3>Modificar </h3>
                <p style="margin-left: 40px">
                    <asp:HyperLink ID="HyperLink8" runat="server" NavigateUrl="~/Clientes_Modifica.aspx">CLIENTES</asp:HyperLink>
                </p>
                <h3>Consultas</h3>
                <p style="margin-left: 40px">
                    <asp:HyperLink ID="HyperLink3" runat="server" NavigateUrl="~/Clientes_consulta.aspx">CLIENTES</asp:HyperLink>
                </p>
                <p style="margin-left: 40px">
                    <asp:HyperLink ID="HyperLink4" runat="server" NavigateUrl="~/Actividades_Consulta.aspx">ACTIVIDADES</asp:HyperLink>
                </p>
                <p style="margin-left: 40px">
                    <asp:HyperLink ID="HyperLink6" runat="server" NavigateUrl="~/Planes_consulta.aspx">PLANES -TODOS</asp:HyperLink>
                </p>
                <h3>Bajas</h3>
                <p style="margin-left: 40px">
                    <asp:HyperLink ID="HyperLink7" runat="server" NavigateUrl="~/Clientes_bajas.aspx">CLIENTES</asp:HyperLink>
                </p>
                <p style="margin-left: 40px">
                    &nbsp;
                </p>
                <p style="margin-left: 40px">
                    &nbsp;
                </p>
                <p>&nbsp;</p>
        </div>
    </form>
    <p>
        &nbsp;
    </p>
</body>
</html>
