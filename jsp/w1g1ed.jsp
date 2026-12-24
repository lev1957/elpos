
<html>
<!-- -------------------- w1g1ed.jsp ---------------- -->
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
 var seltxt=window.getSelection()
 seltxt=seltxt.toString()
 //alert("seltxt="+seltxt)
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
  const textarea = document.getElementById("glob");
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
 var a=GetVl("glob")
 var hrf=self.location.href
 a=a.replace(/\n/g,"$10$") 
 a=ClrRkv(a)

 var prm=""
 var file=<m:serverExec expr='W $$GETGLOB^%W1G(1)' varName='PRM' varValue='prm' />
 if ( file == "" || file == "<PUSTO>" )
 {
  alert("Global name not defined !")
  return
 }

 var text="W1SVGL<<>>"+file+"<<>>"+a
 //alert("text="+text)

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
  var to="w1g.jsp?JB="+GetJB()+"&FIRST=1"
  parent.location.replace(to) 
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <m:exec expr='D ^%W1G' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































