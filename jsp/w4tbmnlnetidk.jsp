<html>
<head>
<!-- ---------------- W4TBMNLNETIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />

<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>

function Tbl()
{
 return GetId("Tbl")
}

function NewLine(el)
{
 //alert("nom="+nom)

 if ( typeof el == 'undefined' ) el="" 


 var tb=Tbl()
 var colj=tb.rows[0].cells.length

 if ( typeof nom == 'undefined' ) nom=tb.rows.length
 if ( nom == "" ) nom=tb.rows.length

 var sh,nextsh,nextid,newah ;
 if ( el == "" ) sh=tb.rows.length
 else ( sh=TbRowIndex(el)+1 )

 if ( sh  == null ) sh=tb.rows.length
 if ( sh > tb.rows.length ) sh=tb.rows.length

 var tr=tb.insertRow(sh)

  
 for (var j=0; j<colj; j++)
 { tr.insertCell(0) ; }

 var prm="w4itbmnlidk.NewLine;"+sh+";"
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$LINE^W4TBMNLN(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 tr.innerHTML=a

}

function DelRow(el)
{
 if ( typeof el == 'undefined' ) return
 var sh=TbRowIndex(el)
if ( sh == null ) return
 if ( sh<1 ) return

 var t=Tbl()
 if (sh >t.rows.length -1) return

 t.deleteRow(sh) 
} 

function VldMail(el)
{
  if ( typeof el == 'undefined' ) return
  if ( !el ) return

  var vl=el.value+""
  var ind1= vl.indexOf("@")
  var ind2= vl.indexOf(".")
  if( ind1 < 0 || ind2 < 0 || ind1 > ind2 )
  {
    MsgA("ERROR")
    setTimeout(function() { el.focus() },500)
    return
  }
}

function OnLoad()
{
 const textFields = document.querySelectorAll('input[type="text"]');

 textFields.forEach(function(textField) {
  textField.addEventListener('click', function(event) {
    setCookie("tbmnlnet"+GetJB(),"1",1)
  });
 });


 <m:if expr='+$D(@$$^W4GL("W4TBMNLN"))<10'>
  NewLine("")
 </m:if>
}

</script>
</head>

<body onMouseUp="ifrHide('MUST')" onLoad="OnLoad()" >
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<m:exec expr='D ^W4TBMNLN' />
</m:session>
</body>
</html>





