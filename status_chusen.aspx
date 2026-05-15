<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="status_chusen.aspx.cs" Inherits="chusen.status_chusen" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
                <!-- Bootstrap -->
    <link href="css/bootstrap.css" rel="stylesheet" media="screen" />
        <!-- レスポンシブレイアウトの場合は続けて以下も読み込む -->
    <link href="css/bootstrap-responsive.css" rel="stylesheet" media="all" />
    <link href="css/c.css" rel="stylesheet" />
    <script src="js/jquery.js"></script>
    <script src="js/bootstrap.min.js"></script>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">
        .auto-style1 {
            margin-bottom: 1px;
        }
        .xyz2{
            display: inline-block;
            width: 14px;
            height: 14px;
            margin-top: 1px;
            line-height: 14px;
            vertical-align: text-top;
            background-image: url(img/glyphicons-halflings.png);

            background-position: -168px 0px;
            background-repeat: no-repeat;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
         <div class="alert alert-success" role="alert">
            <strong style="font-size: large"><a href="chusen.aspx">抽選システム</a> </strong> 
             <p class="text-right">
                 <font style="font-size:9pt; float:right">
                    <i class="xyz2"></i>ユーザー名：
                    <b><span id=""><%=Session["username"]%></span></b>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                 </font>
             </p><br />
        </div>

        </div>
    <div>
        <table align="Center"  style="text-align:center; width:604px;border-collapse:collapse;">
            <tr>
                <td>&nbsp;</td>
                <td></td>
                <td></td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td></td>
                <td></td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td></td>
                <td></td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td></td>
                <td></td>
            </tr><tr>
                <td>&nbsp;</td>
                <td></td>
                <td></td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td></td>
                <td></td>
            </tr>
            
            <tr>
                <td>&nbsp;</td>
                <td> <div class="alert alert-info" role="alert">
                        <strong class="text-center">エントリーを受け付けました!</strong>
                        
                    </div>


                </td>
                <td></td>
            </tr><tr>
                <td>&nbsp;</td>
                <td></td>
                <td></td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td></td>
                <td></td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td></td>
                <td></td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td></td>
                <td></td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td></td>
                <td></td>
            </tr>
            
            <tr>
                <td>&nbsp;</td>
                <td></td>
                <td></td>
            </tr>
        </table>    
    </div><hr />
        <table  align="Center"  style="text-align:center; width:604px;border-collapse:collapse;">
            <tr>
                <td>&nbsp;</td>
                <td></td>
                <td></td>
            </tr>
            <tr>
                <td class="auto-style2"></td>
                <td class="auto-style1">

                    <a  class="btn btn-info" href="chusen.aspx">戻る(TOP)</a>

                </td>
                <td></td>
            </tr>
        </table>
    </form>
</body>
</html>

