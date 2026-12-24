<html>
<!-- -------------------- w4parnew.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4PARNEW")' />
</m:if>
<m:exec expr='D ^W3CSS' />

<head>
<script>
<%@ include file="w1proc.jsp" %>

var t
function Find(idel,glb)
{
 //alert("el="+el)
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")

 var to="w4findtb.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL=PAR"
 fr.src=to

 fr.style.left="<m:out expr='$$^W4KF(210)' />px"
 fr.style.width="<m:out expr='$$^W4KF(250)' />px"
 fr.style.height="<m:out expr='$$^W4KF(280)' />px"
 fr.style.top="<m:out expr='$$^W4KF(250)' />px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Submit()
{
   var Tbl=GetId("TblPrm")
   var to="w4parnew.jsp?JB="+GetJB()+"&FIRST=1"

   to=FrmAsk(Tbl,to)

   if (+GetVl("ADPAR")<+GetVl("MEPAR") )
   {
    MsgA("RANGENOTVALID")
    document.getElementById("MEPAR").focus()
    return;
   }

   var shift=+GetVl("SHIFT")
   if ( shift == 0 )
   {
    MsgA("SHIFTINVALID")
    document.getElementById("SHIFT").focus()
    return;
   }

   if ( shift < 10000 && shift > 0 )
   {
    MsgA("SHIFTMINIMUM",10000)
    document.getElementById("SHIFT").focus()
    return;
   }

   self.location.replace(to)
}

function Back()
{
 <m:if expr='+$G(%ARG("SHIFT"))=0'>
  BackHref("HRFB")
  return
 </m:if>
 var to="w4parnew.jsp?JB="+GetJB()+"&FIRST=1"
 self.location.replace(to)
}

var twait,t1sh
function WaitBar()
{
 var prm="w1proc.WaitBar;ENDITEMNUMBERSMOVING"
 var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) S A=+$$GETP^%W1PRM(PRM) W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( a == '1' )
 {
  clearTimeout(twait)
  GetId("work").style.visibility="hidden"
  return
 } 

 if ( a == '0' )
 {
   t1sh=t1sh+1
   var w=GetVl("work")
   if (w.length > 310 ) w = ""
   else w=w+"|" 
   GetId("work").value=w
   tcomp=setTimeout("WaitBar()",1000)
 } 
}

function ClickList(ind)
{
  var to="w4parnewprot.jsp?JB="+GetJB()+"&IND="+ind
  CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
}

function OnLoad()
{
 <m:if expr='$G(%ARG("SHIFT"))'>
  var work=GetId("work")
  if ( work !== null && work !== undefined )
  {
   work.style.visibility="visible"
  }
  //WaitBar()
  var divbut=GetId("divbut") 
  if ( divbut !== null && divbut !== undefined )
  {
   divbut.style.visibility="hidden"
  }

  ScrollMsgShow("ENDITEMNUMBERSMOVING")
  return
 </m:if> 

 GetId("MEPAR").focus() 
}

</script>
</head>

<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST','ifr')">
 <div align="center" dir="<m:out expr='$$^%W1DIR' />" >
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("MOVINGITEMNUMBERS")' />

   </td>
  </tr>
  </table>

 <m:if expr='+$G(%ARG("SHIFT"))=0' >
  <m:exec expr='D ^%W1FREPA("W4PARNEW")' />
  <br />
  <div align="center">
   <table width="20%" dir="<m:out expr='$$^%W1DIR' />" >
    <tr>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
    </tr> 
   </table>
   <br>
   <br> 
   <br>
   <m:exec expr='D LIST^W4PARNEW' />
  </div>
 </m:if>

 <m:if expr='$G(%ARG("SHIFT"))' >
  <br>
  <table id="TblMsg" dir="<m:out expr='$$^%W1DIR' />" >
   <tr><td>&nbsp;</td></tr> 
  </table>

  <div id="divbut" align="center">
   <m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' />
  </div>

  <m:exec expr='J ^W4PARNEW(JB,$G(%ARG("MEPAR")),$G(%ARG("ADPAR")),$G(%ARG("SHIFT")),(+$G(%ARG("NL"))=0))' />
 </m:if>
</div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































