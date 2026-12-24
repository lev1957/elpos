<!-- -------------------- w1kaka.jsp ---------------- -->
<!DOCTYPE html>
<html lang="en">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<head>
    <title id='Description'>jqxEditor represents a ready-for-use HTML editor which can simplify web content creation or be a replacement of your HTML Text Areas.</title>
    <link rel="stylesheet" href="./jqw/styles/jqx.base.css" type="text/css" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
    <meta name="viewport" content="width=device-width, initial-scale=1 maximum-scale=1 minimum-scale=1" />
    <script type="text/javascript" src="./jqs/jquery-1.11.1.min.js"></script>
    <script type="text/javascript" src="./jqw/jqxcore.js"></script>
    <script type="text/javascript" src="./jqw/jqxbuttons.js"></script>
    <script type="text/javascript" src="./jqw/jqxscrollbar.js"></script>
    <script type="text/javascript" src="./jqw/jqxlistbox.js"></script>
    <script type="text/javascript" src="./jqw/jqxdropdownlist.js"></script>
    <script type="text/javascript" src="./jqw/jqxdropdownbutton.js"></script>
    <script type="text/javascript" src="./jqw/jqxcolorpicker.js"></script>
    <script type="text/javascript" src="./jqw/jqxwindow.js"></script>
    <script type="text/javascript" src="./jqw/jqxeditor.js"></script>
    <script type="text/javascript" src="./jqw/jqxtooltip.js"></script>
    <script type="text/javascript" src="./jqw/jqxcheckbox.js"></script>
    <script type="text/javascript" src="./jqs/demos.js"></script>

<script>
function OnLoad()
{
  var tx=$("#editor").jqxEditor('val')
  alert(tx)
}
</script>

</head>
<body onLoad='OnLoad()' >
    <script type="text/javascript">
        $(document).ready(function () {
            $('#editor').jqxEditor({
                height: "400px",
                width: "800px",
                rtl: true,
                tools: 'bold italic underline | font size | color background | left center right | print | image ',

                createCommand: function (name) {
                 switch (name) {
                  case "print":
                  return {
                           type: 'button',
                           tooltip: 'Print',

                           init: function (widget) {
                            widget.jqxButton({ height: 25, width: 40 });
                            widget.html("<span style='line-height: 23px;'>&#1496;</span>");
                           }, // end init

                           refresh: function (widget, style) {
                            // do something here when the selection is changed.
                           }, // -- end return

                          action: function (widget, editor) {
                            // return nothing and perform a custom action.
                            $('#editor').jqxEditor('print');
                          } // -- end action
                         } // -- end return
                    } // -- end switch
                } // -- end create command

            }); // -- end editor
        }); // -- end ready
    </script>

    <textarea name="editor" id="editor">
        &lt;b&gt;jqxEditor&lt;/b&gt; is a HTML text editor designed to simplify web content creation. You can use it as a replacement of your Textarea or you can create it from a DIV element. 
        &lt;br /&gt;
        &lt;br /&gt;
        Features include:
        &lt;br /&gt;
        &lt;ul&gt;
            &lt;li&gt;Text formatting&lt;/li&gt;
            &lt;li&gt;Text alignment&lt;/li&gt;
            &lt;li&gt;Hyperlink dialog&lt;/li&gt;
            &lt;li&gt;Image dialog&lt;/li&gt;
            &lt;li&gt;Bulleted list&lt;/li&gt;
            &lt;li&gt;Numbered list&lt;/li&gt;
        &lt;/ul&gt;
    </textarea>
</body>
</html>

