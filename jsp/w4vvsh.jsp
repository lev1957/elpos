<html>
<!-- -------------------- w4vvsh.jsp ---------------- -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4VVSH" D ^%W1ARG,^W4CSS'  />

<script>
<%@ include file="w1procg.jsp" %>
function Submit()
{
 var sh=document.getElementById("tblnmb").value
 var prm=sh
 var a=<m:serverExec expr='N HZM,A S HZM=$$^W4HZFR(PRM) S A=0 S:HZM>0 A=$$NOISHUR^W4HZGSH(HZM) W A' varName='PRM' varValue='prm' />
 if ( a == "1" )
 {
  MsgA("TABLEBUSY")
  return
 }
 parent.ClickTable(sh)
}

function Cancel()
{
 //parent.ifrHide("MUST","ifrmsg")
 parent.location.reload()
}


function textSelect(inp, s, e) {
        e = e || s;
        if (inp.createTextRange) {
            var r = inp.createTextRange();
            r.collapse(true);
            r.moveEnd('character', e);
            r.moveStart('character', s);
            r.select();
        }else if(inp.setSelectionRange) {
            inp.focus();
            inp.setSelectionRange(s, e);
        }
    }

function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Submit() ; return }
}

function OnLoad()
{
 var tblinp=document.getElementById("tblnmb")
 tblinp.value='<m:out expr='$G(%ARG("NMB"))' />'
 tblinp.focus()
 textSelect(tblinp,1)
}
</script> 

</head>

<body onLoad="OnLoad()" onKeyPress="OnKeyPress(event)" >

 <m:exec expr='D ^W4VVSH' />

</body>
</m:session>
</html>


















































































































































































