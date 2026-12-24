
<html>
<!--  ----------- w1cmd.jsp ------------- -->      
<head>
<title>Mumps command exec</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W1ED" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4ED")' />
</m:if>
<m:exec expr='S EEFROM="W1ED" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W1ED" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1procg.jsp" %>

function OnKeyPress(ev)
{
 if ( ev.keyCode == 13 ) { Exec(); return }
 if ( ev.which == 13 ) { Exec(); return }
}

function ShowPsw()
{
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="210px"
 fr.style.width="280px"
 fr.style.height="420px"
 fr.style.top="60px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOK()
{
}

function SelCmd()
{
 var cmd=GetVl("selcmd")
 //alert("cmd="+cmd)
 GetId("cmd").value=cmd
 GetId("res").innerHTML=""
}

async function Exec()
{
 var cmd=GetVl("cmd")
 var hrf=self.location.href
 cmd=ClrRkv(cmd)

 if ( cmd == "" )
 {
  alert("Command not defined !")
  return
 }

 var text="W1EXM<<>>"+cmd

 var Path="./w1dogtm.jsp"
 //console.log("Path="+Path)
 try
 {
   var resp = await fetch(Path, {
    method: "POST",
    headers: { "Content-Type": "text/plain;charset=UTF-8" },
    body: text
   });// -- fetch
   var respvl = await resp.text();
   //console.log(respvl)
   var res=ParseTxt(respvl,"<Result>",2,2)
   res=ParseTxt(res,"</Result>",1,1)
   if ( res == "" ) res="Done"
   //alert(res)
   var resdiv=GetId("res")
   resdiv.innerHTML =res
 }
 catch (error) { 
  console.error("Error:",error)
  alert('Error :' + error.message);
 }
}

function ShowHebrew()
{
 var seltxt=window.getSelection()
 seltxt=seltxt.toString()

 ShowHebrew1(seltxt)
}

function ShowHebrew1(seltxt)
{
 //console.log("ShowHebre1.seltxt="+seltxt)
 var prm=seltxt
 var a=<m:serverExec expr='W $$H2U^%L1FRM(PRM)' varName='PRM' varValue='prm' />
 //console.log("a="+a)
 GetId("hbr").innerHTML=a
}

function InversText() {
  const cmd = document.getElementById("cmd");
  const start = cmd.selectionStart;
  const end = cmd.selectionEnd;

  const before = cmd.value.substring(0, start);
  const selected = cmd.value.substring(start, end);
  const after = cmd.value.substring(end);

  const reversed = selected.split("").reverse().join("");

  cmd.value = before + reversed + after;

  ShowHebrew1(reversed)
}

function Back()
{
 <m:if expr='$G(%ARG("OPNWIN"))'>
  self.close()
  return
 </m:if>

 if (  BackHref("HRFB")) return
 var to="w1u.jsp?JB="+GetJB() 
 self.location.replace(to)
}

function OnLoad()
{
 SaveScrSize()
 GetId("cmd").focus()
}

</script>

</head>

<body class="bodybg" onLoad="OnLoad()" onKeyPress="OnKeyPress(event)" >

<div align="center">
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="LTR">
    COMMAND : <input id="cmd" type="text" maxlength="120" size="80" onFocus="GetId('hbr').innerHTML=''">
    <input type="button" value="Exec" onClick="Exec()" >
    <m:out expr='$$NBSP^%L1FRM(5)' />
    <input type="button" value="Back" onClick="Back()" >
   </td>
  </tr> 
 </table>

<p></p>
 <select id="selcmd" onchange="SelCmd()"> 
  <option>-- Choice Command --</option> 
  <option>D ^%L2RI("PROG.R")</option> 
  <option>D ^%L1GI("GLOB.G")</option> 
  <option>ZSY "unzip /home/gtmuser/ZIP -d /home/gtmuser/jsp/"</option> 
  <option>ZSY "find / -type f -size +100M -exec ls -lh {} \; 2>/dev/null" ; -- Find files > 100M</option> 
  <option>ZSY "find . -type f | wc -l" ; -- How much file in directory</option> 
  <option>ZSY "ls -lhS" ;  - Sort files by size</option>
  <option>ZSY "find /home/gtmuser/app/mumps/1/tmp -mtime +1 -name 'tmp*' -delete ; --- find all files older 1 day with name tmp* and delete"</option> 
  <option>ZSY "cp /home/gtmuser/FILE /home/gtmuser/app/tomcat/webapps/mumps-examples/jsp/"<option>
  <option>ZSY "echo 'password' | sudo -S init 6" ; -- Restart<option>
  <option>D ^W1ZEROS ; -- System Erasing<option>
  <option>D ^W1KLPAR ; -- Items menu Erasing<option>
 </select>

 <p></p>

 <div id="res" style="text-align:left;width:80%;height:75%;overflow:auto;background-color:white;border:brown solid 2px; padding-left:20"></div> 

 <p></p>

 <table align="center" dir="<m:out expr='$$^%W1DIR'/>"
   <tr>
    <td id="hbr" width="20%">
   </td>

   <td>&nbsp;</td>

   <td>
     <button onClick="ShowHebrew()">Show Hebrew</button>
   </td> 

   <td>
     <button onClick="InversText()">Invers Text</button>
   </td> 
  </tr>
 </table>

</div>
</m:session>

</body> 
</html>


















































































