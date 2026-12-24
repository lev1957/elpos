<html>
<!--  --------------------- w4cardvw.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4CARDVW" D ^%W1ARG,^W3CSS,^W4CSS S HZM=$$GET^%W1PRM("HZM") I HZM<0&($$^W4ISORD(HZM)=0) D KILL^%W1PRM("HZM") K @$$^W4ORD@(HZM)' /> 

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4procl.jsp" %>

function Cust()
{
  return "<m:out expr='$$GET^%W1PRM("LKH")' />"
}

function MsgClose()
{
  document.getElementById("ifrmsg").style.visibility = "hidden"
  document.getElementById("ifrmsg").src=""
}

function Back()
{
 parent.fn.Back()
}

function BackOK(vp)
{
 if ( vp == 'VCARD' ) 
 {
   <m:if expr='$$SUPER^W3PRM!$$VCPREPAY^W4PRM'> 
    var prm="w4cardvw.BackOk"
    var a=<m:serverExec expr='W $$SETVC^W4CARDVW' varName='PRM' varValue='prm' />
   </m:if>

   //BackHref("HRFWVPOP")// --> 9.06.25
   BackHref("HRFWVPOP",parent)//--> 9/06/25
   return
 }

 if ( vp == 'BSL' ) 
 {
   BackHref("HRFBLPAY")
   return
 }
}

function ShowOrd(Nom) 
{
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom+"&VIEW=1&FIRST=1"
 CallIfr(to,"ifr",self,10,"94%","94%","3%","3%")
}

function Print(vp)
{
 if ( vp == 'VCARD' ) 
 {
  var prm='w4cardvw.jsp.Print'
  prm=<m:serverExec expr='D PRINTVC^W4CARDVW W 1' varName='PRM' varValue='prm' />
 }
 MsgI("PRINTED")
}

function PaymDetails(vp)
{
 var prm=escape(HrefWithoutFirst(self))
 //alert("prm="+prm)
 var a =<m:serverExec expr='D PUT^%W1PRM("HREF",PRM) W 1' varName='PRM' varValue='prm' />
 self.location.replace("w4cardvw.jsp?JB="+GetJB()+"&VP="+vp+"&VZ=SHOWONLY&SHOW=1&HD=<m:out expr='$G(%ARG("HD"))' />")
 parent.fn.location.replace("w4cardkb.jsp?JB="+GetJB()+"&VP="+vp+"&VZ=SHOWONLY&SHOW=1")
}

function MsgCancel()
{
 var prm=getCookie("W4CARDDELP"+GetJB())
 if ( prm == null || prm == undefined ) return
 setCookie("W4CARDDELP"+GetJB(),"",0)

 var nom=ParseTxt(prm,";",3,3)
 oldbc=ParseTxt(prm,";",4,4)

 var t=GetId("tbpaym")
 if ( t == null || t == undefined ) return
 var tr=GetId("trpaym"+nom)
 if ( tr == null || tr == undefined ) return
 var nrow=tr.rowIndex
 if ( nrow == null ) return

 t.rows[nrow].style.backgroundColor=oldbc

}

function KillPrmEr()
{
 var prm='w4cardvw.KillPrmEr'
 var a=<m:serverExec expr='D KILL^%W1PRM("ER") W 1' varName='PRM' varValue='prm' />
}

function LoadValioCard()
{
 PutHrf("HREF",HrefWithoutFirst(parent))
 var cust='<m:out expr='$G(@$$^WVG@("LKH"))' />'

 var prm="w4cardvw.LoadValioCard;<m:out expr='$G(%ARG("VP"))' />;<m:out expr='$G(%ARG("VZ"))' />"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CRORD^W4CARDVW(PRM) W 1' varName='PRM' varValue='prm' />

 // --> w4pay -> payment ->w4payfn.jsp --> Exit() -> SNDLOAD^W4PAYFN
 var to="w4pay.jsp?JB="+GetJB()+"&FIRST=1"
 parent.location.replace(to)
}

function OnLoad()
{
 <m:if expr='$L($G(%ARG("MSG")))' >
  <m:if expr='($G(%ARG("MSG"))="DONEOK")=0&(($G(%ARG("VZ"))="DELLOAD")=0)' >
   MsgI('<m:out expr='%ARG("MSG")' />')
   <m:if expr='$G(%ARG("MSG"))="DELSUPER"' >
    Sleep(2)
    BackOK("VCARD")
   </m:if>
  </m:if>
 </m:if>
}

function UnLoad()
{
 var prm="w4cardvw.UnLoad"
 var a=<m:serverExec expr='D CLEAR^W4CARDVW W 1' varName='PRM' varValue='prm' />
}

</script>
</head>

<body onLoad="OnLoad()" onUnload="UnLoad()">
<%@ include file="w3dhtml.jsp" %>

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

 <m:exec expr='D ^W4CARDVW' />

</m:session>

</body>
</html>




























































































































































































































































