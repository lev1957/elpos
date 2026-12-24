<html>
<!-- -------------------- w4boncvg.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4PIC4GR")' />
</m:if>
<m:exec expr='D ^W3CSS,^W4CSS' />

<head>
<script>
<%@ include file="w1procg.jsp" %>

function OnClickColor(ev,idto)
{
 var ifrc=GetId("ifrc")

 if ( typeof idto == 'undefined' ) return
 if ( idto == "" ) return
 
 var crd=GetMouseXY(ev)
 //alert("crd="+crd)
 var x=ParseTxt(crd,";",1,1)
 var y=ParseTxt(crd,";",2,2)
 y=y>300?+y-180:+y+20

 var vl=GetVl(idto)

 var to="w4clrpck.jsp?JB="+GetJB()+"&CUR="+vl+"&IDTO="+idto+"&IDPREVIEW="+idto
 ifrc.src=to

 ifrc.style.top=y
 ifrc.style.left="50%"
 ifrc.style.width="200px"
 ifrc.style.height="250px"
 ifrc.style.zIndex=100
 ifrc.style.visibility="visible"
}

function CloseColor()
{
 GetId("ifrc").style.visibility="hidden"
}

function Submit()
{
 var i,vl,a,prm,Id,el,tdi

 prm="w4boncvg.Submit0"
 a=<m:serverExec expr='K @$$^W4GL("W4BONCVG") W 1' varName='PRM' varValue='prm' />

 var t=GetId("TblCvg")

 for ( i=1; i<t.rows.length ; i++ )
 {
  tdi=t.rows[i].cells[1]
  el=tdi.querySelector("input") 
  if ( el !== null )
  {
   Id=el.id
   if ( Id !== "" )
   {
    vl=GetVl(Id)
     prm="w4boncvg.Submit;"+Id+";"+vl 
     a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4BONCVG(PRM)' varName='PRM' varValue='prm' />
   } // -- Id !== ""
  } // -- el !== null
 }// -- for

 Back()
}

function Back()
{
 BackHref("HRFB")
}

function OnLoad()
{
}

</script>
</head>
<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST','ifr')" >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("FRAMECOLOR4GROUPS")' />

   </td>
  </tr>
  </table>
 </div>

 <m:exec expr='D ^W4BONCVG' />


 <iframe name="cwindow" id="ifrc" class="ifr"></iframe>

</body>
</m:session>
</html>

