<html>
<!-- -------------------- w4rstprm.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

function Find(idel,glb)
{
 //alert("el="+el)
 if ( typeof glb == 'undefined' ) { glb = "PAR" }
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL="+glb

 fr.src=to

 fr.style.left="210px"
 fr.style.width="300px"
 fr.style.height="420px"
 fr.style.top="150px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Par2Tbl()
{
}

function Submit()
{
   var Tbl=GetId("TblPrm")
   var prm="wtbinit.Submit;"+CrTblPrm(Tbl)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4RSTPRM(PRM)' varName='PRM' varValue='prm' />  
   //alert("a="+a)
   if ( a !== "OK" )
   {
    MsgA("DATAINVALID")
    GetId(a).select()
    GetId(a).focus()
    return
   }

   MsgA("DONE")
   Back()
} 

function Back()
{
   if ( BackHref("HRFB") ) return
   self.location.replace("w4sysprm.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>

     <m:out expr='$$^%W1DICT("RESTORANPARAMETERS")' />

   </td>
  </tr>
  </table>

  <m:exec expr='D ^%W1FREPA("W4RSTPRM")' />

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


















































































































































































