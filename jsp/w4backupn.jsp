<html>
<!-- -------------------- w4backupn.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0'>
 <m:setSessionId expr='$$^%W1SsID("W4MAIN")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4BACKUP" D KILL^%W1PRM("ENDBACKUP") D ^%W1ARG,^W3CSS' /> 

<m:exec expr='S EEFROM="W4BACKUP" D:+$G(MSD) PUT^%W1PRM("MSD",MSD) S:+$G(MSD)=0 MSD=$$GET^%W1PRM("MSD")' />

<script>
<%@ include file="w1procg.jsp" %>

var t

function Back()
{
 <%@ include file="w4prsmnback.jsp" %>

 var cls=getCookie("CLSDY"+GetJB())
 //alert("cls="+cls)

 if ( cls !== null && cls !== undefined && cls !== "" )
 {
  var hrf=unescape(cls)
  self.location.replace(hrf)
  return 
 }

 if ( BackHref("HRFB") ) return

 var msd='<m:out expr='+$$GETP^%W1PRM("MSD")' />'
 if ( msd == '0' ) msd='1'
 var to="w4main.jsp?JB="+GetJB()+"&MSD="+msd+"&NEW=1"
 self.location.replace(to)
}

function Start()
{
  var prm="w4backupn.Show"
  var a=<m:serverExec expr='J ^W4BCKUP($G(JB)) W 1' varName='PRM' varValue='prm' />
  Show()
}

function Show()
{
  GetId("divbut").style.visibility="hidden"
  var prm="w4backupn.Show"
  var endloop=<m:serverExec expr='W +$$GETP^%W1PRM("ENDBACKUP")' varName='PRM' varValue='prm' />
  //alert("endloop="+endloop)
  var a;

  prm="w4backupn.Show.1;"+GetJB()
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4BGVW(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)

  var prev=+ParseTxt(a,";",1,1)
  var last=+ParseTxt(a,";",2,2)

  var tb=GetId("TblMsg")
  var txt,tr,td,i

  for (i=+prev+1 ; i<last ; i++ )
  {
    prm="w4backupn.Show.1;"+i
    txt=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TXT^W4BGVW(PRM)' varName='PRM' varValue='prm' />
    var lastrow=tb.rows.length
    tr=tb.insertRow(tb.rows.length)
    tr.insertCell(0)
    //alert("i="+i+" prev="+prev+" last="+last+" lastrow="+lastrow+" txt="+txt)
    tr.cells[0].innerHTML=txt
    scrollBy(0,25)
  }

  if ( +endloop == 1 )
   {
    clearTimeout(t)
    a=<m:serverExec expr='D KILL^%W1PRM("ENDBACKUP") K @$$^W4MAIN("TMP") W 1' varName='PRM' varValue='prm' />
    GetId("divbut").style.visibility="visible"
    GetId("start").style.visibility="hidden"
    scrollBy(0,50)
    return
   }

  t=setTimeout( function() {Show()} ,1000)
}

function OnLoad()
{
 <m:if expr='$G(@$$^W4PRM@("BCKUPAU"))'>
  Start()
 </m:if>
}
</script>
</head>

<body onload="OnLoad()" >
 <div align="center" >

 <m:exec expr='D ^%W1HD("DATABASESAVING")' />

 <table id="TblMsg" dir="<m:out expr='$$^%W1DIR' />" >
  <tr><td>&nbsp;</td></tr> 
 </table>

 <div id="divbut">
  <table dir="<m:out expr='$$^%W1DIR' />">
   <tr>
      <td width="90%" >&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("start",$$^%W1DICT("STARTBACKUP"),"Start()","color:green;font-weight:bold","wh,22,,120")' /></td>
      <td width="4%" >&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red;font-weight:bold","wh,22,,70")' /></td>
   </tr>
  </table>
 </div>

 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrglob" class="ifr"></iframe>
</div>
</body>
</m:session>
</html>


















































































































































































