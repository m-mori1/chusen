<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="chusen.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>

    <script src="js/jquery.js"></script>
    <script src="js/lightbox.js"></script>
    <link href="css/lightbox.css" rel="stylesheet" />


    <title></title>
    <style type="text/css">
        table {
            width: 600px;
            border-style:solid;
            border-color:red;
            border-width:1px;       
        }
        table td {
            width:30%;
            height:100px;
            text-align: center;
        }
       /*a {
    		width: auto;
            height:auto;
       }*/
        img {
            width:auto;
            height:auto;
            max-height:100%;
            max-width:100%;
        }
    </style>
        <script>
        $(document).ready(function () {
            $('#upload').click(function () {
                $('#file').click();
                //$('#file').on('change', setImage);
                
            });
            $('#file').on('change', 
            function () {
                for (var i = 0; i < this.files.length; i++) {
                    var file = this.files[i];
                    fr = new FileReader();
                    fr.onload = function (e) {
                        var td = $('<td>');
                        var ank = $('<a>');
                        ank.attr('href', e.target.result);
                        ank.attr("data-lightbox","example-set");
                        ank.addClass("example-image-link");
                        var img = $('<img>');
                        img.attr('src', e.target.result);
                        //img.css('height','160px');
                        //img.css('width', 'auto');
                        img.addClass("example-image");
                        //img.css('width', '160px');
                        ank.append(img);
                        td.append(ank);
                        $('#rr').append(td);
                    };
                    fr.readAsDataURL(file);
                }
            }
            );
        });

    </script>  
</head>
<body>
     <form id="form2" runat="server">
            <input type="file" accept="image/jpeg, image/gif, image/png" id="file" name="files[]" multiple="multiple" />

        <div>

            <div id="upload">撮影済選択</div>
            <div id="results">
             <table >
               <tr id="rr" >
           
               </tr>
             </table>
            </div>
        </div>

        <asp:Button ID="Button1" runat="server" Text="保存" />
    </form>

    <%--<form id="form1" runat="server">--%>
    <div>
    
        <table class="auto-style1">
            <tr>
                <td >&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <a href="img/xxxxx.png">
                        <img src="img/xxxxx.png" />
                    </a>
                </td>
                <td>&nbsp;<img src="img/xx.png" /></td>
                <td>&nbsp;<img src="img/vvvvvvvv.png" /></td>
            </tr>
        </table>
    </div>
    <%--</form>--%>
</body>
</html>
