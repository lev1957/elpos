<html>
<head>
<title>Create & update table</title>
<!-- ---------------- W4SPIDKX --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3SPIDK" D ^%W1ARG,^W3CSS' />

<style>
.colorpreview{ /*CSS for sample Preview Control*/
 border: 1px solid black;
 padding: 1px 8px;
 }

 input { font-size:11px }

</style>

<script>
<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1proc.jsp" %>

var oldcolor=null

function ChangeColor(el)
{
 oldcolor=el.style.backgroundColor
 el.style.backgroundColor="lightgrey"
}

function RestColor(el)
{
 if ( oldcolor !== null && oldcolor !== undefined )
 {
  el.style.backgroundColor=oldcolor
 }
}

function ChangeFire(el)
{
 var vl=el.checked?'1':'0'
 var prm="w4sysprm.ChangeFire;"+vl
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MDPFIRE",PRM) W 1' varName='PRM' varValue='prm' />
}

function ColJ()
{
 return Tbl().rows[0].cells.length
}

function KeySize()
{
 return "<m:out expr='$G(@$$^W4MAIN("TMPARG")@("KEYSIZE"),5)' />"
}


function Len(j)
{
 var prm="w4spidkx.Len;"+j
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$LEN^W4SPIDKX(PRM)' varName='PRM' varValue='prm' />
 return a
}

function Find(idel,glb)
{
 //alert("el="+el)
 if ( typeof glb == 'undefined' ) { glb = "PAR" }
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")
 
 glb=ArgGl(glb)

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL="+glb

 fr.src=to

 fr.style.left="130px"
 fr.style.width="300px"
 fr.style.height="400px"
 fr.style.top="110px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ClickGroup(gr)
{
 var to="w4showgr.jsp?JB="+GetJB()+"&KV="+gr
 CallIfr(to)
}

function ChangeSugS()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&SUGS")
 hrf=hrf+"&SUGS="+GetVl("sugs")
 self.location.replace(hrf)
}

function CreateGroupTables()
{
  var hrf=HrefWithoutFirst(parent)
  PutHrf("HRFG",hrf)
  var to="w4crtabl.jsp?JB="+GetJB()+"&FIRST=1"
  parent.location.replace(to)
}

function Tbl()
{
 return GetId("Tbl")
}

function InsertRow(cd)
{
 //alert("cd="+cd)
 var tb=Tbl()
 var sh=0;
 var cd=VlCd(cd)
 for (var i=1; i<tb.rows.length; i++)
 {
  if (cd===GetCdI(i)) { sh=i; break; }
 }
 //alert("InsertRow.sh="+sh)
 if (sh==0 ) return;

 if ( tb.rows[sh] === null ) return;
 var nmid="name"+cd

 var nmv=GetVl(nmid)
 //alert("nmid="+nmid+" nmv="+nmv)
 var maxl=0

 <m:if expr='$G(%ARG("SCR"))="W4MDPH"' >
  maxl='<m:out expr='+$$MAXPOS^W4PRM' />'
 </m:if>

 <m:if expr='$G(%ARG("SCR"))="W4MDP"' >
  maxl='<m:out expr='+$$MAXMDP^W4PRM' />'
 </m:if>

 var tblen=tb.rows.length

 //alert("maxl="+maxl+" tblen="+tblen ) 

 if ( +maxl > 0 )
 {
  if ( tblen > +maxl ) 
  { 
   MsgI("TOOMUCHLINES")
   return
  }
 }

 <m:if expr='$$CHKFILL^W4SPIDKX' >
  if (nmv.length<1) 
  { MsgA("FILLDATA"); nm.focus();return; }
 </m:if>

 InsRowSh(InvIndTr(sh)+1)
}


