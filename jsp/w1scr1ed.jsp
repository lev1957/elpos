<html>
<!-- -------------------- w1scr1ed.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<%@ include file="w3dhtml.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 <%@ include file="w1dialog.jsp" %>

 textarea {
  direction:rtl;
  unicode-bidi:normal
 }
</style>

<script>

<%@ include file="w1proc.jsp" %>

function CreateScr()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&OPT")
 hrf=hrf+"&OPT=1"
 self.location.replace(hrf)
}

function EditPrm()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&OPT")
 hrf=hrf+"&OPT=2"
 self.location.replace(hrf)
}

function ClickPrm(nom)
{
  var prm="w1scr;"+nom
  var to="w1scrprm.jsp?JB="+GetJB()+"&SUG=P&NOM="+nom
  var wd=Kf(600),hg=Kf(550)
  var iwd=InnerWidth(self)
  var ihg=InnerHeight(self)
  var left=50
  var top=50

  winprm=dhtmlwindow.open('winprm', 'iframe', to,'P-Parameters','width='+wd+',height='+hg+',left='+left+',top='+top+',resize=0,scrolling=1','recal');

  return false
}

function SetBtnColor()
{
 GetId("gnp").style.backgroundColor="lightgrey"
}

function EditGPrm()
{
  GetId("gnp").style.backgroundColor="yellow"
  var to="w1scrgnp.jsp?JB="+GetJB()
  var wd=Kf(600),hg=Kf(350)
  var iwd=InnerWidth(self)
  var ihg=InnerHeight(self)
  var left=250
  var top=100

  winprm=dhtmlwindow.open('winprm', 'iframe', to,'General G-Parameters','width='+wd+',height='+hg+',left='+left+',top='+top+',resize=0,scrolling=1','recal');

  return false
}

function ClickPrmG(nom)
{
  var prm="w1scr;"+nom
  var to="w1scrprm.jsp?JB="+GetJB()+"&SUG=G&NOM="+nom
  var wd=Kf(550),hg=Kf(550)
  var iwd=InnerWidth(self)
  var ihg=InnerHeight(self)
  var left=50
  var top=50

  winprm=dhtmlwindow.open('winprm', 'iframe', to,'G-Parameters','width='+wd+',height='+hg+',left='+left+',top='+top+',resize=0,scrolling=1','recal');

  return false
}

function CreatePrintForm()
{
 var cols="N"
 while ( isNaN(cols) )
 {
  cols=prompt("How many lines in table ?")
 }
 var prm="w1scr1ed.CreatePrintForm;"+cols
 var a=<m:serverExec expr='N COLS,SCR S COLS=$$^W4PRMSRV(PRM) S SCR=$$GETP^%W1PRM("SCR") D ^W1SCRSHP(SCR,COLS) W 1' varName='PRM' varValue='prm' />

 EditPrintForm()
}

function EditPrintForm()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&OPT")
 hrf=hrf+"&OPT=4"
 self.location.replace(hrf)
}

function DelPrintForm()
{
 var yes=confirm("Are You sure ?")
 if ( yes ) 
 {
  var prm="w1scr1ed.DelPrintForm"
  var a=<m:serverExec expr='W $$DELSHP^W1SCR' varName='PRM' varValue='prm' />
 }
 if ( a=="1" ) alert("Done")
 else ( alert(a) )

 Back()
}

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
  const textarea = document.getElementById("scr");
  const start = textarea.selectionStart;
  const end = textarea.selectionEnd;

  const before = textarea.value.substring(0, start);
  const selected = textarea.value.substring(start, end);
  const after = textarea.value.substring(end);

  const reversed = selected.split("").reverse().join("");

  textarea.value = before + reversed + after;

  ShowHebrew1(reversed)
}

async function Submit(prshp)
{
 if ( typeof prshp == 'undefined' ) prshp=0

 var txtar="scr"
 if ( prshp ) txtar="shp"

 var a=GetVl(txtar)

 var hrf=self.location.href
 a=a.replace(/\n/g,"$10$") 
 a=ClrRkv(a)

 var prm=""
 var file=<m:serverExec expr='W $$GETSCR^W1SCR()' varName='PRM' varValue='prm' />
 if ( file == "" || file == "<PUSTO>" )
 {
  alert("Screen name not defined !")
  return
 }

 var text="W1SVSCR<<>>"+file+"<<>>"+a
 if (prshp)
 {
  file=file+"s"
  text="W1SVSHP<<>>"+file+"<<>>"+a
 }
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

function SubmitShp()
{
 Submit(1) 
}

function Back()
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&OPT")
  self.location.replace(hrf) 
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <m:exec expr='D ^W1SCR' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































