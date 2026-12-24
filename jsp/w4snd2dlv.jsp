<html>
<!-- -------------------- w4snd2dlv.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^W3CSS D ^%W1ARG' />
<m:exec expr='D:$G(MSD) PUT^%W1PRM("MSD",MSD)' />

<script>

<%@ include file="w1procg.jsp" %>


function Find(idel,glb)
{
 //alert("el="+el)
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")

 var to="w4findtb.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL=PAR"
 fr.src=to

 fr.style.left="210px"
 fr.style.width="250px"
 fr.style.height="280px"
 fr.style.top="250px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Submit()
{
   var Tbl=GetId("TblPrm")

   if (+GetVl("ADPAR")<+GetVl("MEPAR") && +GetVl("ADPAR") > 0 )
    {
      MsgA("RANGENOTVALID")
      document.getElementById("MEPAR").select()
      document.getElementById("MEPAR").focus()
      return;
    }

   if (+GetVl("ADKVZ")<+GetVl("MEKVZ") && +GetVl("ADKVZ") > 0 )
    {
      MsgA("RANGENOTVALID")
      document.getElementById("MEKVZ").focus()
      return;
    }

   var prm="w4snd2dlv.Submit;"+GetVl("MEDEP")+";"+GetVl("ADDEP")
   prm=prm+";"+GetVl("MEKVZ")+";"+GetVl("ADKVZ")
   prm=prm+";"+GetVl("MEPAR")+";"+GetVl("ADPAR")

   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D ^W4SNDDLV(PRM) W 1' varName='PRM' varValue='prm' />
  
   MsgA("DONE")
   Back()
} 

function Back()
{
   if ( BackHref("HRFB")) return
} 

function OnLoad()
{
  GetId("MEDEP").focus()
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("SEND2DLV")' />

   </td>
  </tr>
  </table>

  <m:exec expr='D ^%W1FREPA("SND2DLV")' />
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


















































































































































































