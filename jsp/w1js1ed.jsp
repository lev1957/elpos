
<html>
<!-- -------------------- w1js1ed.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
  body { font-family: Arial, sans-serif; margin: 20px; }
  button { margin-right: 6px; padding: 2px 8px; font-size: 14px; }

  #dialog {
    display: none;
    position: fixed;
    top: 40%;
    left: 50%;
    transform: translate(-50%, -50%);
    background: #fff;
    border: 2px solid #888;
    border-radius: 8px;
    padding: 15px;
    box-shadow: 0 0 10px rgba(0,0,0,0.3);
    text-align: center;
    width: 300px;
  }

  #overlay {
    display: none;
    position: fixed;
    top: 0; left: 0;
    width: 100%; height: 100%;
    background: rgba(0,0,0,0.3);
  }

  #dialog button {
    margin: 6px;
    padding: 6px 10px;
  }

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
 a=ClrRkv(a)

 var prm=""
 var file=<m:serverExec expr='N A S A=$$GETP^%W1PRM("PROGFILE") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( file == "" || file == "<PUSTO>" )
 {
  alert("Programm name not defined !")
  return
 }

 var text="W1SVJSP<<>>"+file+"<<>>"+a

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
  var to="w1js.jsp?JB="+GetJB()+"&FIRST=1"
  parent.location.replace(to) 
} 

function OnLoad()
{
 var prm='<m:out expr='$G(%ARG("PROG"))'/>' 
 /*
 //alert("prm="+prm)
 var a=<m:serverExec expr='W $$EXIST^%L1ZOS(PRM_".m")' varName='PRM' varValue='prm' />
 //alert("a="+a)
 if ( a == "0" )
  var yes=confirm(prm+" -  NOTEXIST ! CREATE (Y/N)")
  if (!yes) {
   var hrf=self.location.href
   hrf=HrefWithoutPrmS(hrf,"&PROG")
   self.location.replace(hrf)
  }
 */
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1EDJS' />
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































