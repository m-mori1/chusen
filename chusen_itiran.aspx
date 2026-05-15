<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="chusen_itiran.aspx.cs" Inherits="chusen.chusen_itiran" %>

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
            width: 375px;
        }
        .auto-style2 {
            width: 122px;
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
                    <b><span id=""><%=Session["username"] %></span></b>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                 </font>
             </p><br />
        </div>

        </div>
        <div>
        
             <div style="width:600px" class="center-block alert alert-info" role="alert">
           <strong>抽選一覧</strong>
        </div>
            <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource2" AllowPaging="True" Width="604px" HorizontalAlign="Center"
                 CssClass="table table-striped table-bordered table-hover table-condesed table-responsive" OnRowCreated="GridView2_RowCreated">
                <Columns>
                    <asp:HyperLinkField DataTextField="抽選名" HeaderText="抽選名" NavigateUrl="~/up3.aspx" DataNavigateUrlFields="id" DataNavigateUrlFormatString="~/up3.aspx?id={0}" />
                    <asp:BoundField DataField="抽選日" HeaderText="抽選締切日" SortExpression="抽選日" >
                    <HeaderStyle CssClass="text-center" />
                    <ItemStyle HorizontalAlign="Center" />
                    </asp:BoundField>
                    <asp:BoundField DataField="ステータス" SortExpression="ステータス" >
                    <ItemStyle HorizontalAlign="Center" />
                    </asp:BoundField>
                    <asp:BoundField DataField="id" HeaderText="id" InsertVisible="False" ReadOnly="True" SortExpression="id" />
                </Columns>
                <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:chusenConnectionString %>" SelectCommand="SELECT tt.抽選名
     , SUBSTRING(FORMAT(tt.抽選日, 'yyyy/MM/dd'), 1, 10) AS 抽選日
     ,( select case count(*)
                 when 0 then '抽選中'
                 else '応募済'
                end
           from dbo.chusenuser t
          where t.username = @username
            and t.chusend_id in ( select s.id
                                    from dbo.chusend s
                                   where s.chusenh_id =tt.id
                                )
       ) [ステータス]
     ,id 
 FROM chusenh tt 
WHERE 0 &gt;= DATEDIFF(day,tt.[抽選日],GETDATE())
order by [抽選日] asc">
                <SelectParameters>
                    <asp:SessionParameter Name="username" SessionField="username" />
                </SelectParameters>
             </asp:SqlDataSource>
        </div>
   <br />
        <hr />
    <div>
            <table align="Center"  style="text-align:center; width:604px;border-collapse:collapse; " class="auto-style1">
            <tr>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>

            <tr>
                <td class="auto-style2">
                    <a class="btn btn-info" href="chusen.aspx">戻る</a>
                </td>
                <td>&nbsp;</td>
                <td></td>
            </tr>
                        <tr>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </div>
    </form>
</body>
</html>
