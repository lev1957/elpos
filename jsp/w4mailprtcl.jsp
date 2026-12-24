
<html>
<!-- -------------------- w4mailprtcl.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4MAILPRTCL")' />
</m:if>
<m:exec expr='D ^W3CSS' />

<head>
<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

var oldel=null 

function OldBorderClear()
{
  if ( oldel !== null && oldel !== undefined ) oldel.style.border=""
}

var oldtr=null 

function CurrentTr(Id)
{
  if ( oldtr !== null )  oldtr.style.backgroundColor=""
  GetId("tr"+Id).style.backgroundColor="lightgrey"
  oldtr=GetId("tr"+Id)
}

function ShowDoc(Id)
{
  CurrentTr(Id)

  //CurrentBorder(GetId("td"+Id))
}

function ShowFile(File,Id)
{
  //CurrentBorder(GetId("td"+Id))
  CurrentTr(Id)

  var to=File+"&NODOP=1"
  CallIfr(to,"ifr",self,10,"94%","94%","3%","3%")
}

function Submit()
{
 self.location.replace("w4mailprtcl.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&LKH="+GetVl("custcd"))
}

function ShowOrd(Nom) 
{
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom+"&VIEW=1&FIRST=1"
 CallIfr(to,"ifr",self,10,"94%","94%","3%","3%")
}

function ShowProt()
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&NOM")
  hrf=hrf+"&NOM="+GetVl("numdoc")
  self.location.replace(hrf)
}

function Print()
{
 GetId("divbut").style.visibility="hidden"
 self.print()

 setTimeout(function(){Back()},PRINTDELAY)
}

function Back()
{
  if ( !BackHref("HRFB") )
  {
   self.location.replace("w4cust.jsp?JB="+GetJB())
  }
}

function OnLoad()
{
 var custcd=GetId("custcd")
 if ( custcd !== null && custcd !== undefined ) 
 { 
  GetId("custcd").focus()
  return
 }

 var numdoc=GetId("numdoc")
 if ( numdoc !== null && numdoc !== undefined ) 
 { 
  GetId("numdoc").focus()
  return
 }
}

</script>
</head>
<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST')" >
 <div align="center">
  <m:exec expr='D ^%W1HD("SENDMAILPROTOCOL")' />
 </div>

 <m:exec expr='D ^W4MAILPR' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































