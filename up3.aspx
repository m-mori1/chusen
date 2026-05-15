<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="up3.aspx.cs" Inherits="chusen.up3" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" lang="ja">
<head runat="server">



    <!-- Bootstrap -->
    <link href="css/bootstrap.css" rel="stylesheet" media="screen" />
        <!-- レスポンシブレイアウトの場合は続けて以下も読み込む -->
    <link href="css/bootstrap-responsive.css" rel="stylesheet" media="all" />
    <link href="css/c.css" rel="stylesheet" />

    <script src="js/jquery.js"></script>
    <script src="js/jquery-ui.js"></script>
    <script src="js/datepicker-ja.js"></script>

    <script src="js/bootstrap.min.js"></script>
    <script src="js/encoding.js"></script>

    <link href="css/jquery-ui.css" rel="stylesheet" />
    <link href="css/jquery-ui.structure.css" rel="stylesheet" />
    <link href="css/jquery-ui.theme.css" rel="stylesheet" />
    <style type="text/css">
        body{font-family:メイリオ;}

        thead.scrollHead,tbody.scrollBody{
                display:block;
        }
        #csvtable {
            /*width:600px;*/
        }
        #csvtable tbody.scrollBody{
          overflow-y:scroll;
           height:300px; 
        }
        
        #txt_chusenday{
            width:130px;
        }

        .auto-style1 {
            height: 43px;
            width: 604px;
        }

        .auto-style2 {
            height: 20px;
        }

        .auto-style3 {
            height: 11px;
            width: 700px;
        }
        .auto-style5 {
            height: 20px;
            width: 124px;
        }

        .auto-style6 {
            width: 124px;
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
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>

    <script type="text/javascript">

        $(document).ready(function(){
            //var fileBtn = document.querySelector("#FileUpload1");
            //fileBtn.addEventListener('change', upload, false);



            var userAgent = window.navigator.userAgent.toLowerCase();
            if (userAgent.indexOf('chrome') != -1) {
                $.datepicker.setDefaults($.datepicker.regional[""]);
                $("#txt_chusenday").datepicker();
                $("#txt_chusenday").datepicker("option", "dateFormat", 'yy/mm/dd');
            } else {
                $.datepicker.setDefaults($.datepicker.regional[""]);
                $("#txt_chusenday").datepicker();
                $("#txt_chusenday").datepicker("option", "dateFormat", 'yy/mm/dd');
                //$.datepicker.setDefaults($.datepicker.regional["ja"]);
            }

            $("#txt_chusenday").datepicker("setDate", "<%=this.txt_chusenday.Text%>");

          //  $.datepicker.setDefaults( $.datepicker.regional[ "ja" ] );
            //$("#txt_chusenday").datepicker();


            $("#txt_chusenday").text((new Date()).getFullYear() + "/" + ((new Date()).getMonth()+1) + "/" + (new Date()).getDate());


            $("#dialog").dialog({
                autoOpen: false,
                width: 400,
                modal: true,
                open:function(event, ui){ $(".ui-dialog-titlebar-close").hide();},
                buttons: [
                    {
                        text: "更新",
                        click: function () {
                            var row = $("#dialog input[name='hid_row']").val() ;
                            var s = $('#dialog input[name="dlg_sehinname"]').val();
                            var std = $($("#csvtable tr.addbtn td.sehinname")[row]);
                            var shi = $("input[name='hi_sehinname']");
                            var arr = shi.val().split("\t");

                            $.each(arr,function(i){
                                if (arr[i] == std.text()) arr[i] = s;
                            });

                            shi.val(shi.val().replace(std.text(), s));
                            //$("input[name='hi_sehinname']").val().replace(std.text(),s);
                            std.text(s);

                            //$($("#csvtable tr.addbtn td.sehinname")[row]).text(s);
                            var s2 = $('#dialog input[name="dlg_sehinnum"]').val();
                            var std2 = $($("#csvtable tr.addbtn td.sehinnum")[row]);
                            var shi2 = $("input[name='hi_sehinnum']");
                            var arr2 = shi2.val().split("\t");

                            $.each(arr2, function (i) {
                                if (arr2[i] == std2.text()) arr2[i] = s2;
                            });

                            shi2.val(shi2.val().replace(std2.text(), s2));
                            //$($("#csvtable tr.addbtn td.sehinnum")[row]).text(s2);
                            std2.text(s2);


                            //hidden replace
                            $(this).dialog("close");
                        }
                    },
                    {
                        text: "キャンセル",
                        click: function () {
                            $(this).dialog("close");
                        }
                    }
                ]
            });
            //$("#csvtable tr").click(
            $(document).on("click"
                         , "#csvtable tr.addbtn"
                         , function () {
                            //alert($("tr").index(this));
                            //$(this).css("c1").val()
                            var s = $(this).find("td.sehinname").text();
                            $('#dialog input[name="dlg_sehinname"]').val(s);

                            var s2 = $(this).find("td.sehinnum").text();
                            $('#dialog input[name="dlg_sehinnum"]').val(s2);

                            var row = $("#csvtable tr.addbtn").index(this);
                            $("#dialog input[name='hid_row']").val(row);
                            $('#dialog input[name="dlg_sehinnum"]').val(s2);
                            $("#dialog").dialog("open");

                         });

            $(document).on("click"
                         , "#csvtable tr.addcsv"
                         , function () {
                             alert("ファイル取込データは、csvファイルから修正してください。");
                         });

        });

        function upload(evt) {
            if (!isFileUpload()) {
                console.log('お使いのブラウザはファイルAPIがサポートされていません');
            } else {
                var data = null;
                var file = evt.target.files[0];
                reader = new FileReader();
                reader.readAsBinaryString(file);
                reader.onload = function (event) {
                    var result = event.target.result;
                    var sjisArray = str2Array(result);
                    var uniArray = Encoding.convert(sjisArray, 'UNICODE', 'SJIS');
                    var r1 = Encoding.codeToString(uniArray);

                    //賞品名重複チェック
                    
                    var r11 = r1.replace(/\n$/g, "")
                    var r2 = r11.replace(/\n/g, "</td></tr>\n<tr class='addcsv'><td class='sehinname' >");
                    var r3 = r2.replace(/,/g, "</td><td class='sehinnum'>");
                    //r3.replace(/<tr>$/g, "");
                    var r4 = "<table id='csvtable' class='table table-striped table-bordered table-hover table-condesed table-responsive'><tbody class='scrollBody'><tr><th scope='col' style='width:530px;'>賞品名</th><th scope='col'>当選数</th></tr><tr class='addcsv' ><td>" + r3 + "</td></tr></table>"
                    //var table = createTableFromArray(result);//uniArray);
                    // divにテーブルを挿入
                    
                    if ($("#csvtable").length == 0) {
                        $("#view").empty();
                        $("#view").append(r4);//table);
                    } else {
                        $("#csvtable tbody > tr.addcsv").remove();
                        $("#csvtable tbody > tr:first").after("<tr class='addcsv'><td class='sehinname' >" + r3 + "</td></tr>");
                    }
                    console.log(result); //csvデータ(string)
                };
                reader.onerror = function () {
                    console.log('ファイルが読み込めませんでした。 ' + file.fileName);
                };
            }
        }

        function isFileUpload() {
            var isCompatible = false;
            if (window.File && window.FileReader && window.FileList && window.Blob) {
                isCompatible = true;
            }
            return isCompatible;
        }

        function str2Array(str) {
            var array = [], i, il = str.length;
            for (i = 0; i < il; i++) array.push(str.charCodeAt(i));
            return array;
        }



        function createTableFromArray(arr) {
            var $table = $("<table id='csvtable' class='table table-striped table-bordered table-hover table-condesed table-responsive'>");
            var $tbody = $("<tbody class='scrollBody'><tr><th scope='col' style='width:300px;'>賞品名</th><th scope='col'>当選数</th></tr>");
            $(arr).each(function () {
                var $tr = $("<tr>");
                $(this).each(function () {
                    $tr.append($("<td>").append(escapse(this)));
                });
                $tbody.append($tr);
            });
            return $table.append($tbody);
        }
        // タグをエスケープ
        function escapse(t) {
            return $("<div>").text(t).html();
        }
        // ]]>
        
        // table内で賞品名が重複してるか確認。
        // ret: false 重複 true 重複無し
        function checkdbl(ar2) {
            var d = $("#GridView1>tbody>tr>td.sehinname"); //.length$("#csvtable td.sehinname");
            var ar = new Array();
            //var ar2 = new Array();
            
            if (d.length == 0) {
                return true;
            }

            d.each(function (i) {
                
                if ($.inArray($(this).text(), ar) == -1) {
                    ar[ar.length] = $(this).text();
                } else {
                    ar2[ar2.length] = $(this).text();
                }

            });

            if (ar2.length > 0) {
                return false;
            } else {
                return true;
            }

        }
        // btn_shohin(); 追加ボタン
        function btn_shohin() {
            var name = $("#shohinname").val().replace("\t", "").trim();
            var num = $("#shohinnum").val().replace("\t", "").trim();
            if (name == "" || num == "") {
                alert("賞品名、当選数を入力してください。");
                $("#shohinname").val(name);
                $("#shohinnum").val(num);
                $("#shohinname").focus();
                return false;
            } else {

                if (false == /\d+/.test(num)) {
                    alert("当選数は半角数1以上です。");
                    $("#shohinname").val(name);
                    $("#shohinnum").val(num);
                    $("#shohinnum").focus();
                    return false;
                } else if (parseInt(num) < 1) {
                    alert("当選数は半角数1以上です。");
                    $("#shohinname").val(name);
                    $("#shohinnum").val(num);
                    $("#shohinnum").focus();
                    return false;
                }

                //var d = $("#csvtable td.sehinname");
                //var ar = new Array();
                //var flg = true;
                //d.each(function (i) {
                //        ar[ar.length] = $(this).text();
                //});

                //if ($.inArray(name, ar) != -1) {
                //    alert("賞品名が重複しています。");
                //    $("#shohinname").focus();
                //    return false;
                //}

            } 
            $("#shohinname").val(name);
            $("#shohinnum").val(num);

            //var $table;
            //if($("#csvtable").length == 0){
            //    $table = $("<table id='csvtable' class='table table-striped table-bordered table-hover table-condesed table-responsive'>");
            //    $tbody = $("<tbody class='scrollBody'><tr><th scope='col' style='width:530px;'>賞品名</th><th scope='col'>当選数</th></tr>");
            //    $table.append($tbody);
            //    $("#view").empty();
            //    $("#view").append($table);//table);

            //    $("#csvtable tbody > tr:first").after("<tr class='addbtn' ><td class='sehinname' style='width:300px;'>" + name + "</td><td class='sehinnum'>" + num + "</td></tr>");
            //}else{
            //    $("#csvtable tbody > tr:first").after("<tr class='addbtn' ><td class='sehinname' style='width:300px;'>" + name + "</td><td class='sehinnum'>" + num + "</td></tr>");
            //}

            //$("#shohinname").val("");
            //$("#shohinnum").val("")
            
            ////hiddntextに保存
            //$("#shohinname").focus();

            //if ($("input[name='hi_sehinname']").length == 0) {
            //    $('<input />').attr('type', 'hidden')
            //                    .attr('name', 'hi_sehinname')
            //                    .attr('value', name)
            //                    .appendTo('#form1');

            //    $('<input />').attr('type', 'hidden')
            //                    .attr('name', 'hi_sehinnum')
            //                    .attr('value', num)
            //                    .appendTo('#form1');
            //} else {
            //    var sname = $("input[name='hi_sehinname']");
            //    var snum = $("input[name='hi_sehinnum']");
            //    sname.val(sname.val() + "\t" + name);
            //    snum.val(snum.val() + "\t" + num);
            //}
        }


        function isValidDate(s) {
            var matches = /^(\d+)\/(\d+)\/(\d+)$/.exec(s);
            var matches2 = /^(\d+)-(\d+)-(\d+)$/.exec(s);
            var matches3 = /^(\d+)\.(\d+)\.(\d+)$/.exec(s);

            if (!matches && !matches2 && !matches3) {
                return false;
            }
            var ymd;
            if (matches) ymd = matches;
            if (matches2) ymd = matches2;
            if (matches3) ymd = matches3;

            var y = parseInt(ymd[1]);
            var m = parseInt(ymd[2]);
            var d = parseInt(ymd[3]);
            if (m < 1 || m > 12 || d < 1 || d > 31) {
                return false;
            }
            var dt = new Date(y, m - 1, d, 0, 0, 0, 0);
            if (dt.getFullYear() != y
            || dt.getMonth() != m - 1
            || dt.getDate() != d) {
                return false;
            }
            return true;
        }

        function on_check_taishosya(myobj) {
            var myid = myobj.attr("id");
            if ($("#taishosya").css("border-color") == "rgb(0, 255, 255)") {
                if (myobj.prop("checked")) {
                    $("#taishosya").css("border-color", "#ccc");
                }
            }
            if (myobj.prop("checked") == false) {
                if ($("#chk_sesyain").prop("checked") == false
                    && $("#chk_albaito").prop("checked") == false
                    && $("#chk_haken").prop("checked") == false
                    && $("#chk_gyomu").prop("checked") == false
                    ) {
                    $("#taishosya").css("border-color", "rgb(0, 255, 255)");
                }
            }
        }

        function on_submit() {
            //error check
            //対象者
            if ($("#chk_sesyain").prop("checked") == false
                && $("#chk_albaito").prop("checked") == false
                && $("#chk_haken").prop("checked") == false
                && $("#chk_gyomu").prop("checked") == false
                ) {
                alert("対象者をひとつ以上選択してください。");
                $("#taishosya").focus();
                $("#taishosya").css("border-color", "aqua");
                return false;
            }
            //抽選名
            var chusenname = $("#txt_chusenname").val().trim();
            if (chusenname == "") {
                alert("抽選名を入力してください。");
                $("#txt_chusenname").focus();
                return false;
            }
            $("#txt_chusenname").val(chusenname);
            //抽選締切
            var chusenday = $("#txt_chusenday").val().trim();
            if (false == isValidDate(chusenday)) {
                alert("抽選締切日の書式を確認してください。\n");
                $("#txt_chusenday").focus();
                return false;
            } else if (-1 == compare2now(chusenday)) {
                alert("抽選締切日に過去の日付が選択されています。");
                $("#txt_chusenday").focus();
                return false;
            }

            $("#txt_chusenday").val(chusenday);
            //応募数
            var obonum = $("#txt_obonum").val().trim();
            if (obonum != "") {
                if (false == /\d+/.test(obonum) || parseInt(obonum) < 1  || parseInt(obonum) > 10000 ) {
                    alert("応募可能数は空白または、半角数値1以上10000以下を入力してください。");
                    $("#txt_obonum").focus();
                    return false;
                }
                $("#txt_obonum").val(parseInt(obonum));
            }
            $("#txt_obonum").val(obonum);
            //賞品数 > 0
            //テーブル行数
            if ($("#GridView1>tbody>tr").length < 2) {
                alert("賞品はひとつ以上追加してください。");
                $("#shohinname").focus();
                return false;
            }
            //var shohinarr = [];
            //if (!checkdbl(shohinarr)) { //賞品名重複チェック
            //    var msg = shohinarr.join("\n");
            //    alert("賞品名が重複しています。\n\n" + msg);
            //    return false;
            //}
        }
        function compare2now(datestr) {
            // 現在の日付＆時刻を取得
            var today = new Date();
            // 時間を0:00にする
            today.setHours(0);
            today.setMinutes(0);
            today.setSeconds(0);
            today.setMilliseconds(0);

            // 文字列から年月日を抜き出し、数値型に変換
            var vYear = parseInt(datestr.substr(0, 4), 10);
            var vMonth = parseInt(datestr.substr(5, 2), 10) - 1;
            var vDay = parseInt(datestr.substr(8, 2), 10);
            var adate = new Date(vYear, vMonth, vDay);

            if (adate.getTime() < today.getTime()) {
                return -1;
            } else {
                return 1;
            }
        }
        function on_delete() {
            var ret = confirm("削除します。よろしいですか？");
            return ret;
        }

    </script>
    <script type="text/javascript">

</script>
    <title></title>
</head>
<body style="height: 341px;">

    <form id="form1" runat="server">
         <div class="alert alert-success" role="alert">
            <strong style="font-size: large"><a href="chusen.aspx">抽選システム</a> </strong> 
             <p class="text-right">
                 <font style="font-size:9pt; float:right">
                    <i class="xyz2"></i>ユーザー名：
                    <b><span id=""><%=Session["username"]%></span></b>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                 </font>
             </p><br />
        </div>
        <br />
        <table align="Center"  style=" border-collapse:collapse; " class="auto-style3">
            <tr>
                <td class="auto-style6"  >対象者</td>
                <td><label id="taishosya" class="form-control">
                        <asp:CheckBox ID="chk_sesyain" runat="server" Text="正社員・契約" CssClass="checkbox-inline" onclick="on_check_taishosya($(this))"/>
                        <asp:CheckBox ID="chk_albaito" runat="server" Text="アルバイト" CssClass="checkbox-inline"  onclick="on_check_taishosya($(this))"/>
                        <asp:CheckBox ID="chk_haken" runat="server" Text="派遣"  CssClass="checkbox-inline" onclick="on_check_taishosya($(this))"/>
                        <asp:CheckBox ID="chk_gyomu" runat="server" Text="業務委託"  CssClass="checkbox-inline" onclick="on_check_taishosya($(this))"/>
                    </label>
                </td>
                <td>&nbsp;</td>

            </tr>

                        <tr><td>&nbsp;</td><td class="small">※[社員コード先頭一文字] <span style="color:red">E</span>:正社員   <span style="color:red">P</span>: 契約   <span style="color:red">A</span>: アルバイト   <span style="color:red">H</span>:派遣   <span style="color:red">I</span>:業務委託</td><td>&nbsp;</td></tr>



            <tr><td class="auto-style6" >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
            <tr>
                <td class="auto-style6" >抽選名</td>
                <td><asp:TextBox ID="txt_chusenname" runat="server" CssClass="form-control"></asp:TextBox></td>
                <td><asp:Label ID="l_chk_chusenme" runat="server"></asp:Label></td>
            </tr>
            <tr><td class="auto-style6" >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
            <tr>
                <td class="auto-style6" >抽選締め切り</td>
                <td><asp:TextBox ID="txt_chusenday" runat="server" CssClass="form-control"></asp:TextBox></td>
                <td><asp:Label ID="l_chk_chusen_day" runat="server"></asp:Label></td>
            </tr>
            <tr><td class="auto-style6" >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
            <tr>
                <td class="auto-style6" >説明</td>
                <td><asp:TextBox ID="txt_setume" runat="server" style="margin-bottom: 0px" TextMode="MultiLine" CssClass="form-control"  Columns="40" Rows="10"></asp:TextBox></td>
                <td><asp:Label ID="l_chk_setume" runat="server"></asp:Label></td>
            </tr>
            <tr><td class="auto-style6" >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
            <tr>
                <td class="auto-style6" >応募可能数</td>
                <td><asp:TextBox ID="txt_obonum" runat="server" Width="100px" CssClass="form-control"></asp:TextBox></td>
                <td><asp:Label ID="l_chk_obo" runat="server"></asp:Label></td>
            </tr>
            <tr><td class="auto-style5"></td><td class="auto-style2"></td><td class="auto-style2"></td></tr>
            <!--
            <tr>
                <td>CSVファイル</td>
                <td><asp:FileUpload ID="FileUpload1" runat="server" OnInit="upload_init" CssClass="form-control" BorderStyle="None" OnLoad="upload_load" /></td>
                <td><asp:Label ID="l_chk_CSV" runat="server"></asp:Label></td>
            </tr>
            -->
            <%--<tr><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>--%>

            <tr>
                <td class="auto-style6" >賞品追加</td>
                <td><div class="form-inline">
                        <div> 賞品名
                            <%--<input type="text" id="shohinname" class="form-control"  style="width:200px"/>--%>
                            <asp:TextBox ID="shohinname" class="form-control" runat="server"></asp:TextBox>
                            <asp:Label ID="l_sehinname" runat="server"></asp:Label>
                        </div>
                        <div>当選数
                            <%--<input type="text" id="shohinnum" class="form-control" style="width:100px"/>--%>
                            <asp:TextBox ID="shohinnum"  class="form-control" runat="server"></asp:TextBox>
                            <%--<input type="button" id="btn_shohinadd" class="btn btn-info" value="追加" onclick="btn_shohin()"/>--%>
                            <asp:Button ID="btn_add1" runat="server" Text="追加" class="btn btn-info" OnClick="btn_add1_Click" OnClientClick="return btn_shohin()"/>

                        </div>
                    </div>
                </td>
                <td>

                </td>
            </tr>
            <tr><td class="auto-style6" >&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
            <tr><td class="auto-style6" >&nbsp;</td>
                <td><p class="text-center text-danger">
                    <asp:Label ID="l_seihinnamedblcheck" runat="server" style="color:red"></asp:Label>
                    </p>
                </td><td>&nbsp;</td></tr>
            <tr><td class="auto-style6" >&nbsp;</td>
                <td><!-- 賞品一覧-->
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" AllowPaging="True" DataKeyNames="id" OnRowCreated="GridView1_RowCreated"
                         CssClass="table table-striped table-bordered table-hover table-condesed table-responsive" HorizontalAlign="Center" Width="400px" OnRowUpdating="GridView1_RowUpdating" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowDeleting="GridView1_RowDeleting" >
                        <Columns>
                            <asp:CommandField HeaderText="編集 キャンセル" InsertVisible="False" ShowEditButton="True">
                            <HeaderStyle HorizontalAlign="Center" Width="130px" />
                            <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Wrap="False" />
                            </asp:CommandField>
                            <asp:BoundField DataField="商品名" HeaderText="賞品名" SortExpression="商品名" >
                            <ItemStyle CssClass="sehinname" />
                            </asp:BoundField>
                            <asp:BoundField DataField="当選数" HeaderText="当選数" SortExpression="当選数" >
                            <HeaderStyle Width="60px" />
                            <ItemStyle HorizontalAlign="Center" VerticalAlign="Middle" Wrap="False" />
                            </asp:BoundField>
                            <asp:CommandField ShowDeleteButton="True" >
                            <HeaderStyle Width="30px" />
                            <ItemStyle HorizontalAlign="Center" Width="80px" />
                            </asp:CommandField>
                            <asp:BoundField DataField="chusenh_id" HeaderText="chusenh_id" SortExpression="chusenh_id" />
                            <asp:BoundField DataField="id" HeaderText="id" InsertVisible="False" ReadOnly="True" SortExpression="id" />
                        </Columns>
                        <PagerStyle CssClass="pagination-ys" HorizontalAlign="Center" />
                    </asp:GridView>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:chusenConnectionString %>" SelectCommand="SELECT [id], [chusenh_id], [商品名], [当選数] FROM [chusend] WHERE ([chusenh_id] = @chusenh_id) ORDER BY [id] DESC" 
                        UpdateCommand="UPDATE [chusend] SET [chusenh_id] = @chusenh_id, [商品名] = @商品名, [当選数] = @当選数 WHERE [id] = @id" DeleteCommand="DELETE FROM [chusend] WHERE [id] = @id" InsertCommand="INSERT INTO [chusend] ([chusenh_id], [商品名], [当選数]) VALUES (@chusenh_id, @商品名, @当選数)">
                        <DeleteParameters>
                            <asp:Parameter Name="id" Type="Int32" />
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="chusenh_id" Type="Int32" />
                            <asp:Parameter Name="商品名" Type="String" />
                            <asp:Parameter Name="当選数" Type="Int32" />
                        </InsertParameters>
                        <SelectParameters>
                            <asp:QueryStringParameter Name="chusenh_id" QueryStringField="id" Type="Int32" />
                        </SelectParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="chusenh_id" Type="Int32" />
                            <asp:Parameter Name="商品名" Type="String" />
                            <asp:Parameter Name="当選数" Type="Int32" />
                            <asp:Parameter Name="id" Type="Int32" />
                        </UpdateParameters>
                    </asp:SqlDataSource>
                </td>
                <td>&nbsp;</td></tr>

<%--            <tr>
                <td><asp:Label ID="Label7" runat="server" Text="賞品一覧"></asp:Label></td>
                <td><div id="view"></div>
                </td>
                <td></td>
            </tr>--%>

        </table>

        <hr />
        <div style="">
        <table align="Center"  style="text-align:center; border-collapse:collapse; " class="auto-style1">
            <tr>
                <td><!--
                    <asp:Button ID="btn_back" runat="server" Text="戻る" OnClick="btn_back_click" />
                    -->
                    <a class="btn btn-info" href="chusen.aspx">戻る</a>
                </td>
                <td style="width: 300px">
                    
                </td>
                <td>
                    <asp:Button class="btn btn-info" ID="btn_submit" runat="server" OnClick="btn_submit_click" Text="変更する" OnClientClick="return on_submit()" />
                </td>
                <td>
                    <asp:Button class="btn btn-danger" ID="btn_submit0" runat="server" OnClick="btn_del_Click" Text="削除" OnClientClick="return on_delete()" />
                </td>
            </tr>

        </table>
            <br />
            <br />
            <br />
            <br />
            <br />
            <br />
            <br />
            <br />
            <br />

        </div>
    </form>
<!--1ダイアログを準備-->
         <div id="dialog" title="賞品修正" class="form-horizontal">
        <p>
            賞品名：<input type="text" name="dlg_sehinname" class="form-control" /><br />
            当選数：<input type="text" name="dlg_sehinnum" class="form-control" />
        </p>
        <input type="hidden" name="hid_row"/>
    </div>
</body>
</html>
