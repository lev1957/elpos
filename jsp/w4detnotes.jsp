<html>
<!-- ----------- w4detnotes.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<link rel="stylesheet" href="./jqw/styles/jqx.base.css" type="text/css" />
<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
<meta name="viewport" content="width=device-width, initial-scale=1 maximum-scale=1 minimum-scale=1" />

<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^W3CSS,^W4CSS' />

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
<%@ include file="w1procg.jsp" %>

function Submit(ord)
{
  var i
  var vl=$("#editor").jqxEditor('val')
  var prm="w4detnotes.Submit;"+ord
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) K @$$GL^W4DETNOT(PRM) W 1' varName='PRM' varValue='prm' />
  var lenbl=128
  var st=vl.substr(0,lenbl)
  while ( st.length !== 0 )
  {
    var prm="w4detnotes.Submit;"+ord+"~"+st
    //alert("prm="+prm) 
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4DETNOT(PRM)' varName='PRM' varValue='prm' />
    //alert("a="+a) 
    vl=vl.substr(lenbl,vl.length)
    st=vl.substr(0,lenbl)
  } 

  var prm="w4detnotes;Submit"
  var a=<m:serverExec expr='D PUT^%W1PRM("SAVEORD",1) W 1' varName='PRM' varValue='prm' />

  CorrColor(ord)
  Back()
}

function CorrColor(ord)
{
  var nom=ord
  if ( isNaN(nom.substr(0)) ) nom=nom.substr(1)
  var btn=GetId("corr"+nom,parent)
  //alert("nom="+nom+"  btn="+btn)
  if ( btn !== null && btn !== undefined )
  {
    var prm="w4detnotes.Submit-GET;"+ord
    //alert("prm="+prm)
    a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $D(@$$GL^W4DETNOT(PRM))' varName='PRM' varValue='prm' />
    //alert("a="+a)
    a=Trim(a)
    var clr="green"
    if ( +a > 9 ) clr="red"
    btn.style.color=clr
  }
}

function Delete(ord)
{
  var res=confirm(Txt4Msg("AREYOUSUREDELNOTES"))
  if ( !res ) return
  var prm="w4detnotes;"+ord
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) K @$$GL^W4DETNOT(PRM) D:($E(PRM)="L")=0 PUT^%W1PRM("SAVEORD",1) W 1' varName='PRM' varValue='prm' />

  CorrColor(ord)

  Back()
}

function Back()
{
  var hrf=self.location.href
  if ( hrf.indexOf('&WIN=IFR') > -1 )
  {
    parent.ifrHide("MUST")
    return
  }

  BackHref("HREF")
}

function OnLoad()
{
} 

function OnUnload()
{ 
} 
</script>

</head>
<body onLoad='OnLoad()' onUnload="OnUnload()" >
  <script type="text/javascript">
    $(document).ready(function () {
       $('#editor').jqxEditor({
           height: "600px",
           width: "1000px",
           <m:if expr='$$^%W1DIR="RTL"' >
            rtl: true,
            tools: 'print |  font size | color background | right center left | underline italic bold |',
           </m:if>
           <m:if expr='$$^%W1DIR="LTR"' >
           tools: 'bold italic underline | font size | color background | left center right | print ',
           </m:if>
           createCommand: function (name) {
               switch (name) {
                  case "print":
                  return {
                           type: 'button',
                           tooltip: 'Print',
 
                           init: function (widget) {
                             widget.jqxButton({ height: 23, width: 40 });
                             var tx="<span style='line-height: 23px;text-align:center'>Print&nbsp;</span>"
                             widget.html(tx);
                            }, // end init
  
                           refresh: function (widget, style) {
                            // do something here when the selection is changed.
                           }, // -- end refresh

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

 <m:exec expr='D ^W4DETNOT($G(%ARG("ORD")))' />

</m:session>
</body>
</html>



