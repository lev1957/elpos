<html>
<head>
<title>Create & update groups table</title>
<!-- ---------------- W3KVZIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3KVZIDK" D ^%W1ARG,^W3CSS' />
<m:if expr="$G(MSD)" >
  <m:exec expr='S EEFROM="W3KVZIDK" D PUT^%W1PRM("MSD",$G(MSD))' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>

function InsertRow(cd)
{
 //alert("cd="+cd)
 var tb=document.getElementById("TblKvz")
 var sh=0;
 for (var i=1; i<tb.rows.length; i++)
 {
  if (+cd===+GetCdI(i)) { sh=i; break; }
 }
 //alert("sh="+sh)
 if (sh==0 ) return;
 if ( tb.rows[sh] === null ) return;
 var nm=document.getElementById("name"+cd)
 if (nm===null || nm=== undefined ) return ;
 var nmv=nm.value
 if (nmv.length<2) 
 { MsgA("FILLGROUPNAME"); nm.focus();return; }

 var colj=tb.rows[sh].cells.length
 InsRowSh(sh+1,colj)
}
 //alert("colj="+colj) 

function InsRowSh(sh1,colj,sm)
{ 
 var tb=document.getElementById("TblKvz")
 var tr=tb.insertRow(sh1)
 var td;
 for (var j=0; j<colj; j++)
 { tr.insertCell(0) ; }

 for (var j=0; j<colj; j++)
 { tr.cells[j].innerHTML="&nbsp;" }
 ;

 var a=""
 a=<m:serverExec expr='S SEFROM="W3KVZIDK" W $$NEWCOD^W3KVZIDK' varName='A' varValue='a' />
 tr.cells[1].innerHTML='<input type="text" id="newcd" size="5" maxlength="5" value="'+a + '" onClick="this.select()" onKeyPress="OnKeyPress('+sh1+')" />' ;
 a='<input type="button" name="submcd" id="submcd" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("GO")' />" onClick="NewLine('+sh1+')" />'
 <m:if expr='$D(@$$^W3GL("PARSUG"))' >
  a=a+'&nbsp;<input type="button" name="delcd" id="delcd" style="<m:out expr='$$FONTFM^W3CSS' />;color:red" value="<m:out expr='$$^%W1DICT("DELETE")' />" onClick="DelRow('+sh1+')" />'
 </m:if>
 //alert("a="+a)
 tr.cells[2].innerHTML=a
 var newcd=document.getElementById("newcd")
 if (newcd !== null && newcd !== undefined)
  { newcd.focus(); }
}

function OnKeyPress(sh1)
{
 //if (event.keyCode===13) { NewLine(sh1) }
}

function OnKeyPressNm(sh1)
{
 //if (event.keyCode===13) { InsertRow(sh1) }
}

function NewCode(sh1)
{
 var tb=document.getElementById("TblKvz")
 var tr=tb.rows[sh1]
 var a=""
 document.getElementById("newcd").value=<m:serverExec expr='S SEFROM="W3KVZIDK" W $$NEWCOD^W3KVZIDK' varName='A' varValue='a' /> 
}

function DelRow(sh1)
{
 var tb=document.getElementById("TblKvz")
 tb.deleteRow(sh1)
} 

var newname

function NewLine(sh1)
{
 var tb=document.getElementById("TblKvz")
 var tr=tb.rows[sh1]
 var cd=document.getElementById("newcd").value
 var a=<m:serverExec expr='S SEFROM="W3KVZIDK" W $D(@$$^W3GL("PARSUG")@(CD))' varName='CD' varValue='cd' />
 if (a>0) { MsgA("GROUPEXIST"); return ; }
 for (var i=1; i< tb.rows.length; i++)
 {
  if (+cd === +GetCdI(i) && i !== sh1)
    { MsgA("GROUPEXIST"); return ; }
 }
 //alert("cd="+cd+"  sh1="+sh1)
 tr.cells[0].style.textAlign="center"
 var a='<span style="font-size:<m:out expr='$$^W3FSZ' />;color:green;cursor:pointer" onClick="InsertRow('+cd+')" > + </span><br /><span style="color:red;cursor:pointer;font-size:<m:out expr='$$^W3FSZ(18)' />" onClick="DeleteRow('+cd+')" > - </span>'
 tr.cells[0].innerHTML=a
 tr.cells[1].style.textAlign="right"
 tr.cells[1].innerHTML='&nbsp;'+cd+'&nbsp;'
 tr.cells[2].style.textAlign="center"
 tr.cells[2].innerHTML='<input id="name'+cd+'" type="text" size="24" maxlength="24" onChange="OnChange('+cd+')" onKeyPress="OnKeyPressNm('+cd+')" />'
 tr.cells[3].style.textAlign="center"
 tr.cells[3].innerHTML='<input id="cmnt'+cd+'" type="text" size="24" maxlength="24" onChange="OnChange('+cd+')" onKeyPress="OnKeyPressNm('+cd+')" />'
 tr.cells[4].style.textAlign="center"
 tr.cells[4].innerHTML='<input name="show" type="checkbox" id="show'+cd+'" checked="checked" onChange="OnChange('+cd+')" />'
 tr.cells[5].style.textAlign="center"
 tr.cells[5].innerHTML='<input name="chn" id="chn'+cd+'" type="checkbox" disabled="disabled" checked="checked" />'

 newname=document.getElementById("name"+cd)
 if (newname !== null && newname !== undefined)
  { setTimeout(function(){newname.focus()},300); }
}

function DeleteRow(cd)
{
 var tb=document.getElementById("TblKvz")
 var sh=0;
 for (var i=1; i<tb.rows.length; i++)
 {
  if (+cd===+GetCdI(i)) { sh=i; break; }
 }
 //alert("sh="+sh)
 if (sh==0 ) return;
 if ( tb.rows[sh] === null ) return;
 var bgclr=Parse("<m:out expr='$$BGTB^W3CSS($$COLOR^W3CSS)' />",":",2,2)
 for ( var j=1; j< tb.rows[sh].cells.length ; j++ )
 { if ( tb.rows[sh].cells[j].style.backgroundColor=="red" )
    {
      tb.rows[sh].cells[j].style.backgroundColor=bgclr
    }
   else { tb.rows[sh].cells[j].style.backgroundColor="red" ; OnChange(GetCdI(sh)); }
 }
 cd=cd+""
 var a=<m:serverExec expr='S SEFROM="W3KVZIDK" D DELROW^W3KVZIDK(CD) W 1' varName='CD' varValue='cd' />
} 

function OnChange(cd)
{
 var chn=document.getElementById("chn"+cd)
 if (chn==null || chn== undefined ) return;
 chn.checked=true
}

function GetCdI(i)
{ 
 var tb=document.getElementById("TblKvz")
 if (tb===null || tb===undefined) return -1
 var cdel=tb.rows[i].cells[1];
 if (cdel===null || cdel===undefined) return -1;
 var cd=cdel.innerHTML;
 if ( cd.indexOf("&nbsp;")>-1 ) { cd=cd.replace(/\&nbsp\;/g,"") ;} 
 return cd
}

function OnLoad()
{
 SetScrollY()
}

</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W3KVZIDK' />
<m:if expr='$D(@$$^W3GL("PARSUG"))=0' >
 <script>
  setTimeout(function(){InsRowSh(1,6)},1000)
 </script>
</m:if>
</m:session>
</body>
</html>




