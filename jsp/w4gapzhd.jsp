<html>
<!-- -------------------- w4gapzhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D INIT^W4GAPZ' />

<script>

<%@ include file="w1proc.jsp" %>

function MeDat()
{
}

function AdDat()
{
}

function Submit()
{
   if ( DatVld("MEDAT")===false ) return ; 
   if ( DatVld("ADDAT")===false ) return ; 

   <m:if expr='+$G(%ARG("START"))=0'>
   PutHrf("REPBACK-S",parent.location.href)
   </m:if>

   var prm="w4gapzhd.Submit;"
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","GAPZREPORT") W 1' varName='PRM' varValue='prm' />
   var to="w4gapzreport.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")
   var j 
   var days=""
   var el,vl
   for ( j=1 ;j<8 ; j++ )
   {
    el=GetId("day"+j)
    vl="1"
    if ( el !== null && el !== undefined ) vl=(el.checked?"1":"0")
    days=days+vl
   }
   to=to+"&REPDAYS="+days

   //alert("to="+to)
   parent.rep.location.replace(to)
   self.location.replace(self.location.href+"&WAIT=1")
} 

function Back()
{
   if ( BackHref("HRFB",parent) ) return ;
   parent.location.replace("w4reports.jsp?JB="+GetJB())
} 

function OnLoad()
{
 <m:if expr='$G(%ARG("START"))'>
  Submit()
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("GAPZREPORT")' />

   </td>
  </tr>
  </table>

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <m:if expr='+$$1024^W4WDSCR=0'>
      <td width="20%">&nbsp;</td>
      </m:if>

      <td dir="LTR""><m:exec expr='D ^%W1DAT("MEDAT",MEDAT,$$^%W1DICT("FROMDATE"))' /> </td>
      <td dir="LTR"><m:exec expr='S %W1DAT("=")="" D ^%W1DAT("ADDAT",ADDAT,$$^%W1DICT("UNTILDATE"))' /> </td>
      <td>&nbsp;</td>
      <td width=""40%"">
       <m:exec expr='D DAYS^W4GRPHMP' />
      </td>

      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>
 </m:if>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