function InsRowSh(sh1,sm)
{ 
 //alert("InsRowSh.sh1="+sh1)
 var tb=Tbl()
 var colj=ColJ()
 var tr=tb.insertRow(IndTr(sh1))

 var td;
 for (var j=0; j<colj; j++)
 { tr.insertCell(0) ; }

 for (var j=0; j<colj; j++)
 { tr.cells[j].innerHTML="&nbsp;" }

 var prm="w4spidkx.InsRowSh"
 var a=<m:serverExec expr='W $$NEWCOD^W4SPIDKX' varName='PRM' varValue='prm' />
 a=Trim(a)

 <m:if expr='$$KEYD^W4SPIDKX' >
  var dat='<m:exec expr='W $$CLWEB^%L1FRM($$STDT^%W1DAT("newcd"))' />' ;
  dat=unescape(dat)
  //alert("dat="+dat)
  tr.cells[1].dir="LTR"
  tr.cells[1].align="center"
  tr.cells[1].innerHTML=dat
  tr.id="tr"+dat
  GetId("newcdIDdd").focus()
 </m:if>

 <m:if expr='$$KEYD^W4SPIDKX=0' >
  tr.cells[1].innerHTML='<input type="text" id="newcd" size="'+KeySize()+'" maxlength="'+KeySize()+'" value="'+a + '" onClick="this.select()" />' ;
  tr.id="tr"+a
 </m:if>

 a='<input type="button" name="submcd" id="submcd" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("GO")' />" onClick="NewLine('+sh1+')" />'

  a=a+'&nbsp;<input type="button" name="delcd" id="delcd" style="<m:out expr='$$FONTFM^W3CSS' />;color:red" value="<m:out expr='$$^%W1DICT("DELETE")' />" onClick="DelRow('+sh1+')" />'

 //alert("a="+a)
 tr.cells[2].innerHTML=a
 var newcd=document.getElementById("newcd")
 if (newcd !== null && newcd !== undefined)
  { newcd.focus(); }
}

function NewCode(sh1)
{
 var tb=Tbl()
 var tr=tb.rows[IndTr(sh1)]
 var a="w4spidkx.NewCode"
 GetId("newcd").value=<m:serverExec expr='W $$NEWCOD^W4SPIDKX' varName='A' varValue='a' /> 
}

function DelRow(sh1)
{
 var tb=Tbl()
 tb.deleteRow(IndTr(sh1))
} 

var newname

function VlCd(cd)
{
 if ( typeof cd == 'undefined' ) cd=""
 <m:if expr='$$KEYD^W4SPIDKX' >
 prm="w4spidkx.VlCd;"+cd
 var cd=<m:serverExec expr='S CD=$$^W4PRMSRV(PRM) W $$^%L1DC(CD,3)' varName='PRM' varValue='prm' />
 </m:if>

 if ( cd.indexOf("&nbsp;")>-1 ) { cd=cd.replace(/\&nbsp\;/g,"") } 
 if ( cd.indexOf(" ")>-1 ) { cd=cd.replace(/ /g,"") } 
 //alert("cd="+cd)
 return cd 
} 

function CdVl(cd)
{
 if ( typeof cd == 'undefined' ) cd=""
 <m:if expr='$$KEYD^W4SPIDKX' >
 prm="w4spidkx.CdVl;"+cd
 var cd=<m:serverExec expr='S CD=$$^W4PRMSRV(PRM) W $$^%L1DC(CD,1)' varName='PRM' varValue='prm' />
 </m:if>
 return cd 
} 

function IndTr(sh1)
{
 if ( Str2() )
 {
  var res=2*sh1-1
  //alert("res="+res)
  return res
 }

 return sh1 
}

function InvIndTr(sh1)
{
 if ( Str2() )
 { 
  var res=(sh1+1)/2
  //alert("InvIndTr.res="+res)
  return res
 }

 return sh1 
}

function Str2()
{
 <m:if expr='$G(%ARG("SCR"))="W4ORDPLC"'>
  return true
 </m:if>

 return false 
}

