<html>
<!-- -------------------- w4kvzrephd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=$S($$GET^%W1PRM("W4LKH"):+$H,1:P1DZ)' />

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
   PutHrf("REPBACK",parent.location.href)
   var prm="w4kvzrephd.Submit;"
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","GROUPREPORTPERMONTH") W 1' varName='PRM' varValue='prm' />

   var to="w4kvzreport.jsp?JB="+GetJB()+"&YY="+GetVl("YY")+"&MM1="+GetVl("MM1")+"&MM2="+GetVl("MM2")+"&SHOW=.5"
   var vl,days=""
   for ( i=1 ; i < 8 ; i++ )
   {
     vl=GetVl("day"+i)
     if ( vl !=1 ) vl=0
     days=days+vl+""
   }
   to=to+"&DAYS="+days

   parent.rep.location.replace(to)

   var to=self.location.href+"&WAIT=1"
   //alert("to="+to)
   self.location.replace(to)
} 

function Back()
{
   if ( BackHref("HRFB",parent) ) return ;
   parent.location.replace("w4reports.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center" dir="<m:out expr='$$^%W1DIR' />" > 
 <m:exec expr='D ^%W1HD("GROUPREPORTPERMONTH")' />

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="90%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>

      <td ><m:exec expr='D SELYY^W4KVZREP' /> </td>
      <td ><m:exec expr='D SELMM^W4KVZREP("MM1","FROMMONTH")' /> </td>
      <td ><m:exec expr='D SELMM^W4KVZREP("MM2","TOMONTH")' /> </td>
      <td width=""40%"">
       <m:exec expr='D DAYS^W4GRPHMP' />
      </td>
      <td>&nbsp;</td> 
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


















































































































































































