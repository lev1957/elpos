
<html>
<!-- -------------------- w1ed1ed.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 <%@ include file="w1dialog.jsp" %>
</style>

<style>
body, div, p {
  user-select: text;
}
</style>

<script>

<%@ include file="w1proc.jsp" %>

function ShowHebrew()
{
 var txtprog=GetId("prog")
 if ( !txtprog ) return
 var start=txtprog.selectionStart
 var end=txtprog.selectionEnd
 var seltxt=txtprog.value.substring(start,end)
 if ( seltxt == "" ) return
 ShowHebrew1(seltxt)
}

function ShowHebrew1(seltxt)
{
 var prm=seltxt
 var a=<m:serverExec expr='W $$H2U^%L1FRM(PRM)' varName='PRM' varValue='prm' />
 GetId("hbr").innerHTML=a
}

function InversText() {
  const textarea = document.getElementById("prog");
  const start = textarea.selectionStart;
  const end = textarea.selectionEnd;

  const before = textarea.value.substring(0, start);
  const selected = textarea.value.substring(start, end);
  const after = textarea.value.substring(end);

  const reversed = selected.split("").reverse().join("");

  textarea.value = before + reversed + after;

  ShowHebrew1(reversed)
}

async function Submit()
{
 var a=GetVl("prog")
 var hrf=self.location.href
 a=a.replace(/\n/g,"$10$") 
 //a=a.replace(/&/g,"$26$") 
 a=ClrRkv(a)

 var prm=""
 var file=<m:serverExec expr='N A S A=$$GETP^%W1PRM("PROGFILE") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( file == "" || file == "<PUSTO>" )
 {
  alert("Programm name not defined !")
  return
 }

 var text="W1SVPROG<<>>"+file+"<<>>"+a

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
   alert("Done")
 }
 catch (error) { 
  console.error("Error:",error)
  alert('Error :' + error.message);
 }
 Back()
}

function Back()
{
  <m:if expr='$G(%ARG("WIN"))="IFR"'>
  parent.ifrHide("MUST","ifr") 
  return
  </m:if>

  <m:if expr='$G(%ARG("WIN"))="OPN"'>
  self.close()
  return
  </m:if>

  var to="w1ed.jsp?JB="+GetJB()+"&FIRST=1"
  parent.location.replace(to) 
} 

function OnLoad()
{
 var prm='<m:out expr='$G(%ARG("PROG"))'/>' 
 if ( prm.indexOf("^") > -1 )
 {
  GetId("label").value=ParseTxt(prm,"^",1,1)
  w1procFindLab()
 }
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1EDIT' />
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































