<html>
<!-- -------------------- w3ordhd.jsp --------------->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Delivery Order</title>
<m:exec expr='N W3CSS S W3CSS("NOBODY")="" D ^W3CSS K GL' />

<%@ include file="w3dhtml.jsp" %>

<script type="text/javascript">

var acnCount=0;
var tou;

<%@ include file="w1proc.jsp" %>

<m:exec expr="D ^W3VLDHD" />


<m:exec expr="D READONLY^%W1JS" />

function AcnClick(code)
{
 if (!ValidateHD()) return false;

 var pele=document.getElementById("PELE").value
 //alert("pele.length="+pele.length)
 if (pele.length<2) {MsgA("FORGETMOBILE")}

 //alert ("AcnClick: CallTfr")
 CallTfr(code)
}
</script>
<script>

function ChangeDat(code)
{
 //alert("CD")
 CallTfr(code)
 //alert("CD1")
 if (parent.bot !== null && parent.bot !== undefined)
 { parent.bot.LoadBt() }
 //alert("CD2") 
 var dat=document.getElementById("DAT")
 //alert ("CD3")
 if (dat===null || dat=== undefined) return
 var datv=dat.value
 //alert("datv="+datv)
 var td=<m:serverExec expr='N A S A=$$FILLTM^W3ORDHD(DAT) S:A="" A="NOK" W A' varName="DAT" varValue="datv" />
 if (td=="NOK") { td=""; }
 //alert("td="+td)
 var tdtm=document.getElementById("SHAATD")
 tdtm.innerHTML=td
}
</script>
<script>

function CallTfr(code)
 {
  var to=GetFldHd(code)
  var a=<m:serverExec expr='D ^W3SETHD(PRM) W 1' varName="PRM" varValue="to" />
  //var dd=document.getElementById("DATIDdd")
  //var mm=document.getElementById("DATIDmm")
  //var yy=document.getElementById("DATIDyy")
  //if (dd===null || mm===null || yy===null) return to; 
  //var dat=dd.value+"."+mm.value+"."+yy.value
  var dat=document.getElementById("DAT").value
  //alert("CallTfr: dat="+dat)
  var day=<m:serverExec expr='W $$^W3DAY(DAT)' varName="DAT" varValue="dat" />
  //alert("CallTfr: day="+day)
  var dayid=document.getElementById("DATIDday")
  if (dayid !==null && dayid !== undefined)
    {
      dayid.innerHTML=day
    }
  return to;
 }

function GetFldHd(code) 
 {
         //  1 ; 2  ;  3   ;; 5   6     7           13    14   15     16
   var mkt="<m:out expr='$$T^W3HZHD' />"
   var f=document.getElementById("FormHD").elements;
   var fv;
   var i,j,ln,bg,fn,to;
   to="~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
   ln=LenDlm(mkt,";")

   //alert("f.len="+f.length)
   for (ii=0; ii<f.length; ii++)
    {
     fv=U2L(f[ii].value+"");
     fv=fv.replace(/~/g,"")
     fv=Clear(fv)
     //alert("ii="+ii+"  id="+f[ii].id+"  fv="+fv)
     for (j=1 ; j < ln+1; j++) 
      {
       nm=Parse(mkt,";",j,j) ;
       if (nm==f[ii].id) 
        {
         bg=Parse(to,"~",1,j-1)
         fn=Parse(to,"~",j+1,ln)
         if (j>1&&j<ln) { to=bg+"~"+fv+"~"+fn; }
         if (j==1) { to=fv+"~"+fn; }
         if (j==ln) { to=bg+"~"+fv;}
         //alert("j="+j+"  ln="+ln+"  to="+to)
         j=ln+1
        }
      }
    }
    //alert("to="+to)
    to=Parse(to,"~",1,26)+"~"+Parse(code,"~",1,1)+"~"+Parse(to,"~",28,ln)
    return to;
 }


function getClnd(el)
{
 el.readOnly=true;
 noIfrHide=1;
 setTimeout(function(){noIfrHide=0},1000);
 var fr=document.getElementById("ifr")
 fr.src="w3clnd.jsp"
 //alert("src="+fr.src)
 fr.style.left=250
 fr.style.backgroundColor="white"
 fr.style.top=5
 fr.style.width="700px"
 fr.style.height="82px"
 fr.style.visibility="visible"
}


function OnKeyPress(ev)
{
 var subm=document.getElementById("ACN")
 if (subm===null) return;
 if (subm===undefined) return;
 if (ev.keyCode==13) {subm.click(); return; }
 if (ev.which==13) {subm.click(); return; }

}

function FindStreet(el)
{
 if (el===null) return;
 if (el===undefined) return;
 var city=document.getElementById("CITY")
 if (city===null) return;
 if (city===undefined) return;
 cityv=city.value
 if (cityv.length<2) return;
 noIfrHide=0;
 var elv=el.value
 var fr=document.getElementById("ifr")
 fr.src="w3street.jsp?CITY="+U2L(cityv)+"&FIND="+U2L(elv)
 //alert("src="+fr.src)
 fr.style.left=450
 fr.style.width="200px"
 fr.style.height="80px"
 fr.style.top="5px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"

}


function Fill(nmb)
{
 var a=<m:serverExec expr='D FILL^W3ORDHD(NMB) W 1' varName='NMB' varValue='nmb' />
}

function ddfocus()
{
 var dd=document.getElementById("DATIDdd")
 if (dd !==null)
   {dd.focus();dd.select();}
}

function mmfocus()
{
 var mm=document.getElementById("DATIDmm")
 if (mm !==null)
   {mm.focus();mm.select();}
}

