<html>
<!-- -------------------- w4kotd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4KOTD" D ^%W1ARG,^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W4KOTD" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1proc.jsp" %>

function Submit()
{
   var Tbl=GetId("TblPrm")
   var prm="w4kotd.Submit;"
   var i,inner,idinner,vl,iddat,idtm

   for ( i=0 ; i<Tbl.rows.length; i++)
    {
      idinner="TXT"+(i+1)
      vl=GetVl(idinner)
      prm=prm+ClWeb(U2L(vl))+";"
     }
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4KOTD(PRM)' varName='PRM' varValue='prm' />  
   Back()
} 

function Back()
{
  if ( BackHref("HRFB" ) )  return
  self.location.replace("w4sysprm.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1HD("DOWNHEADERDEFINITION")' />

  <m:exec expr='D ^W4KOTD' />
  <br />
  <table width="20%" dir="<m:out expr='$$^%W1DIR' />" >
    <tr>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 
  </table>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































