
<html>
<!-- -------------------- w1ed1ed.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS' />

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

function Submit()
{
 var a=GetVl("prog")
 var hrf=self.location.href
 a=a.replace(/\n/g,"$10$") 
 a=ClrRkv(a)
 GetId("prog").style.visibility="hidden"
 GetId("prog").value=a
 GetId("Form").submit()
 //alert("form.submit")
}

function Back()
{
  var to="w1ed.jsp?JB="+GetJB()+"&FIRST=1"
  parent.location.replace(to) 
} 

function OnLoad()
{
 var prm='<m:out expr='$G(%ARG("PROG"))'/>' 
 var a=<m:serverExec expr='W $$EXIST^%L1ZOS(PRM)' varName='PRM' varValue='prm' />
 if ( a == "0" )
  var yes=confirm(prm+" -  NOTEXIST ! CREATE (Y/N)")
  if (!yes) {
   var hrf=self.location.href
   hrf=HrefWithoutPrmS(HRF,"&PROG")
   self.location.replace(hrf)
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


















































































































































