function NewLine(sh1)
{
 var tb=Tbl()
 var colj=ColJ()
 var tr=tb.rows[IndTr(sh1)]
 var cd=GetVl("newcd")
 <m:if expr='$$KEYD^W4SPIDKX' >
 cd=GetVl("newcd:D")
 </m:if>
 if ( cd == "" || cd == " " || cd == "..")
 {
  MsgA("CODEMUSTBEFILLED")
  return
 }

 <m:if expr='$G(%ARG("GLOB"))="P1SL"' >
 if ( cd.length>4 )
 {
  MsgA("FLDMAX","COURIERNUMBER!D;4")
  return
 }
 </m:if>

 var prm
 var cd=VlCd(cd)

 prm="w4spidkx.NewLine;"+cd
 var a=<m:serverExec expr='S CD=$$^W4PRMSRV(PRM) W $$D^W4SPIDKX(CD)' varName='PRM' varValue='prm' />

 if (a>0) { MsgA("DATAEXIST"); return ; }

 for (var i=1; i< tb.rows.length; i++)
 {
  if (cd === GetCdI(i) && i !== sh1)
    { MsgA("DATAEXIST"); return ; }
 }

 //alert("cd="+cd+"  sh1="+sh1)
 tr.cells[0].style.textAlign="center"
 tr.id="tr"+cd
 var a='<span style="font-size:<m:out expr='$$^W3FSZ' />;color:green;cursor:pointer" onClick="InsertRow(\''+cd+'\')" > + </span><br /><span style="color:red;cursor:pointer;font-size:<m:out expr='$$^W3FSZ(18)' />" onClick="DeleteRow(\''+cd+'\')" > - </span>'
 tr.cells[0].innerHTML=a

 tr.cells[1].style.textAlign="right"

 <m:if expr='$$KEYD^W4SPIDKX' >
 tr.cells[1].style.textAlign="center"
 </m:if>

 
 tr.cells[1].innerHTML='&nbsp;'+CdVl(cd)+'&nbsp;'

 tr.cells[2].style.textAlign="center"
 <m:if expr='$$KEYD^W4SPIDKX!(($$TYP^W4TABL($$ARG^W4SPIDKX)="H")=0)' >
 tr.cells[2].dir="LTR"
 </m:if>
 //tr.cells[2].innerHTML='<input id="name'+cd+'" type="text" size="'+Len(0)+'" maxlength="'+Len(0)+'" onChange="OnChange('+cd+')" />'
 prm="w4spidkx.NewLine;"+cd
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPUT^W4SPIDKX(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 tr.cells[2].innerHTML=a

 for (var j=3; j< colj-1 ; j++ )
 { 
  tr.cells[j].style.textAlign="center"
  prm="w4spidkx.NewLine0;<m:out expr='$$ARG^W4SPIDKX' />;"+(j-2)
  var typ=<m:serverExec expr='N J S PRM=$$^W4PRMSRV(PRM) S J=$P(PRM,";",2),PRM=$P(PRM,";") W $$TYP^W4TABL(PRM,J)' varName='PRM' varValue='prm' />
  if ( typ !=='H' ) { tr.cells[j].dir="LTR" }
  else { tr.cells[j].dir="RTL" }
  prm="w4spidkx.NewLine;"+cd+";"+(j-2)
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPUT^W4SPIDKX(PRM)' varName='PRM' varValue='prm' />
  tr.cells[j].innerHTML=a
 } 

 tr.cells[colj-1].style.textAlign="center"
 tr.cells[colj-1].innerHTML='<input name="chn" id="chn'+cd+'" type="checkbox" disabled="disabled" checked="checked" />'

 <m:if expr='$G(%ARG("SCR"))="W4ORDPLC"' >
  tr=tb.insertRow(IndTr(sh1)+1)
  prm="w4spidkx.NewLine2;"+sh1
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$ORDPLC2^W4SPIDKX(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  tr.innerHTML=a
 </m:if>

 newname=document.getElementById("name"+cd)
 if (newname !== null && newname !== undefined)
  { setTimeout(function(){newname.focus()},300); }
}

function DeleteRow(cd)
{
 var tb=Tbl()
 var sh=0;
 for (var i=1; i<tb.rows.length; i++)
 {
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
 var a=<m:serverExec expr='D DELROW^W4SPIDKX(CD) W 1' varName='CD' varValue='cd' />

 var chncd=GetId("chn"+cd)
 if ( chncd !== null && chncd !== undefined )
 {
  chncd.checked=true
 }
} 

function OnChange(cd)
{
 //alert("change="+cd)
 var chn=document.getElementById("chn"+cd)
 if (chn==null || chn== undefined ) return;
 chn.checked=true
}

function GetCdI(i)
{ 
 var tb=Tbl()
 if (tb===null || tb===undefined) return -1
 var trid=tb.rows[i].id
 var cd=trid.substr(2)
 /*
 var cdel=tb.rows[i].cells[1];
 if (cdel===null || cdel===undefined) return -1;
 
 var cd=cdel.innerHTML;
 //alert("GetCdI.i="+cd)
 if ( cd.indexOf("&nbsp;")>-1 ) { cd=cd.replace(/\&nbsp\;/g,"") ;} 
 cd=VlCd(cd)
 */
 return cd
}

function OnChangeBGColor(cd,idprev,idvl,idprev2)
{
 GetId(idprev).style.backgroundColor=GetVl(idvl)
 GetId(idprev2).style.backgroundColor=GetVl(idvl)
 OnChange(cd)
}

function OnChangeFGColor(cd,idprev,idvl,idprev2)
{
 GetId(idprev).style.backgroundColor=GetVl(idvl)
 GetId(idprev2).style.color=GetVl(idvl)
 OnChange(cd)
}

function OnClickColor(ev,idel,idprev,idex,kind)
{
 var ifrc=GetId("ifrcolor")

 if ( typeof idel == 'undefined' ) idel=''
 if ( typeof idprev == 'undefined' ) idprev=''
 if ( typeof idex == 'undefined' ) idex=''
 
 var crd=GetMouseXY(ev)
 //alert("crd="+crd)
 var x=ParseTxt(crd,";",1,1)
 var y=ParseTxt(crd,";",2,2)
 y=y>300?+y-180:+y+20

 var vl=GetVl(idel)

 var to="w4clrpck.jsp?JB="+GetJB()+"&CUR="+vl+"&IDTO="+idel+"&IDPREVIEW="+idprev+"&IDEXAMPLE="+idex+"&KIND="+kind
 ifrc.src=to

 ifrc.style.top=y
 ifrc.style.left="50%"
 ifrc.style.width="170px"
 ifrc.style.height="230px"
 ifrc.style.zIndex=100
 ifrc.style.visibility="visible"
}

function CloseColor()
{
 GetId("ifrcolor").style.visibility="hidden"
}

function ShowSaleSet(cd,j)
{
 var to="w4saleset.jsp?JB="+GetJB()
 to=to+"&VL="+GetVl("name"+cd+"dop"+j)
 //alert("to="+to)
 CallIfr(to)
}

function OnLoad()
{
 scrollTo(InnerWidth(self)-50,0)

 <m:if expr='$G(%ARG("PRINT"))'>
 self.print()
 return
 </m:if>

 <m:if expr='$G(%ARG("VIEW"))'>
 return
 </m:if>

 var tb=Tbl()
 if (tb===null || tb===undefined) return;
 if (tb.rows.length >1 )
 { 
  SetScrollY()
 }

 if (tb.rows.length == 1 )
 {
  var colj = tb.rows[0].cells.length
  InsRowSh(1,colj)
 }

}

</script>
</head>

<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST','ifrmsg')" 
<m:if expr='$$WD^W4SPIDKX>99' >
 style="width:<m:out expr='$$WD^W4SPIDKX' />%;overflow-x:auto"
</m:if>
> 
<m:exec expr='D ^W4SPIDKX' />

<!--
<m:if expr='$$D^W4SPIDKX=0' >
 <script>
  setTimeout(function(){InsRowSh(1,5)},1000)
 </script>
</m:if>
</script>
-->

<iframe id="ifrcolor" class="ifr"></iframe>
<iframe id="ifrmsg" class="ifr"></iframe>
<iframe id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>





