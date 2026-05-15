<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="new.aspx.cs" Inherits="chusen._new" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" lang="ja">
<head runat="server">

<meta http-equiv="Content-Type" content="text/html; charset=shift_jis"/>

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
    <script src="js/lightbox.js"></script>

    <link href="css/lightbox.css" rel="stylesheet" />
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
            height: 11px;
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


        .modal-content {
            position: fixed;
            display: none;
            z-index: 2;
            width: 60%;
            margin: 0;
            padding: 10px 20px;
            border: 2px solid #aaa;
            background-color:lightyellow;
        }

            .modal-content p {
                margin: 0;
                padding: 0;
            }

        .modal-overlay {
            z-index: 1;
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 120%;
            background-color: rgba(0,0,0,0.75);
        }

        .modal-open {
            /*color: #00f;*/
            /*text-decoration: underline;*/
        }

            .modal-open:hover {
                cursor: pointer;
                /*color: #f00;*/
            }

        .modal-close {
            /*color: #00f;
            text-decoration: underline;*/
        }

        .modal-close:hover {
            cursor: pointer;
            /*color: #f00;*/
        }
        .ime{
            -ms-img-mode: disabled;
            ime-mode: disabled;
        }
        table#imgupt {
            width: 600px;
            /*border-style:solid;
            border-color:red;
            border-width:1px;*/
            
        }
        table#imgupt tr#rr td {
            width:30%;
            height:100px;
             text-align: center;
             
        }
        table#imgupt tr#rr2 td {
            width:30%;
            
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


    <script type="text/javascript">
      
        //■モーダル表示開始■■■■■■■■■■■■■■■■
        //$('.modal-open').click(
        function prevshow() {
            // オーバーレイ用の要素を追加
            $('body').append('<div class="modal-overlay"></div>');
            // オーバーレイをフェードイン
            //$('.modal-overlay').fadeIn(1);
            $('.modal-overlay').css({ 'display': 'block' })

            // モーダルコンテンツのIDを取得
            //var modal = '#' + $(this).attr('data-target');
            var modal = '#' + $('.modal-open').attr('data-target');
            // ■値取得
            $("#prev_lbl_chusenname").val($("#txt_chusenname").val());
            $("#prev_lbl_simekiriday").val($("#txt_chusenday").val());
            $("#prev_lbl_setume").val($("#txt_setume").val());

            // モーダルコンテンツの表示位置を設定
            modalResize();
            // モーダルコンテンツフェードイン
            //$(modal).fadeIn('fast');
            $(modal).css({ 'display': 'block' });
            // 「.modal-overlay」あるいは「.modal-close」をクリック
            $('.modal-overlay, .modal-close').off().click(function () {
                // モーダルコンテンツとオーバーレイをフェードアウト
                $(modal).fadeOut('fast');
                $('.modal-overlay').fadeOut('fast', function () {
                    // オーバーレイを削除
                    $('.modal-overlay').remove();
                });
            });

            // リサイズしたら表示位置を再取得
            $(window).on('resize', function () {
                //modalResize();
            });

            // モーダルコンテンツの表示位置を設定する関数
            function modalResize() {
                // ウィンドウの横幅、高さを取得
                var w = $(window).width();
                var h = $(window).height();

                // モーダルコンテンツの表示位置を取得
                var x = (w - $(modal).outerWidth(true)) / 2;
                var y = (h - $(modal).outerHeight(true)) / 2;

                // モーダルコンテンツの表示位置を設定
                $(modal).css({ 'left': x + 'px', 'top': y + 'px' });
            }

        };
            //);
        //■モーダル表示終了■■■■■■■■■■■■■■■■

        $(document).ready(function () {

            // img upload start
            
            $('#file').on('change',
            function () {

                $('#rr').empty();
                $('#rr2').empty();

                if (this.files.length > 3) {
                    alert("登録できる画像数は最大3個です！");
                    
                    return;
                }

                //画像以外はエラー
                for (var ii = 0; ii < this.files.length; ii++) {
                    //set file nmae 
                    //$('#rr2').append('<td>' + this.files[ii].name + '</td>');

                    var tp = this.files[ii].type;
                    if (tp != "image/png" && tp != "image/jpeg" && tp != "image/gif" && tp != "application/pdf") {
                        alert("登録できるファイルは、JPEG,PNG,GIF,PDFファイルのみです。");
                        return;
                    }
                }
                //削除ボタン作成
                $('#delbutton').remove();
                $('#imgupt').prepend('<tr id="delbutton"><td style="padding:10px;"><input type="button" onclick="del_image()" value="削除" /></td></tr>');

                var cnt1=0;
                for (var i = 0; i < this.files.length; i++) {
                    var filex = this.files[i];
                    //pdfarr[i] = filex.type;
                    
                    fr = new FileReader();
                    fr.readAsDataURL(filex);

                    fr.onload =(function(theFile) {
                                    return function (e) {
                                                            var td = $('<td>');
                                                            var ank = $('<a download>');
                                                            console.log(theFile.name);
                                                            ank.attr('href', e.target.result);
                                                            var dtype = e.target.result.split(";")[0];
                                                            if (dtype != "data:application/pdf") {
                                                                ank.attr("data-lightbox", "example-set");
                                                                ank.addClass("example-image-link");
                                                            }
                                                            var img = $('<img id="imgup">');
                                                            if (dtype != "data:application/pdf") {
                                                                img.attr('src', e.target.result);
                                                            } else {
                                                                img.attr('src', "img/pdf.png");
                                                            }
                                                            //img.css('height','160px');
                                                            //img.css('width', 'auto');
                                                            img.addClass("example-image");
                                                            //img.css('width', '160px');
                                                            ank.append(img);
                                                            td.append(ank);
                                                            $('#rr').append(td);
                                                            $('#rr2').append('<td>'+theFile.name+'</td>');
                                                            cnt1++;
                                                        };
                            })(filex);
                    
                }
            });

            // img upload end

            $("input[type=text]").keypress(function (ev) {
                if ((ev.which && ev.which === 13) ||
                    (ev.keyCode && ev.keyCode === 13)) {
                    return false;
                } else {
                    return true;
                }
            });


            var fileBtn = document.querySelector("#FileUpload1");
            fileBtn.addEventListener('change', upload, false);

            var userAgent = window.navigator.userAgent.toLowerCase();
            if (userAgent.indexOf('chrome') != -1) {
                $.datepicker.setDefaults($.datepicker.regional[""]);
                $("#txt_chusenday").datepicker();
                $("#txt_chusenday").datepicker("option", "dateFormat", 'yy/mm/dd');
            } else {
                $.datepicker.setDefaults($.datepicker.regional["ja"]);
            }

            $("#txt_chusenday").datepicker();


            $("#txt_chusenday").text((new Date()).getFullYear() + "/" + ((new Date()).getMonth()+1) + "/" + (new Date()).getDate());


            $("#dialog").dialog({
                autoOpen: false,
                width: 300,
                modal: true,
                overlay:{backgroundColor:'#999',opacity:'0.7'},
                open:function(event, ui){ $(".ui-dialog-titlebar-close").hide();},
                buttons: [
                    {
                        text: "更新",
                        click: function () {
                            var row = $("#dialog input[name='hid_row2']").val();

                            var s = $('#dialog input[name="dlg_sehinname"]').val();
                            var s2 = $('#dialog input[name="dlg_sehinnum"]').val();
                            s = s.trim();
                            if (s.length == 0) {
                                $("#dialogerrmsg").text("賞品名を入力してください。");
                                return;
                            }
                            var sehin = $("#csvtable tr:eq(" + (row) + ") td:eq(0)").text();
                            if (sehin != s.trim()) {
                                var ll = $("#csvtable tr").length;
                                for (var i = 1; i < ll;i++){
                                    if(s.trim() == $("#csvtable tr:eq(" + (i) + ") td:eq(0)").text()){
                                        $("#dialogerrmsg").text("賞品名が重複しています。");
                                        return;
                                    }
                                }
                            }

                            s2 = s2.trim();
                            s2 = s2.replace(/[０-９]/g, function (s) { return String.fromCharCode(s.charCodeAt(0) - 0xFEE0); });
                            if (s2.length == 0) {
                                $("#dialogerrmsg").text("当選数を入力してください。");
                                return;
                            }
                            if (!/^[1-9]+[0-9]*$/g.test(s2) /*!parseInt(s2)*/) {
                                $("#dialogerrmsg").text("当選数を1以上の数値で入力してください。");
                                return;
                            }

                            var std = $($("#csvtable tr.addbtn td.sehinname")[row]);
                            var shi = $("input[name='hi_sehinname']");
                            var arr = shi.val().split("\t");

                            var shi2 = $("input[name='hi_sehinnum']");
                            var arr2 = shi2.val().split("\t");

                            var targetName = $("#csvtable tr:eq(" + row + ") td.sehinname").text();
                            arr.some(function (v, i) {
                                if (v == targetName) {
                                    arr[i] = s;
                                    arr2[i] = s2;
                                }
                            });

                            shi.val(arr.join("\t"));
                            shi2.val(arr2.join("\t"));

                            $("#csvtable tr:eq(" + (row) + ") td:eq(0)").text(s);
                            $("#csvtable tr:eq(" + (row) + ") td:eq(1)").text(s2);


                            $(this).dialog("close");
                        }
                    },
                    {
                        text: "キャンセル",
                        click: function () {
                            $(this).dialog("close");
                        }
                    },
                    {
                        text: "削除",
                        click: function () {
                            var row = $("#dialog input[name='hid_row2']").val();

                            //$("#csvtable tr:eq(" +(row) + ")").remove()
                            //$(this).dialog("close");
                            //return;

                            var s = $('#dialog input[name="dlg_sehinname"]').val();
                            var std = $($("#csvtable tr.addbtn td.sehinname")[row]);
                            var shi = $("input[name='hi_sehinname']");
                            var arr = shi.val().split("\t");

                            var shi2 = $("input[name='hi_sehinnum']");
                            var arr2 = shi2.val().split("\t");

                            var targetName = $("#csvtable tr:eq(" + row + ") td.sehinname").text();
                            arr.some(function (v, i) {
                                if (v == targetName) {
                                    arr.splice(i, 1);
                                    arr2.splice(i, 1);
                                }
                            });

                            shi.val(arr.join("\t"));
                            shi2.val(arr2.join("\t"));

                            $("#csvtable tr:eq(" + (row) + ")").remove()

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

                            var row2 = $("#csvtable tr").index(this);
                            $("#dialog input[name='hid_row2']").val(row2);

                            $('#dialog input[name="dlg_sehinnum"]').val(s2);
                            $("#dialog").dialog("open");
                         });

            $(document).on("click"
                         , "#csvtable tr.addcsv"
                         , function () {
                             alert("ファイル取込データは、csvファイルから修正してください。");
                         });

            $("#dialogpreview").dialog({
                autoOpen: false,
                width: 600,
                modal: true,
                overlay: "background-color: red; opacity: 0.5",
                open: function (event, ui) { $(".ui-dialog-titlebar-close").hide(); },
                buttons: [
                    {
                        text: "更新",
                        click: function () {
                            var row = $("#dialog input[name='hid_row2']").val();

                            var s = $('#dialog input[name="dlg_sehinname"]').val();
                            var s2 = $('#dialog input[name="dlg_sehinnum"]').val();
                            s = s.trim();
                            if (s.length == 0) {
                                $("#dialogerrmsg").text("賞品名を入力してください。");
                                return;
                            }
                            var sehin = $("#csvtable tr:eq(" + (row) + ") td:eq(0)").text();
                            if (sehin != s.trim()) {
                                var ll = $("#csvtable tr").length;
                                for (var i = 1; i < ll; i++) {
                                    if (s.trim() == $("#csvtable tr:eq(" + (i) + ") td:eq(0)").text()) {
                                        $("#dialogerrmsg").text("賞品名が重複しています。");
                                        return;
                                    }
                                }
                            }

                            s2 = s2.trim();
                            if (s2.length == 0) {
                                $("#dialogerrmsg").text("当選数を入力してください。");
                                return;
                            }
                            if (!/^[1-9]+[0-9]*$/g.test(s2) /*!parseInt(s2)*/) {
                                $("#dialogerrmsg").text("当選数を1以上の数値で入力してください。");
                                return;
                            }

                            var std = $($("#csvtable tr.addbtn td.sehinname")[row]);
                            var shi = $("input[name='hi_sehinname']");
                            var arr = shi.val().split("\t");

                            var shi2 = $("input[name='hi_sehinnum']");
                            var arr2 = shi2.val().split("\t");

                            var targetName = $("#csvtable tr:eq(" + row + ") td.sehinname").text();
                            arr.some(function (v, i) {
                                if (v == targetName) {
                                    arr[i] = s;
                                    arr2[i] = s2;
                                }
                            });

                            shi.val(arr.join("\t"));
                            shi2.val(arr2.join("\t"));

                            $("#csvtable tr:eq(" + (row) + ") td:eq(0)").text(s);
                            $("#csvtable tr:eq(" + (row) + ") td:eq(1)").text(s2);


                            $(this).dialog("close");
                        }
                    },
                    {
                        text: "キャンセル",
                        click: function () {
                            $(this).dialog("close");
                        }
                    },
                    {
                        text: "削除",
                        click: function () {
                            var row = $("#dialog input[name='hid_row2']").val();

                            //$("#csvtable tr:eq(" +(row) + ")").remove()
                            //$(this).dialog("close");
                            //return;

                            var s = $('#dialog input[name="dlg_sehinname"]').val();
                            var std = $($("#csvtable tr.addbtn td.sehinname")[row]);
                            var shi = $("input[name='hi_sehinname']");
                            var arr = shi.val().split("\t");

                            var shi2 = $("input[name='hi_sehinnum']");
                            var arr2 = shi2.val().split("\t");

                            var targetName = $("#csvtable tr:eq(" + row + ") td.sehinname").text();
                            arr.some(function (v, i) {
                                if (v == targetName) {
                                    arr.splice(i, 1);
                                    arr2.splice(i, 1);
                                }
                            });

                            shi.val(arr.join("\t"));
                            shi2.val(arr2.join("\t"));

                            $("#csvtable tr:eq(" + (row) + ")").remove()

                            $(this).dialog("close");
                        }
                    }
                ]
            });

            //
            $("#txt_obonum").focusout(function () {
                //応募数
                var obonum = $("#txt_obonum").val().trim();
                obonum = obonum.replace(/[０-９]/g, function (s) {
                    return String.fromCharCode(s.charCodeAt(0) - 0xFEE0);
                });

                if (obonum != "") {
                    if (!/^[1-9]+[0-9]*$/g.test(obonum) || parseInt(obonum) < 1 || parseInt(obonum) > 10000) {
                        alert("応募可能数は空白または、1以上の数値を入力してください。");
                        $("#txt_obonum").val("");
                        $("#txt_obonum").focus();
                        return false;
                    }
                    $("#txt_obonum").val(parseInt(obonum));
                }
                $("#txt_obonum").val(obonum);

            });
        });

        function ondialogpreview() {
            $("#dialogpreview").dialog("open");
        }

        function IsArrayExists(array, value) {
            // 配列の最後までループ
            for (var i = 0, len = array.length; i < len; i++) {
                if (value == array[i]) {
                    // 存在したらtrueを返す
                    return true;
                }
            }
            // 存在しない場合falseを返す
            return false;
        }

        function upload(evt) {
            if (!isFileUpload()) {
                console.log('お使いのブラウザはファイルAPIがサポートされていません');
            } else {
                var data = null;
                var file = evt.target.files[0];
                reader = new FileReader();
                //reader.readAsBinaryString(file);
                reader.readAsText(file, 'shift-jis');
                //reader.readAsArrayBuffer(file);
                reader.onload = function (event) {
                    var result = event.target.result;
                    var sjisArray = str2Array(result);
                    var uniArray = sjisArray;// Encoding.convert(sjisArray, 'UNICODE', 'SJIS');
                    var r1 = Encoding.codeToString(uniArray);

                    //賞品名重複チェック
                    
                    var r11 = r1.replace("\t","").replace(/\n$/g, "")
                    var r11arr = r11.split("\n");//[0].split(",")[0]
                    var r11arr2 = new Array();
                    var r11arr3 = new Array();
                    var r11arr4 = new Array();
                    var commaflag =false;
                    for (var i = 0; i < r11arr.length; i++) {
                        var tmp1 = r11arr[i].split(",")[0];
                        var tmp2 = r11arr[i].split(",")[1];
                        tmp2 = tmp2.replace("\r", "").replace("\n", "");
                        tmp2 = tmp2.replace(/[０-９]/g, function (s) { return String.fromCharCode(s.charCodeAt(0) - 0xFEE0); });
                        var tmp3 = r11arr[i];
                        if (1 < (tmp3.match(new RegExp(",", "g")) || []).length) {
                            commaflag = true;
                        }

                        if (i > 0) {
                            var dblflg = false;
                            for (var s = 0; s < r11arr2.length; s++) {
                                if (tmp1 == r11arr2[s]) {
                                    r11arr3.push(r11arr2[s]);
                                    break;
                                }
                            }
                        }
                        if( dblflg == false  ){
                            r11arr2.push(tmp1);
                        }
                        if (!/^[1-9]+[0-9]*$/g.test(tmp2)){ //parseInt(tmp2) < 1 || isNaN(parseInt(tmp2)) ) {
                            r11arr4.push(tmp2);
                        }
                    }
                    
                    if (commaflag == true) {
                        alert("csvファイルフォーマットが不正です。");
                        $("#FileUpload1").val("");
                        return;
                    }

                    //重複あり
                    var almsg = "";
                    if (r1 == "") {30
                        almsg += "CSVファイルデータが存在しません。\n\n";
                    } else {
                        if (r11arr3.length > 0) {
                            almsg += "賞品名が重複しています。\n\n" + r11arr3.join("\n") + "\n\n";
                        }
                        if (r11arr4.length > 0) {
                            almsg += "当選数に数値以外または、0以下が入力されています。\n\n" + r11arr4.join("\n"); //String.fromCharCode(13) + String.fromCharCode(10));//"\n");
                        }
                    }
                    if (almsg != "") {
                        alert(almsg);
                        $("#FileUpload1").val("");
                        return;
                    }

                    var r2 = r11.replace(/\n/g, "</td></tr>\n<tr class='addcsv'><td class='sehinname' >");
                    var r3 = r2.replace(/,/g, "</td><td class='sehinnum'>");
                    //r3.replace(/<tr>$/g, "");
                    var r4 = "<table id='csvtable' class='table table-striped table-bordered table-hover table-condesed table-responsive'><tbody class='scrollBody'><tr><th scope='col' style='width:525px;'>賞品名</th><th scope='col'>当選数</th></tr><tr class='addcsv' ><td class='sehinname'>" + r3 + "</td></tr></table>"
                    //var table = createTableFromArray(result);//uniArray);
                    // divにテーブルを挿入
                    
                    if ($("#csvtable").length == 0) {
                        $("#view").empty();
                        $("#view").append(r4);//table);
                        $("#l_preview").text("プレビュー");
                    } else {
                        $("#csvtable tbody > tr.addcsv").remove();
                        $("#csvtable tbody > tr:first").after("<tr class='addcsv'><td class='sehinname' >" + r3 + "</td></tr>");
                    }

                    $("#csvtable .sehinnum").each(function () {
                        var s2 = $(this).text();
                        s2 = s2.replace(/[０-９]/g, function (s) { return String.fromCharCode(s.charCodeAt(0) - 0xFEE0); });
                        $(this).text(s2)
                    });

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
            var d = $("#csvtable td.sehinname");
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
            var name = $("#shohinname").val().replace("\t","").trim();
            var num = $("#shohinnum").val().replace("\t", "").trim();
            if (name == "" || num == "") {
                alert("賞品名、当選数を入力してください。");
                $("#shohinname").focus();
                return;
            } else {
                num = num.replace(/[０-９]/g, function (s) { return String.fromCharCode(s.charCodeAt(0) - 0xFEE0); });  
                if (!/^[1-9]+[0-9]*$/g.test(num)) {
                    alert("当選数は1以上の数値を入力してください。");
                    $("#shohinnum").val("");
                    $("#shohinnum").focus();
                    return;
                } else if (parseInt(num) < 1) {
                    alert("当選数は1以上の数値を入力してください。");
                    $("#shohinnum").val("");
                    $("#shohinnum").focus();
                    return;
                }

                var d = $("#csvtable td.sehinname");
                var ar = new Array();
                var flg = true;
                d.each(function (i) {
                        ar[ar.length] = $(this).text();
                });

                if ($.inArray(name, ar) != -1) {
                    alert("賞品名が重複しています。");
                    $("#shohinname").focus();
                    return;
                }

            } 
            $("#shohinname").val(name);
            $("#shohinnum").val(num);

            

            var $table;
            if($("#csvtable").length == 0){
                $table = $("<table id='csvtable' class='table table-striped table-bordered table-hover table-condesed table-responsive'>");
                $tbody = $("<tbody class='scrollBody'><tr><th scope='col' style='width:530px;'>賞品名</th><th scope='col'>当選数</th></tr>");
                $table.append($tbody);
                $("#view").empty();
                $("#view").append($table);//table);

                $("#csvtable tbody > tr:first").after("<tr class='addbtn' ><td class='sehinname' style='width:300px;'>" + name + "</td><td class='sehinnum'>" + num + "</td></tr>");
                $("#l_preview").text("プレビュー");
            }else{
                $("#csvtable tbody > tr:first").after("<tr class='addbtn' ><td class='sehinname' style='width:300px;'>" + name + "</td><td class='sehinnum'>" + num + "</td></tr>");
            }

            $("#shohinname").val("");
            $("#shohinnum").val("")
            
            //hiddntextに保存
            $("#shohinname").focus();

            if ($("input[name='hi_sehinname']").length == 0) {
                $('<input />').attr('type', 'hidden')
                                .attr('name', 'hi_sehinname')
                                .attr('value', name)
                                .appendTo('#form1');

                $('<input />').attr('type', 'hidden')
                                .attr('name', 'hi_sehinnum')
                                .attr('value', num)
                                .appendTo('#form1');
            } else {
                var sname = $("input[name='hi_sehinname']");
                var snum = $("input[name='hi_sehinnum']");
                sname.val(sname.val() + "\t" + name);
                snum.val(snum.val() + "\t" + num);
            }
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
                alert("抽選締切日を確認してください。");
                $("#txt_chusenday").focus();
                return false;
            } else if (-1 == compare2now(chusenday)) {
                alert("抽選締切日に過去の日付が選択されています。");
                $("#txt_chusenday").focus();
                return false;
            }
            //画像チェック

            $("#txt_chusenday").val(chusenday);
            //応募数
            var obonum = $("#txt_obonum").val().trim();
            obonum = obonum.replace(/[０-９]/g, function (s) {
                return String.fromCharCode(s.charCodeAt(0) - 0xFEE0);
            });

            if (obonum != "") {
                if (!/^[1-9]+[0-9]*$/g.test(obonum) || parseInt(obonum) < 1 || parseInt(obonum) > 10000) {
                    alert("応募可能数は空白または、1以上の数値を入力してください。");
                    $("#txt_obonum").focus();
                    return false;
                }
                $("#txt_obonum").val(parseInt(obonum));
            }
            $("#txt_obonum").val(obonum);
            //賞品数 > 0
            //テーブル行数
            if ($("#csvtable tbody td").length == 0) {
                alert("賞品はひとつ以上追加してください。");
                $("#shohinname").focus();
                return false;
            }
            var shohinarr = [];
            if (!checkdbl(shohinarr)) { //賞品名重複チェック
                var msg = shohinarr.join("\n");
                alert("賞品名が重複しています。\n\n" + msg);
                return false;
            }

            prevshow();
        }

        //
        function on_submit_click()
        {
            $("#con1").hide();
            setTimeout(
                function ()
                {
                    $('.modal-overlay').css({ 'display': 'none' });
                }
                , 3000);
        }
        //del image
        function del_image() {
            $('#delbutton').remove();
            $('#rr').empty();
            $('#rr2').empty();

            $('#imagefileid').empty();
            //input type=file 再生成
            $('#imagefileid').append('<input type="file" name="file" id="file" class="form-control" multiple="multiple" name="file2[]" style="border-style:None;" />');

            $('#file').on('change',
           function () {

               $('#rr').empty();
               $('#rr2').empty();

               if (this.files.length > 3) {
                   alert("登録できる画像数は最大3個です！");

                   return;
               }

               //画像以外はエラー
               for (var ii = 0; ii < this.files.length; ii++) {
                   //set file nmae 
                   //$('#rr2').append('<td>' + this.files[ii].name + '</td>');

                   var tp = this.files[ii].type;
                   if (tp != "image/png" && tp != "image/jpeg" && tp != "image/gif" && tp != "application/pdf") {
                       alert("登録できるファイルは、JPEG,PNG,GIF,PDFファイルのみです。");
                       return;
                   }
               }
               //削除ボタン作成
               $('#delbutton').remove();
               $('#imgupt').prepend('<tr id="delbutton"><td style="padding:10px;"><input type="button" onclick="del_image()" value="削除" /></td></tr>');

               var cnt1 = 0;
               for (var i = 0; i < this.files.length; i++) {
                   var filex = this.files[i];
                   //pdfarr[i] = filex.type;

                   fr = new FileReader();
                   fr.readAsDataURL(filex);

                   fr.onload = (function (theFile) {
                       return function (e) {
                           var td = $('<td>');
                           var ank = $('<a download>');
                           console.log(theFile.name);
                           ank.attr('href', e.target.result);
                           var dtype = e.target.result.split(";")[0];
                           if (dtype != "data:application/pdf") {
                               ank.attr("data-lightbox", "example-set");
                               ank.addClass("example-image-link");
                           }
                           var img = $('<img id="imgup">');
                           if (dtype != "data:application/pdf") {
                               img.attr('src', e.target.result);
                           } else {
                               img.attr('src', "img/pdf.png");
                           }
                           //img.css('height','160px');
                           //img.css('width', 'auto');
                           img.addClass("example-image");
                           //img.css('width', '160px');
                           ank.append(img);
                           td.append(ank);
                           $('#rr').append(td);
                           $('#rr2').append('<td>' + theFile.name + '</td>');
                           cnt1++;
                       };
                   })(filex);

               }
           });
        }

        //iframe open pdf load
        function apdf_click(i) {
            var obj = imgarr[i];
            var win = window.open();
            var fileURL = URL.createObjectURL(obj);
            win.document.write('<iframe src="' + fileURL + '" frameborder="0" style="border:0; top:0px; left:0px; bottom:0px; right:0px; width:100%; height:100%;" allowfullscreen></iframe>');
        }


    </script>
    <script type="text/javascript">

</script>
    <title></title>
</head>
<body >

    <form id="form1" runat="server">
         <div class="alert alert-success" role="alert">
            <strong style="font-size: large"><a href="chusen.aspx">抽選システム</a> </strong> 
             <p class="text-right">
                 <font style="font-size:9pt; float:right">
                    <i class="xyz2"></i>ユーザー名：
                    <b><span id=""><%=username%></span></b>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                 </font>
             </p><br />
        </div>

        <table align="Center"  style=" width:700px; border-collapse:collapse; " class="auto-style1">

            <tr>
                <td >対象者</td>
                <td><label id="taishosya" class="form-control">
                        <asp:CheckBox ID="chk_sesyain" runat="server" Text="正社員・契約・ポケトーク社" CssClass="checkbox-inline" onclick="on_check_taishosya($(this))"/>
                        <asp:CheckBox ID="chk_albaito" runat="server" Text="アルバイト" CssClass="checkbox-inline"  onclick="on_check_taishosya($(this))"/>
                        <asp:CheckBox ID="chk_haken" runat="server" Text="派遣"  CssClass="checkbox-inline" onclick="on_check_taishosya($(this))"/>
                        <asp:CheckBox ID="chk_gyomu" runat="server" Text="業務委託"  CssClass="checkbox-inline" onclick="on_check_taishosya($(this))"/>
                    </label>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr><td>&nbsp;</td><td class="small">※[社員コード先頭一文字] <span style="color:red">E</span>:正社員   <span style="color:red">P</span>: 契約   <span style="color:red">A</span>: アルバイト   <span style="color:red">H</span>:派遣   <span style="color:red">I</span>:業務委託 <span style="color:red">S</span>:ポケトーク社</td><td>&nbsp;</td></tr>
            <tr><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
            <tr>
                <td>抽選名</td>
                <td><asp:TextBox ID="txt_chusenname" runat="server" CssClass="form-control"></asp:TextBox></td>
                <td><asp:Label ID="l_chk_chusenme" runat="server"></asp:Label></td>
            </tr>
            <tr><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
            <tr>
                <td>抽選締め切り</td>
                <td><asp:TextBox ID="txt_chusenday" runat="server" CssClass="form-control"></asp:TextBox></td>
                <td><asp:Label ID="l_chk_chusen_day" runat="server"></asp:Label></td>
            </tr>
            <tr><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>

            <tr>
                <td>説明</td>
                <td><asp:TextBox ID="txt_setume" runat="server" TextMode="MultiLine" CssClass="form-control" Columns="40" Rows="10"></asp:TextBox></td>
                <td><asp:Label ID="l_chk_setume" runat="server"></asp:Label></td>
            </tr>
            <tr><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
            
            <tr>
                <td>画像</td>
                <td id="imagefileid">
                    <asp:FileUpload multiple="multiple" ID="file" runat="server" CssClass="form-control" BorderStyle="None" />
                </td>
                <td><asp:Label ID="l_img" runat="server"></asp:Label></td>
            </tr>
            <tr><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>

            <tr><td>&nbsp;</td>
                <td style=" "><%-- border:solid #CCCCCC 1px ; --%>
                    <table id="imgupt" style="">
                        
                        <tr id="rr" >

                        </tr>
                        <tr id="rr2" >

                        </tr>
                    </table>
                </td>
                <td>&nbsp;</td>

            </tr>

            <tr><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
            <tr>
                <td>応募可能数</td>
                <td><asp:TextBox ID="txt_obonum" runat="server" Width="100px" CssClass="form-control ime"></asp:TextBox>※設定しない場合は上限無しになります。</td>
                <td><asp:Label ID="l_chk_obo" runat="server"></asp:Label></td>
            </tr>
            <tr><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
            <tr>
                <td>賞品登録
                </td>
                <td><div class="form-inline">
                        <div> 賞品名
                          <input type="text" id="shohinname" class="form-control"  style="width:200px"/>
                        </div>
                        <div>当選数
                           <input type="text" id="shohinnum" class="form-control ime" style="width:100px"/>
                          <input type="button" id="btn_shohinadd" class="btn btn-info" value="追加" onclick="btn_shohin()"/>
                        </div>
                    </div>
                </td>
                <td>&nbsp;</td>
            </tr>

            <tr><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
            <tr>
                <td>CSVファイル
                    <div>
                        <a href="csv/ファイル.csv">※csvサンプル</a>
                    </div>
                </td>
                <td><asp:FileUpload ID="FileUpload1" Width="400px" runat="server" OnInit="upload_init" CssClass="form-control" BorderStyle="None" OnLoad="upload_load" />
                </td>
                <td><asp:Label ID="l_chk_CSV" runat="server" ></asp:Label></td>
            </tr>
            <tr><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>


            <tr>
                <td><asp:Label ID="l_preview" runat="server" Text=""></asp:Label></td>
                <td><div id="view"></div>
                </td>
                <td></td>
            </tr>

        </table>

        <hr />
        <div style="">
        <table align="Center"  style="text-align:center; width:604px;border-collapse:collapse; " class="auto-style1">

            <tr>
                <td><!--
                    <asp:Button ID="btn_back" runat="server" Text="戻る" OnClick="btn_back_click" />
                    -->
                    <a class="btn btn-info" href="chusen.aspx">戻る</a>
                </td>
                <td>
                    <%--<input id="btn_pre" type="button" class="btn btn-info" value="プレビュー" onclick="ondialogpreview()"/>--%>
                    <a data-target="con1" class="modal-open btn btn-info" onclick="return on_submit()" >確認</a>
                </td>
                <td>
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
        </div>
        
        <%-- ■■■プレビューダイアログ開始■■■ --%>
        <div id="con1" class="modal-content">
            <p></p>
            <div style="width:100%" class="" >
                <strong>※以下の内容で登録します。よろしいですか？</strong>
            </div> 
            <br />
            <table style="width:100%; border-collapse:collapse; " class="auto-style1" >
                <tr>
                    <td style="width:25%">抽選名</td>
                    <td  style="width:75%"><input type="text" style="width:100%;border-style:none;background-color:snow;" id="prev_lbl_chusenname" disabled="disabled" /></td>

                </tr>                
                <tr><td>&nbsp;</td><td>&nbsp;</td></tr>
                <tr>
                    <td>抽選締め切り</td>
                    <td><input type="text"  id="prev_lbl_simekiriday" style="width:60%;background-color:snow;border-style:none" disabled="disabled" /></td>

                </tr>
                <tr><td>&nbsp;</td><td>&nbsp;</td></tr>
                <tr>
                    <td>説明</td>
                    <td><textarea id="prev_lbl_setume" style="width:100%;height:100px;border-style:none;background-color:snow;" disabled="disabled" ></textarea></td>

                </tr>
                 <tr><td>&nbsp;</td><td>&nbsp;</td></tr>
                <tr>
                    <td>
                    </td>
                    <td ><a id="precloseid" class="modal-close btn btn-info">戻る</a>
                        <asp:Button class="btn btn-info" ID="btn_submit" runat="server" OnClick="btn_submit_click" Text="登録する"  OnClientClick="on_submit_click()" />
                    </td>
                </tr>
            </table>
        </div>
        <%-- ■■■プレビューダイアログ終了■■■ --%>

    </form>
<!--1ダイアログを準備-->
         <div id="dialog" title="賞品修正" class="form-inline">
        <p>
            <p id="dialogerrmsg" style="color:red"></p>
            賞品名：<input type="text" name="dlg_sehinname" class="form-control" /><br />
            当選数：<input type="text" name="dlg_sehinnum" class="form-control ime" />
        </p>
        <input type="hidden" name="hid_row"/>
        <input type="hidden" name="hid_row2"/>
    </div>
<!--1ダイアログを準備-->
         <div id="dialogpreview" title="賞品修正" class="form-inline">
        <p>
            a賞品名：<input type="text" name="dlg_sehinname" class="form-control" /><br />
            b当選数：<input type="text" name="dlg_sehinnum" class="form-control ime" />
        </p>
        <input type="hidden" name="hid_row"/>
        <input type="hidden" name="hid_row2"/>
             <br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br />
    </div>
</body>
</html>
