<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="chusensyosai2.aspx.cs" Inherits="chusen.chusensyosai2" %>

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
    <script src="js/lightbox.js"></script>
    <link href="css/lightbox.css" rel="stylesheet" />

<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 211px;
        }
        .auto-style2 {
            width: 171px;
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
        table#imgupt {
            width: 600px;
            /*border-style:solid;
            border-color:red;
            border-width:1px;*/
            
        }
        table#imgupt td {
            width:30%;
            height:100px;
             text-align: center;
        }
       /*a {
    		width: auto;
            height:auto;
       }*/
        #imgup {
            width:auto;
            height:auto;
            max-height:100%;
            max-width:100%;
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
                    <b><span id=""><%=username%></span></b>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                 </font>
             </p><br />
        </div>
            
        </div>
    <div>

        <div style="width:600px; " class="center-block well">
            <h5></h5>
            <p class="text-center">

            </p>
            <asp:Label ID="Label2" runat="server" Text="Label"></asp:Label>
        </div>
        <div  style="width:600px; " class="center-block">
            <table>
                <tr>
                    <td>
                        <%=this.imgstr %>
                        <table>
                            <tr>

                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
        <div><p class="text-center">
            <asp:Label ID="l_nummsg" runat="server" Text=""  ></asp:Label>
        </p></div>
        <div><p class="text-center">
            <asp:Label ID="l_checkmsg" runat="server" Text="" ForeColor="Red" ></asp:Label>
            </p>
        </div>
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" OnPageIndexChanging="gv1_paging" OnPageIndexChanged="gv1_paginged" Width="600px" OnRowCreated="gv1_rowcreated" HorizontalAlign="Center" PageSize="20" CssClass="table table-striped table-bordered table-hover table-condesed table-responsive" OnPreRender="gv1_prerender">
            <Columns>
                <asp:TemplateField HeaderText="選択">
                    <ItemTemplate>
                        <asp:CheckBox ID="cb1" runat="server" />
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Center" CssClass="text-center" />
                    <ItemStyle HorizontalAlign="Center" />
                </asp:TemplateField>
                <asp:BoundField DataField="商品名" HeaderText="賞品名" SortExpression="商品名" />
                <asp:BoundField DataField="当選数" HeaderText="当選数" SortExpression="当選数" >
                <HeaderStyle HorizontalAlign="Center" CssClass="text-center" />
                <ItemStyle HorizontalAlign="Center" />
                </asp:BoundField>
                <asp:BoundField DataField="応募数" HeaderText="応募数" ReadOnly="True" SortExpression="応募数" >
                <HeaderStyle HorizontalAlign="Center" CssClass="text-center" />
                <ItemStyle HorizontalAlign="Center" />
                </asp:BoundField>
                <asp:BoundField DataField="id" HeaderText="id" SortExpression="id" InsertVisible="False" ReadOnly="True" />
                <asp:BoundField DataField="chk" HeaderText="chk" SortExpression="chk" ReadOnly="True" />
                <asp:BoundField DataField="chusenh_id" HeaderText="chusenh_id" SortExpression="chusenh_id" />
            </Columns>
            <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:chusenConnectionString %>" 
            SelectCommand=" 
 select t.id
      , t.[商品名]
      , t.当選数
      , ( select count(*)
            from dbo.chusenuser s
           where s.chusend_id = t.id
        ) 応募数
      , coalesce(( select tt.id
             from dbo.chusenuser tt
            where tt.chusend_id=t.id
             and tt.username=@username
        ),0) chk
      , ( select ss.説明 
            from dbo.chusenh ss 
           where t.chusenh_id=ss.id
        ) setume
      , t.chusenh_id 
  from dbo.chusend t
  where t.chusenh_id =@id
">
            <SelectParameters>
                <asp:SessionParameter Name="username" SessionField="username" />
                <asp:QueryStringParameter Name="id" QueryStringField="id" />
            </SelectParameters>
        </asp:SqlDataSource>
    </div>
        <asp:ObjectDataSource ID="od1" runat="server" EnablePaging="True" SelectCountMethod="GetCountGv1" SelectMethod="getSelectGv1" TypeName="SqlDataManager"></asp:ObjectDataSource>
        <hr />
        <table  align="Center"  style="text-align:center; width:604px;border-collapse:collapse;">
            <tr>
                <td class="auto-style2">
                    <!--<a href="chusen.aspx">戻る</a>-->

                    <a class="btn btn-info" href="chusen.aspx">戻る</a>

                </td>
                <td class="auto-style1">&nbsp;</td>
                <td>
                    <asp:Button ID="Button1" runat="server" OnClick="btn_obo_click" Text="応募する" class="btn btn-info" />
                    
                    <%--<a class="btn btn-info" href="newstatus.aspx">応募する</a>--%>

                </td>
            </tr>
        </table>
    </form>
</body>
</html>
