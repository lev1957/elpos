<html>
<head>
<!-- ---------------- W4TATSUGIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",$G(MSD))' />
</m:if>

<script>

<%@ include file="w1procg.jsp" %>

function GetGr()
{
 var gr='<m:out expr='$G(%ARG("GR"))' />'
 if ( parseInt(gr) > 0 ) return gr
 return GetVl("grid",parent.hd) 
}

function GetTbl()
{
 return document.getElementById("Tbl")
}

function InsertRow(cd)
{
 //alert("InsertRow. cd="+cd)
 var tb=GetTbl()
 if ( tb == undefined || tb == null ) return;

 var sh=0;
 var tblen=tb.rows.length
 //alert("InsertRow.tblen="+tblen)

 var cdi
 for (var i=1; i<tblen; i++)
 {
  cdi=GetCdI(i)
  //alert("i="+i+"  cdi="+cdi)
  if (+cd===+cdi ) { sh=i; break; }
 }
 //alert("InsertRow.sh="+sh)
 if (sh==0 ) return;
 if ( tb.rows[sh] === null ) return;

 var nm=document.getElementById("name"+cd)

 if (nm===null || nm=== undefined ) return ;
 var nmv=nm.value

 if (nmv.length<1) 
 { MsgA("FILLSUBGRNAME"); nm.focus();return; }

 var colj=tb.rows[0].cells.length
 //alert("InsertRow. colj="+colj) 
 InsRowSh(sh,colj)
}


function InsRowSh(sh1,colj)
{ 
 //alert("InsRowSh. sh1="+sh1+"  colj="+colj)
 var tb=GetTbl()
 if (tb == undefined || tb == null ) return ;

 var cdn=GetCdI(sh1+1)
 var cdo=GetCdI(sh1)

 if ( isNaN(cdo) ) cdo=0
 if ( cdo < 0 ) cdo=0

 //alert("cdo="+cdo+"  cdn="+cdn)
 var tr=tb.insertRow(sh1+1)
 var td;

 for (var j=0; j<colj; j++)
 { tr.insertCell(0) ; }

 for (var j=0; j<colj; j++)
 { tr.cells[j].innerHTML="&nbsp;" }

 var newcd
 if ( cdn < 0 ) newcd=+cdo+1
 else
 {
   newcd=(+cdo+(+cdn))/2
 }

 tr.cells[1].innerHTML='<input type="text" id="newcd" size="5" maxlength="5" value="'+newcd + '" onClick="this.select()" onKeyPress="OnKeyPress('+sh1+')" />' ;

 a='<input type="button" name="submcd" id="submcd" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("GO")' />" onClick="NewLine('+(+sh1+1)+')" />'

 a=a+'&nbsp;<input type="button" name="delcd" id="delcd" style="<m:out expr='$$FONTFM^W3CSS' />;color:red" value="<m:out expr='$$^%W1DICT("DELETE")' />" onClick="DeleteRow(\''+newcd+'\')" />'
 //alert("a="+a)

 tr.cells[2].innerHTML=a
 var newcd=document.getElementById("newcd")
 if (newcd !== null && newcd !== undefined)
  { newcd.focus(); }
 
}

function OnKeyPress(sh1)
{
}

function OnKeyPressNm(sh1)
{
}

function NewCode(sh1)
{
 var tb=GetTbl()
 if ( tb == null || tb == undefined ) return ;
 var tr=tb.rows[sh1]
 var prm=GetGr()
 document.getElementById("newcd").value=<m:serverExec expr='W $$NEWCOD^W4TATSUG(PRM)' varName='PRM' varValue='prm' /> 
}


function DelRow(sh1)
{
 //alert("DelRow.sh1="+sh1)
 var tb=GetTbl()
 tb.deleteRow(sh1)
} 

var newname


