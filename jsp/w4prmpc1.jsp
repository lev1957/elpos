<html>
<!-- -------------------- w4prmpc1.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S %ARG("SEARCH")=1 D ^%W1ARG,^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1proc.jsp" %>

function Submit()
{
   var Tbl=GetId("TblPrm")
   var prm="w4prmpc1.Submit;W4PRMPC1;"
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
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4PRMPC(PRM) W 1' varName='PRM' varValue='prm' />  
   setCookie("CHNTAB"+GetJB(),"",0)
   MsgA("DONE")

   <m:if expr='+$G(%ARG("TAB"))=0'>
    Back()
   </m:if>
} 

function Back()
{
 BackHref("HRFB")
}

function OnLoad()
{
 InputClickListener('CHNTAB',GetId("TblPrm"))
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1HD("BONPARAMETERSDEFINITION")' />

  <m:exec expr='D ^%W1FREPA("W4PRMPC1")' />
  <br />
  <table width="20%" dir="<m:out expr='$$^%W1DIR' />" >
    <tr>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <m:if expr='+$G(%ARG("TAB"))=0'>
       <td><m:exec expr='D ROUNDBUT^%W1JS("bck",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
      </m:if>
   </tr> 
  </table>
 </div>

 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































