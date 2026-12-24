<html>
<!-- -------------------- w3ordhd.jsp --------------->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Delivery Order</title>
<m:exec expr='S W3CSS("NOBODY")="" D ^W3CSS' />

<%@ include file="w3dhtml.jsp" %>

<script type="text/javascript">

var acnCount=0;
var tou;
var noIfrHide=0;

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


function ChangeDat(code)
{
 CallTfr(code)
 parent.bot.LoadBt()
}


function CallTfr(code)
 {
  var to=GetFldHd(code)
  var a=<m:serverExec expr='D ^W3SETHD(PRM) W 1' varName="PRM" varValue="to" />
  //alert("a="+a)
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
  if (dayid !==null)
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
 fr.style.top=5
 fr.style.width="650px"
 fr.style.height="79px"
 fr.style.visibility="visible"
}


function OnKeyPress(ev)
{
 var subm=document.getElementById("ACN")
 if (subm===null) return;
 if (ev.keyCode==13) {subm.click(); return; }
 if (ev.which==13) {subm.click(); return; }

}

function FindStreet(el)
{
 if (el===null) return;
 var city=document.getElementById("CITY")
 if (city===null) return;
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

function hrfocus()
{
 var hr=document.getElementById("SHAAhrid")
 if (hr !==null)
   {hr.focus();hr.select();}
}

function mnfocus()
{
 var mn=document.getElementById("SHAAmnid")
 if (mn !==null)
   {mn.focus();mn.select();}
}

function ShowSrc(Show)
{
 //alert("showsrc="+Show)
 parent.hip.location.replace("w3hzhip.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&SHOW="+Show);
}

function ChangeCity()
{
 
 var city=document.getElementById("CITY")
 if (city===null) return;
 cityv=ClWeb(city.value)
 //alert("city.value="+cityv)
 var IDC="tdstreet"
 var street=document.getElementById(IDC);

 if (cityv==="TAKEAWAY")
  {
   var i,sel,SEL;
   sel=""
   SEL=<m:serverExec expr='S A=$$GETSNIF^W3SNIF S:A="" A="PUSTO" W A' varName="SEL" varValue="sel" />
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
   street.innerHTML='<m:exec expr='N PRM S PRM="IN",CODE=$$GET^%W1PRM("CODE") D STREET1^W3ORDHD' />'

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
 
  if (hr !== null && mn !== null)
   {
    var a=<m:serverExec expr='W $$TM^W3TIME($H,CITY)' varName="CITY" varValue="cityv" />
    hr.value=Parse(a,":",1,1)
    mn.value=Parse(a,":",2,2)
   }
 }

 CallTfr("<m:out expr='$G(%ARG("CODE"))' />")
 
 parent.bot.LoadBt()
 //parent.ord.ShowSum()
}


function SetSnif ()
{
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
  //alert ("BodyLoad: CallTfr")
  var to=CallTfr("<m:out expr='$G(%ARG("CODE"))' />")
  //to="w3hztfr.jsp?"+to
  //parent.tfr.location=to
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3PRM)' />" onLoad="BodyLoad()" onClick="ifrHide('body')">
<m:exec expr='D ^%W1ARG' />
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<m:exec expr='D ^W3ORDHD("IN",$G(%ARG("CODE")))' />

</m:session>
</body>
</html>













































































































































