<html>
<!-- -------------------- w4serkup.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<m:exec expr='S:+$G(MSD)=0 MSD=$$GET^%W1PRM("MSD")' />
<m:exec expr='S EEFROM="W4SERKUP" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1proc.jsp" %>

function OnKeyPress(ev)
{
 if ( GetId("ifr").style.visibility == "visible") return

 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Submit() ; return }
}

function Submit()
{
   
   Show()
   var mrq=GetId("mrq")
   if (mrq) mrq.style.visibility="visible"
} 

function ShowOrd(Id)
{
 var ord=GetVl(Id)
 if ( ord == "" || isNaN(ord) ) return

 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&VIEW=1&FIRST=1&OPNWND=1"
 OpenWindow(to)
 /*
 var fr=document.getElementById("ifr")

 fr.src=to+"&WIN=IFR"
 var wd=InnerWidth(self)
 var hg=InnerHeight(self) 

 fr.style.left=0.01*wd
 fr.style.width=0.96*wd
 fr.style.height=0.9*hg
 fr.style.top=0.05*hg+document.body.scrollTop
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
 */
}

function Show()
{
 var fr=document.getElementById("ifr")
 fr.style.left="10%"
 fr.style.width="80%"
 fr.style.height="80%"
 fr.style.top="140px"
 fr.src="w4serkuprep.jsp?JB="+GetJB()+"&DAT="+GetVl("DAT")+";"+GetVl("PRN")+"&FIRST=1&SHOW=1&ORD="+GetVl("ord")+"&NOBODY=1"
 fr.style.visibility="visible"
}

function Close()
{
 var fr=document.getElementById("ifr")
 fr.style.visibility="hidden"
 fr.src=""
}

function Back()
{
 <%@ include file="w4prsmnback.jsp" %>

 BackHref("HRFM",parent)
} 

function OnLoad()
{
 GetId("ord").focus()
}

</script>
</head>

<body style="user-select:none" onLoad='OnLoad()' onKeyPress='OnKeyPress(event)' >

 <div align="center">

 <m:exec expr='D ^%W1HD("SHOWCSRFILM")'/>

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <br>
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="90%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
     <m:if expr='($$^W4TABLET=2)=0'>
      <td><m:out expr='$$^%W1DICT("SHOWORD")' />&nbsp;
       <input type="text" id="showord" maxlength="7" size="7" onClick="this.select()" />
       <input type="button" value="<m:out expr='$$^%W1DICT("SHOW")' />" onClick="ShowOrd('showord')" />
      </td>
     </m:if>
      <td><m:out expr='$$^%W1DICT("SEARCHORDER")' />&nbsp;
       <input type="text" id="ord" maxlength="7" size="7" onClick="this.select()" />
      </td>
      <td dir="LTR""><m:exec expr='D SELDAT^W4SERKUP' /> </td>
      <td dir="LTR""><m:exec expr='D SELPRN^W4SERKUP' /> </td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>
 </m:if>
 </div>

 <marquee id="mrq" style="visibility:hidden" direction="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
  <span dir="<m:out expr='$$^%W1DIR' />" style="color:green;font-size:<m:out expr='$$^W3FSZ(12)_";"_$$FONTFM^W3CSS' />;font-weight:bold" ><m:out expr='$$^%W1DICT("WAIT")' /></span> 
 </marquee>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