function yyfocus()
{
 var yy=document.getElementById("DATIDyy")
 if (yy !==null)
   {yy.focus();yy.select();}
}

function dtfocus()
{
 var dt=document.getElementById("DAT")
 if (dt !==null && dt !== undefined)
   {dt.focus();}
}


function hrfocus()
{
 var hr=document.getElementById("SHAAhrid")
 if (hr !==null && hr !== undefined)
   {hr.focus();hr.select();}
}

function mnfocus()
{
 var mn=document.getElementById("SHAAmnid")
 if (mn !==null && mn !== undefined)
   {mn.focus();mn.select();}
}

function ShowSrc(Show)
{
 //alert("showsrc="+Show)
 if (parent.hip===undefined) return
 if (parent.hip===null) return
 parent.hip.location.replace("w3hzhip.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&SHOW="+Show);
}

function ChangeCity()
{
 
 //alert("ChangeCity")
 var city=document.getElementById("CITY")
 if (city===null) return;
 if (city===undefined) return;
 cityv=ClWeb(city.value)
 //alert("city.value="+cityv)
 var IDC="tdstreet"
 var street=document.getElementById(IDC);

 if (cityv==="TAKEAWAY")
  {
   var i,sel,SEL;
   sel=""
   SEL=<m:serverExec expr='S A=$$GETSNIF^W3SNIF S:A="" A="NOK" W A' varName="SEL" varValue="sel" />
   if (SEL=="NOK") {SEL=""; }
   //alert("SEL="+SEL)
   sel="<option value='1'>"+Parse(SEL,"~",1,1)+"</option>";
   for (i=2;i<=LenDlm(SEL,"~");i++)
    { sel=sel+"<option value='"+i+"'>"+Parse(SEL,"~",i,i)+"</option>";}
   sel="<select id='STREET' name='STREET' onchange='SetSnif()'>"+sel+"</select>"
   //alert("sel="+sel)
   street.innerHTML="&nbsp;&nbsp;<m:out expr='$$^%W1DICT("FROMSNIF")' />&nbsp;&nbsp;"+sel

   document.getElementById("HOME").value=""
   document.getElementById("HOME").readOnly=true
   document.getElementById("FLAT").value=""
   document.getElementById("FLAT").readOnly=true
   document.getElementById("FLOOR").value=""
   document.getElementById("FLOOR").readOnly=true
   document.getElementById("ENTRANCE").value=""
   document.getElementById("ENTRANCE").readOnly=true
   document.getElementById("STREET").readOnly=true
  }

 if (cityv !=="TAKEAWAY")
  {
   var strin=""
   strin='&nbsp;\*<m:out expr='$$RPL^%L1FRM($$^%W1DICT("STREET"),$C(39),$C(92,39))' />'
   strin=strin+'&nbsp;<input type="text" maxlength="30" style="width:210"'
   strin=strin+' dir="<m:out expr='$$^%W1DIR' />" name="STREET" id="STREET"'
   strin=strin+' onKeyPress="OnKeyPress(event)" onChange="CallTfr(\'<m:out expr='$$GET^%W1PRM("CODE")' />\')"'
   strin=strin+' value="<m:out expr='$$RPL^%L1FRM($$RKV^W3ORDHD("STREET"),$C(39),$C(92,39))' />"'
   strin=strin+' tabindex="<m:out expr='$$TABIND^W3ORDDET("STREET")' />"'
   strin=strin+' onFocus="noIfrHide=1" onKeyUp="FindStreet(this)" />'

   //alert("strin="+strin) 
   street.innerHTML=strin 

   document.getElementById("HOME").readOnly=false
   document.getElementById("FLAT").readOnly=false
   document.getElementById("FLOOR").readOnly=false
   document.getElementById("ENTRANCE").readOnly=false
   document.getElementById("STREET").value=""
   document.getElementById("STREET").readOnly=false
  }

 if (ToDay())
 {
  var hr=document.getElementById("SHAAhrid")
  var mn=document.getElementById("SHAAmnid")
 
  if (hr !== null && hr !== undefined && mn !== null && mn !== undefined)
   {
    var a=<m:serverExec expr='W $$TM^W3TIME($H,CITY)' varName="CITY" varValue="cityv" />
    //alert("a="+a)
    hr.value=Parse(a,":",1,1)
    mn.value=Parse(a,":",2,2)
   //alert("mn.value="+mn.value)
   }
 }

 //alert("ChangeCity:CallTfr")
 CallTfr("<m:out expr='$G(%ARG("CODE"))' />")
 if (parent.bot !== null && parent.bot !== undefined)
 { parent.bot.LoadBt() }
 //parent.ord.ShowSum()
}


function SetSnif ()
{
 var a=1
}

function ToDay()
{
 var dat=document.getElementById("DAT").value
 var a=<m:serverExec expr='W $$TODAY^W3ORDHD(DAT)' varName='DAT' varValue='dat' />
 if (+a===0) return false;
 return true;
}

function clearMenu()
{
}

function BodyLoad()
{
 if (navigator.userAgent.indexOf("Safari")>-1)
  { var mtb=document.getElementsByTagName("table")
    for (var i=0; i<mtb.length; i++)
     {
        mtb[i].style.fontSize=12;
     }
  }
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="BodyLoad()" onClick="ifrHide('body')">
<m:exec expr='D ^%W1ARG' />
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<m:exec expr='D ^W3ORDHD("IN",$G(%ARG("CODE")))' />

</m:session>
</body>
</html>













































































































