function NewLine(sh1)
{
 var tb=GetTbl()
 var tr=tb.rows[sh1]
 var cd=document.getElementById("newcd").value
 var gr=GetGr()
 var prm=gr+";"+cd

 var a=<m:serverExec expr='W $$D^W4TATSUG(PRM)' varName='PRM' varValue='prm' />

 if (a>0) { MsgA("SUBGROUPEXIST"); return ; }

 for (var i=1; i< tb.rows.length; i++)
 {
  if (+cd === +GetCdI(i) && i !== sh1)
    { MsgA("SUBGROUPEXIST"); return ; }
 }
 //alert("cd="+cd+"  sh1="+sh1)
 tr.cells[0].style.textAlign="center"
 var a='<span style="font-size:<m:out expr='$$^W3FSZ' />;color:green;cursor:pointer" onClick="InsertRow(\''+cd+'\')" > + </span><br /><span style="color:red;cursor:pointer;font-size:<m:out expr='$$^W3FSZ(18)' />" onClick="DeleteRow(\''+cd+'\')" > - </span>'
 tr.cells[0].innerHTML=a
 tr.cells[1].style.textAlign="right"
 tr.cells[1].id="cd"+cd
 tr.cells[1].innerHTML='&nbsp;'+cd+'&nbsp;'
 tr.cells[2].style.textAlign="center"
 tr.cells[2].innerHTML='<input id="name'+cd+'" type="text" size="24" maxlength="24" onChange="OnChange('+cd+')" onKeyPress="OnKeyPressNm('+cd+')" />'

 var ii=3

 var colj= tb.rows[0].cells.length
 if ( ii >= colj ) return

 tr.cells[ii].style.textAlign="center"
 tr.cells[ii].innerHTML='<input name="chn" id="chn'+cd+'" type="checkbox" disabled="disabled" checked="checked" />'

 <%@ include file="w4kbabcfoc.jsp" %>

 newname=document.getElementById("name"+cd)
 if (newname !== null && newname !== undefined)
  { setTimeout('newname.focus()',300) }
}

function DeleteRow(cd)
{
 
 var tb=GetTbl()
 var sh=0;
 for (var i=1; i<tb.rows.length; i++)
 {
  if (cd===GetCdI(i)) { sh=i; break; }
 }

 //alert("DeleteRow.sh="+sh)
 if (sh==0 ) return;
 if ( tb.rows[sh] === null ) return;
 var oldcolor=tb.rows[sh].style.backgroundColor
 tb.rows[sh].style.backgroundColor="red"
 var yes=confirm(Txt4Msg("AREYOUSURE")) 
 if ( !yes )
 {
   tb.rows[sh].style.backgroundColor=oldcolor
   return
 }

 DelRow(sh)

 if ( tb.rows.length == 1 )
 {
  InsRowSh(0,4)
 }
} 


function OnChange(cd)
{
 var chn=document.getElementById("chn"+cd)
 if (chn==null || chn== undefined ) return;
 chn.checked=true
}


function GetCdI(i)
{ 
 //alert("GetCdI.i="+i)
 var tb=GetTbl()
 if (tb===null || tb===undefined) return -1
 var tri=tb.rows[i]
 if ( tri == null || tri == undefined ) return -1
 var cdel=tri.cells[1];
 if (cdel===null || cdel===undefined) return -1;
 var cd=cdel.innerHTML;
 //alert("GetCdI.cd="+cd)
 if ( cd.indexOf("&nbsp;")>-1 ) { cd=cd.replace(/\&nbsp\;/g,"") ;} 
 //alert("GetCdI.cd1="+cd)
 return cd
}


function OnLoad()
{
 <m:if expr='(+$G(%ARG("SHOW"))=0)=0' >
  SetScrollY()
 </m:if>

}

</script>
</head>

<body onLoad="OnLoad()">

<m:exec expr='D ^W4TATSUG' />

 <m:if expr='$$EXIST^W4TATSUG(+$G(%ARG("GR")))=0' >
  <script>
   InsRowSh(0,4)
  </script>
 </m:if>

</m:session>
</body>
</html>




