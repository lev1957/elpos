<html>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<head>

<title>Create & update items table</title>

<!-- ---------------- W4MLPRTTBBD --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS K ^TMPLAST(JB)" />

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>

function OnChangeEm(ID)
{
  cd=ParseTxt(ID,"-",2,2)
  OnChange(cd)
}

function OnChangeInp(ID)
{
  cd=ParseTxt(ID,"-",2,2)
  OnChange(cd)
}

function GetTblPrt()
{ 
 return document.getElementById("TblPrt")
} 

function DisHd(dis)
{
 DisableTag(parent.hd,"input",dis)
 DisableTag(parent.hd,"select",dis)
 DisableTag(parent.hd,"img",dis)
}

function ShowItemCard(cd)
{
 DisHd(true)
 setCookie("MLPRTTB"+GetJB(),"cd"+cd,1)
 var to="w4mlprt.jsp?JB="+GetJB()+"&CODE="+cd+"&FIRST=1&MODE=CR-"+cd
 CallIfr(to,"ifrmsg",self,10,"98%","98%")

 /*
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFML",hrf)
 SaveScrollY(self,"PRTIDK")
 self.location.replace(to)
 */

}

function InsertRow(cd)
{
 //alert("cd="+cd)
 var tb=GetTblPrt()
 var sh=0;
 for (var i=1; i<tb.rows.length; i++)
 {
  if (+cd===+GetCdI(i)) { sh=i; break; }
  if (cd===GetCdI(i)) { sh=i; break; }
 }
 //alert("sh="+sh)
 if (sh==0 ) return;
 if ( tb.rows[sh] === null ) return;
 var nm=document.getElementById("name"+cd)
 if (nm===null || nm=== undefined ) return ;
 var nmv=nm.value
 if (nmv.length<2) 
 { MsgA("FILLITEMNAME"); nm.focus();return; }

 var colj=tb.rows[sh].cells.length
 InsRowSh(sh+1,colj)
}
 //alert("colj="+colj) 

function InsRowSh(sh1,colj,sm)
{ 
 var tb=GetTblPrt()
 var tr=tb.insertRow(sh1)
 var td;

 var a="<m:out expr='$G(%ARG("CDKV"))' />"
 a=<m:serverExec expr='W $$NEWCOD^W4MLPRTB(A)' varName='A' varValue='a' />
 a=Trim(a)

 tr.id="tr"+a
 var prm="w4mlprttbbd.InsRowSh;"+a+";<m:out expr='$G(%ARG("CDKV"))' />"
 var st=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$STPAR^W4MLPRTB(PRM)' varName='PRM' varValue='prm' />
 tr.innerHTML=st
 Sleep(.1)
 GetId("name"+a).focus()
}

function NewCode(sh1)
{
 var tb=GetTblPrt()
 var tr=tb.rows[sh1]
 var a=""
 var a1=<m:serverExec expr='W $$NEWCOD^W4MLPRTB' varName='A' varValue='a' />
 document.getElementById("newcd").value=Trim(a1)
}

function DelRow(sh1)
{
 var tb=GetTblPrt()
 tb.deleteRow(sh1)
} 

function CopyRow(sh1)
{
 var tb=GetTblPrt()
 var a='<m:out expr='$$^%W1DICT("COPYFROM")' />&nbsp;'
 a=a+'<input type="text" size="5" maxlength="8" name="copyfrom" id="copyfrom" />&nbsp;'
 a=a+'<input type="button" value="<m:out expr='$$^%W1DICT("GO")' />"'
 a=a+' onClick="CopyFrom('+sh1+')" />'
 tb.rows[sh1].cells[2].innerHTML=a
 setTimeout(function(){GetId("copyfrom").focus()},300)
} 

var newname ;
var a=1

function DeleteRow(cd)
{
 var tb=GetTblPrt()
 var sh=0;
 for (var i=1; i<tb.rows.length; i++)
 {
  if (+cd===+GetCdI(i)) { sh=i; break; }
  if (cd===GetCdI(i)) { sh=i; break; }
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
 var a=<m:serverExec expr="D DELROW^W4MLPRTB(CD) W 1" varName="CD" varValue="cd" />
} 

function OnChange(cd)
{
 var chn=document.getElementById("chn"+cd)
 if (chn==null || chn== undefined ) return;
 chn.checked=true
}

function GetCdI(i)
{ 
 var tb=GetTblPrt()
 if (tb===null || tb===undefined) return -1
 var cdel=tb.rows[i].cells[3];
 if (cdel===null || cdel===undefined) return -1;
 var nmel=cdel.childNodes[0]
 if (nmel===null || nmel===undefined) return -1;
 var nmid=nmel.id
 //alert("nmid="+nmid )
 var cd=ParseTxt(nmid,"gr",2,2)
 return cd
}

function GetICd(cd)
{ 
 var tb=GetTblPrt() ;
 if (tb===null || tb===undefined) return -1 ;
 var i,cdi,cdel ;
 for (i=1; i<tb.rows.length; i++)
 {
  cdel=tb.rows[i].cells[1];
  if ( cdel !== null && cdel !== undefined )
  {
   cdi=cdel.innerHTML;
   if ( cdi.indexOf("&nbsp;")>-1 ) { cdi=cdi.replace(/\&nbsp\;/g,"") ;} 
   if (cd==cdi) return i; 
  }
 }
 return -1;
}

function OnLoad()
{
 DisHd(false)
 SetBorder("MLPRTTB","brown")

 var tb=GetTblPrt()
 if (tb===null || tb===undefined) return;
 
 if (tb.rows.length >1 )
 { 
   var Y=getCookie('PRTIDK'+GetJB())
   if ( Y !== null && Y !== undefined && Y !== "" )
   {
    SetScrollY('PRTIDK')
    SetBorder('OLDPAR','red')
   }
   else
   {
    SetScrollY()
   }
 }

 if (tb.rows.length == 1 )
 {
  var colj = tb.rows[0].cells.length
  InsRowSh(1,colj)
 }
}


</script>
</head>

<body onLoad="OnLoad()">
<script>
 var nomovetip=true
</script>
<%@ include file="w1toltip.jsp" %>

<m:exec expr='D ^W4MLPRTB' />

<iframe id="ifrcolor" class="ifr"></iframe>
<iframe id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>




