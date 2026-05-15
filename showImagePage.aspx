<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="showImagePage.aspx.cs" Inherits="chusen.showImagePage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <img src="showImage.aspx?id=<%=this.id %>" />

    </div>
    </form>
</body>
</html>
