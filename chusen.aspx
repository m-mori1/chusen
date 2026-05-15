<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="chusen.aspx.cs" Inherits="chusen.chusen" %>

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
            width: 604px;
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
<body><i class="clacla"></i>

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

        <div >

        <div style="width:600px" class="center-block alert alert-info" role="alert">
           <strong>受付中抽選</strong>
        </div>
        <div style="width:600px" class="center-block alert-warning" >
           
            <% if (GridView1.Rows.Count > 0)
                {%>
                <P><%="※抽選締切日まで、御応募できます。" %></P>
            <% }else{%>
                <p style="color:red"><%="※受付中の抽選はありません。" %></p>
            <% } %>
           
        </div>            
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="id" DataSourceID="SqlDataSource1" Width="604px" AllowPaging="True" HorizontalAlign="Center" 
                CssClass="table table-striped table-bordered table-hover table-condesed table-responsive" OnRowCreated="create_row_gv1">
                <Columns>
                    <asp:BoundField DataField="id" HeaderText="id" InsertVisible="False" ReadOnly="True" SortExpression="id" />
                    <asp:HyperLinkField DataNavigateUrlFields="id" DataNavigateUrlFormatString="~/chusensyosai2.aspx?id={0}" DataTextField="抽選名" HeaderText="抽選名" NavigateUrl="~/chusensyosai2.aspx" >
                    <HeaderStyle Width="400px" CssClass="text-center" />
                    </asp:HyperLinkField>
                    <asp:BoundField DataField="抽選日" HeaderText="抽選締切日" ReadOnly="True" SortExpression="抽選日" >
                    <HeaderStyle CssClass="text-center" />
                    <ItemStyle HorizontalAlign="Center" />
                    </asp:BoundField>
                    <asp:BoundField DataField="ステータス" SortExpression="ステータス" ReadOnly="True" >
                    <HeaderStyle CssClass="text-center" />
                    <ItemStyle HorizontalAlign="Center" />
                    </asp:BoundField>
                </Columns>
                <PagerStyle Font-Underline="False" HorizontalAlign="Center" CssClass="pagination-ys" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:chusenConnectionString %>" SelectCommand="  SELECT tt.[抽選名]
       , FORMAT(tt.[抽選日],'yyyy/MM/dd' ) [抽選日]

       ,(select case count(*)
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
       , tt.[id] 
    FROM [chusenh] tt
 where 0 &gt;= DATEDIFF(day,tt.[抽選日],GETDATE())
     and tt.[正社員] between @syain1 and @syain2 
     and tt.[アルバイト] between @al1 and @al2
     and tt.[派遣] between @haken1 and @haken2
     and tt.[業務委託] between @gyomu1 and @gyomu2
order by [抽選日] asc">
                <SelectParameters>
                    <asp:SessionParameter Name="username" SessionField="username" />
                    <asp:SessionParameter DbType="Int32" Name="syain1" SessionField="syain1" />
                    <asp:SessionParameter DbType="Int32" Name="syain2" SessionField="syain2" />
                    <asp:SessionParameter DbType="Int32" Name="al1" SessionField="al1" />
                    <asp:SessionParameter DbType="Int32" Name="al2" SessionField="al2" />
                    <asp:SessionParameter DbType="Int32" Name="haken1" SessionField="haken1" />
                    <asp:SessionParameter DbType="Int32" Name="haken2" SessionField="haken2" />
                    <asp:SessionParameter DbType="Int32" Name="gyomu1" SessionField="gyomu1" />
                    <asp:SessionParameter DbType="Int32" Name="gyomu2" SessionField="gyomu2" />
                </SelectParameters>
            </asp:SqlDataSource>
        </div>
        <div>

        <div style="width:600px" class="center-block alert alert-info" role="alert">
           <strong>抽選結果（締め切りから三ヶ月間表示）</strong>
        </div>
            <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource2" AllowPaging="True" Width="604px" HorizontalAlign="Center" 
                CssClass="table table-striped table-bordered table-hover table-condesed table-responsive" OnRowCreated="GridView2_RowCreated">
                <Columns>
                    <asp:HyperLinkField DataTextField="抽選名" HeaderText="抽選名" NavigateUrl="~/chusensyosai.aspx" DataNavigateUrlFields="id" DataNavigateUrlFormatString="~/chusensyosai.aspx?id={0}" >
                    <HeaderStyle CssClass="text-center" HorizontalAlign="Center" Width="400px" />
                    
                    </asp:HyperLinkField>
                    <asp:BoundField DataField="抽選実施日" HeaderText="抽選実施日" SortExpression="抽選実施日">
                    <HeaderStyle CssClass="text-center" />
                    <ItemStyle HorizontalAlign="Center" />
                    </asp:BoundField>
                    <asp:BoundField DataField="ステータス" SortExpression="ステータス" >
                    <HeaderStyle CssClass="text-center" HorizontalAlign="Center" />
                    <ItemStyle HorizontalAlign="Center" />
                    </asp:BoundField>
                    <asp:BoundField DataField="id" HeaderText="id" InsertVisible="False" ReadOnly="True" SortExpression="id" />
                </Columns>
                <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:chusenConnectionString %>" SelectCommand="   SELECT [抽選名],FORMAT(tt.[抽選実施日],'yyyy/MM/dd' ) [抽選実施日]
       ,(select case when count(*) = 0
                     then '未応募(-)'
                     when sum(case when tosen=1 then 1 else 0 end) = 0
                     then '落選'
                     else '当選'
                end
           from dbo.chusenuser t
          where t.username = @username
            and t.chusend_id in ( select s.id
                                    from dbo.chusend s
                                   where s.chusenh_id =tt.id
                                )
       ) [ステータス]
     ,id
FROM [chusenh] tt
   where 0 &lt; DATEDIFF(day,[抽選日],GETDATE())
     and tt.[終了] = 1
     and tt.[正社員] between @syain1 and @syain2 
     and tt.[アルバイト] between @al1 and @al2
     and tt.[派遣] between @haken1 and @haken2
     and tt.[業務委託] between @gyomu1 and @gyomu2
     and DateAdd(m, -3, GETDATE()) &lt;= [抽選日]
order by [抽選実施日] desc
">
                <SelectParameters>
                    <asp:SessionParameter Name="username" SessionField="username" />
                    <asp:SessionParameter DbType="Int32" Name="syain1" SessionField="syain1" />
                    <asp:SessionParameter DbType="Int32" Name="syain2" SessionField="syain2" />
                    <asp:SessionParameter DbType="Int32" Name="al1" SessionField="al1" />
                    <asp:SessionParameter DbType="Int32" Name="al2" SessionField="al2" />
                    <asp:SessionParameter DbType="Int32" Name="haken1" SessionField="haken1" />
                    <asp:SessionParameter DbType="Int32" Name="haken2" SessionField="haken2" />
                    <asp:SessionParameter DbType="Int32" Name="gyomu1" SessionField="gyomu1" />
                    <asp:SessionParameter DbType="Int32" Name="gyomu2" SessionField="gyomu2" />
                </SelectParameters>
            </asp:SqlDataSource>
        </div>

        <% if ((bool)Session["adminflag"]==true)
            { %>
        <div style="background-color:#FFFF99;">
        <table align="Center"  style="text-align:center; width:604px;border-collapse:collapse; " class="auto-style1">
                        <tr>
                <td><a class="btn btn-info" href="new.aspx">新規登録</a>
                </td>
                <td>&nbsp;</td>
                <td>
                <% if ((bool)Session["sysflag"] == true)
                    { %>
                    <a class="btn btn-info" href="chusen_itiran.aspx">抽選一覧</a>
                    <%} %>
                </td>
            </tr>

        </table>
        
        </div>    <br /><br /><br /><br /><br /><br /><br /><br /><br />
        <%} %>

         </form>
</body>
</html>
