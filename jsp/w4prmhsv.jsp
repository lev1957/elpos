<html>
<!-- -------------------- w4prmhsv.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4PRMHSV" D ^%W1ARG,^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W4PRMHSV" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1proc.jsp" %>

function Submit()
{
   var Tbl=GetId("TblPrm")
   var prm="w4prmpc.Submit;"
   var i,inner,idinner,vl,iddat,idtm

   for ( i=0 ; i<Tbl.rows.length; i++)
    {
      inner=Tbl.rows[i].cells[1].innerHTML
      idinner=ParseTxt(inner,"id=",2,2)
      idinner=ParseTxt(idinner,'\"',2,2)
      vl=GetVl(idinner)
      //alert("inner="+inner+"  idinner="+idinner+"  vl="+vl)
      prm=prm+idinner+"="+vl+";"
     }
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4PRMHSV(PRM) W 1' varName='PRM' varValue='prm' />  

   self.location.replace("w4prmhtn.jsp?JB="+GetJB())

} 

function Back()
{
   if (BackHref("HRFBACK") ) return

   self.location.replace("w4sysprm.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1HD("HASHAVSHEVETPARAMETERS")' />

  <m:exec expr='D ^%W1FREPA("W4PRMHSV")' />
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


















































































































































































