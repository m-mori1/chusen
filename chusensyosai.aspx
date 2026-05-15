<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="chusensyosai.aspx.cs" Inherits="chusen.chusensyosai" %>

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
            width: 376px;
        }
        .auto-style2 {
            width: 70px;
        }
        #GridView1 td{
            vertical-align:middle;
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

    <script type="text/javascript">

        $(document).ready(
            function () {
                //当選者改行設定
                $("#GridView1 td.tosensya").each(function () {
                    $(this).html($(this).text().replace(/,/g, "<br />"));
                });
            });


    </script>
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


        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" AllowPaging="True" PageSize="15" Width="718px" HorizontalAlign="Center" CssClass="table table-striped table-bordered table-hover table-condesed table-responsive">
            <Columns>
                <asp:BoundField DataField="商品名" HeaderText="賞品名" SortExpression="商品名" >
                <HeaderStyle Width="300px" HorizontalAlign="Left" />
                <ItemStyle VerticalAlign="Middle" />
                </asp:BoundField>
                <asp:BoundField DataField="応募当選" HeaderText="当選枠/応募数" SortExpression="応募当選" ReadOnly="True" >
                <HeaderStyle Width="70px" HorizontalAlign="Left" />
                <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" />
                </asp:BoundField>
                <asp:BoundField DataField="当選者" HeaderText="当選者" SortExpression="当選者" ReadOnly="True" >
                <HeaderStyle Width="100px" HorizontalAlign="Center" />
                <ItemStyle CssClass="tosensya" />
                </asp:BoundField>
            </Columns>
            <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:chusenConnectionString %>" SelectCommand="select 商品名
     ,  CONVERT(varchar, t.当選数) + '/' +
        CONVERT(varchar
                        ,(  select count(*)
                              from dbo.chusenuser s
                             where s.chusend_id =t.id
                        ) 
                ) 応募当選
     , ( select s.username + ',' as [data()]
           from dbo.chusenuser s
          where s.chusend_id =t.id 
            and s.tosen = 1
          for xml path ('')   
       ) 当選者
     ,(  select count(*)
          from dbo.chusenuser s
         where s.chusend_id =t.id
      ) 応募数
  from dbo.chusend t
 where t.chusenh_id= @id">
            <SelectParameters>
                <asp:QueryStringParameter Name="id" QueryStringField="id" />
            </SelectParameters>
                </asp:SqlDataSource>
    
    <hr />
        <table  align="Center"  style="text-align:center; width:704px;border-collapse:collapse;">
            <tr>
                <td class="auto-style2">

                    <a class="btn btn-info" href="chusen.aspx">戻る</a>

                </td>
                <td class="auto-style1">&nbsp;</td>
                <td></td>
            </tr>
        </table>
    
    </form>
</body>
</html>
