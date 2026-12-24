<m:exec expr='D FORMAT^%W1JS' />
var w4dgelto=""

function DigitElTo(idelto)
{
 w4dgelto=idelto
 //alert("w4dgelto="+w4dgelto)
}

function GetDigLetRkv()
{
 var rkvid 

 <m:if expr='$L($G(%ARG("RKVID")))'>
  //alert('1')
  rkvid='<m:out expr='$G(%ARG("RKVID"))'/>' 
  //alert("rkvid="+rkvid)
  rkv=GetId(rkvid)
  return rkv
 </m:if>

 if ( w4dgelto !== "" )
 {
  //alert('2')
  var elto = GetId(w4dgelto)
  if ( elto !== null && elto !== undefined )
  {
   return elto
  }
 }

 <m:if expr='$L($G(%ARG("PARENTID")))'>
  //alert('3')
  rkvid='<m:out expr='$G(%ARG("PARENTID"))'/>' 
  var winparent=parent 
  if ( rkvid.indexOf(".") > -1 )
  {
    var arr=rkvid.split(".")
    var part2=arr.pop()
    var part1=arr.join(".")
    winparent=eval(part1)
    rkvid=part2
  }
  rkv=GetId(rkvid,winparent)
  //alert("rkv="+rkv+" part1="+part1+" part2="+part2) 
  return rkv
 </m:if>

 //alert('4')
 rkvid=getCookie("RKVID"+GetJB())

 if ( rkvid == null || rkvid == undefined ) rkvid="rkvid"
 if ( rkvid == "" ) rkvid="rkvid"
 //alert("GetDigLetRkv.rkvid="+rkvid)
 var rkv=GetId(rkvid)
 if ( rkv == null ) rkv=GetId("rkvid") 
 return rkv 
}


function ClickDigit(dg,maxl)
{
 var prm="w4digit.ClickDigit"

 var np=<m:serverExec expr='W +$$GETP^%W1PRM("NP")' varName='PRM' varValue='prm' />

 var nomaskln=99
 <m:if expr='$G(%ARG("VT"))=3&($G(%ARG("VZ"))="CRCARD")&$$^W6'>
  nomaskln=(np==1)?8:(np==4)?1:(np==5)?6:99;
 </m:if>

 //console.log("nomaskln="+nomaskln+" np="+np)

 if ( window["rkvl"] == undefined ) window["rkvl"]=""
 //alert("ClickDigit")
 rkv=GetDigLetRkv()
 //console.log("1.rkv.value="+rkv.value)
 
 var dg1=dg.substr(0,1)
 //console.log("dg1="+dg1)
 var bgc=rkv.style.backgroundColor
 //console.log("bgc="+bgc) 

 if ( BgCSelected(rkv) )
  {
   if ( dg1 !=="+" && dg1 !=="-" && dg1 !=="*" && dg1 !=="/" )
    {
     rkv.value=""
    }

   if ( dg1 =="-" && rkv.value < 0 )
    {
     rkv.value=""
    }

   rkv.style.backgroundColor='white';
   rkv.style.color='black';
   rkv.selectionStart=0
   rkv.selectionEnd=0

   ClearSel()
  }

 if ( typeof maxl== 'undefined' ) { maxl=0 ; }

 var rkvl=rkv.value+""
 //console.log("2.rkvl="+rkvl)

 if ( rkvl == "" ) window["rkvl"]=""
 if ( rkvl.indexOf("*") < 0 ) window["rkvl"]=rkvl

<m:if expr='$$^W4MHNKD'>
 if ( !isNaN(rkvl) && rkvl !== "" && rkvl !=="-")
 {
  var kf=100
  rkvl=Format(Number(rkvl)*kf,0)
  //alert("rkvl2="+rkvl)
 } 
</m:if>

 rkvl=rkvl+""
 //alert( "rkvl="+rkvl+"  rkvl.length="+rkvl.length+" maxl="+maxl+" nomaskln="+nomaskln)
 if (rkvl.length < maxl || maxl == 0 )
 {
   rkvl=rkvl+dg+""
   window["rkvl"]=window["rkvl"]+dg+""

   if ( nomaskln > 0 && nomaskln <99 ) 
   {
     if ( rkvl.length > nomaskln )
     {
       var lnmask=rkvl.length-nomaskln
       var zv="*".repeat(lnmask)
       rkvl = rkvl.substr(0,nomaskln)+zv
     }
   }
  //console.log( "rkvldg="+rkvl)
   
 } 

<m:if expr='$$^W4MHNKD'>
 if ( !isNaN(rkvl) )
 { 
  var rkvl0=rkvl
  rkvl=rkvl+""
  rkvl=rkvl.replace(/\./g,"")
  //console.log("dg="+dg+" rkvl0="+rkvl0+"  rkvl="+rkvl)
  rkvl=Format(Number(rkvl)*0.01,2)
  //console.log("rkvl01="+rkvl)
 }
</m:if>

  rkv.value=rkvl
 
 <m:if expr='+$$^W4TABLET=0'>
  //rkv.focus()
  rkv.style.backgroundColor="lightyellow" 
 </m:if>
 
 //console.log("rkvl="+rkv.value)
}

function ClickSign(sgn,lim)
{
 var rkv=GetDigLetRkv()
 //alert("sgn="+sgn+" lim="+lim)
 var bgc=rkv.style.backgroundColor
 if (sgn =="+" && rkv.value <lim )
  { rkv.value=+rkv.value+1 }
 if (sgn =="-" && rkv.value >lim )
  { rkv.value=+rkv.value-1 }
}

function DelDigit()
{
 var rkv=GetDigLetRkv()
 var vl=rkv.value
 //alert("vl="+vl)
 var len=vl.length
 if (len<1) return;

 if ( BgCSelected(rkv) )
  { 
    rkv.style.backgroundColor='white';
    rkv.style.color='black';
  }
  vl=vl.substr(0,len-1)

 <m:if expr='$$^W4MHNKD'>
  vl=Format(vl*.1,2)
 </m:if>

 rkv.value=vl
}


function ClearDisplay()
{
 var rkv=GetDigLetRkv()
 rkv.value=""
}

function EraseTxt()
{
  var rkv=GetDigLetRkv()
  rkv.value=""
} 

function WasSel(rkv)
{
 var Sel=getCookie("ABCSEL"+GetJB())
 if ( Sel !== null && Sel !== undefined )
  { if ( Sel == '1' ) return true }

 return false
}

function ClearSel()
{
 setCookie("ABCSEL"+GetJB(),"",0)
}

function ClearField(rkv)
{
  if ( typeof rkv == 'undefined' ) return
  rkv.value=""
  rkv.style.backgroundColor='white';
  rkv.style.color='black';
  ClearSel()
} 

function ClickLetter(dg,maxl)
{
 if (typeof maxl =='undefined') maxl=64
 if (isNaN(maxl) =='undefined') maxl=64

 var rkv=GetDigLetRkv()
 //alert("ClickLetter.rkv="+rkv)

 //alert(rkv.style.backgroundColor)
  
 if ( BgCSelected(rkv) ) { ClearField(rkv) }

 //if ( WasSel(rkv) ) { ClearField(rkv) }

 if (!(rkv.value.length < maxl) && maxl>0 ) return ;

 rkv.value=rkv.value+String.fromCharCode(dg)
}

function DelLetter(dg)
{
 var rkv=GetDigLetRkv()
 var vl=rkv.value
 var len=vl.length
 if (len<1) return;

 if ( BgCSelected(rkv) )
  { 
    rkv.style.backgroundColor='white';
    rkv.style.color='black';
  }
 rkv.value=vl.substr(0,len-1)
}

function ToNumbers()
{
 var to=HrefWithoutFirst(self)
 to=HrefWithoutPrmS(to,"&TYPKB")
 to=to+"&TYPKB=N"
 self.location.replace(to)
}

function ToEnglish(reg)
{
 if ( typeof reg == 'undefined' ) reg='1'

 var prm="w4digit.ToEnglish;"+reg
 //alert("prm="+prm)

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D ^W4SETENG W 1' varName='PRM' varValue='prm' />
 var to=HrefWithoutFirst(self)
 to=HrefWithoutPrmS(to,"&VL")
 to=HrefWithoutPrmS(to,"&TYPKB")
 to=to+"&VL="+ClrVl("rkvid")+"[CL]"
 self.location.replace(to)
}

function ToHebrew()
{
 var prm="w4digit.ToEnglish"
 var a=<m:serverExec expr='D KILL^%W1PRM("ABCLNG"),KILL^%W1PRM("ABCCAPS") W 1' varName='PRM' varValue='prm' />
 var to=HrefWithoutFirst(self)
 to=HrefWithoutPrmS(to,"&VL")
 to=HrefWithoutPrmS(to,"&TYPKB")
 to=to+"&VL="+ClrVl("rkvid")+"[CL]"
 self.location.replace(to)
}

function CapsLock()
{
 var prm="w4digit.CapsLock"
 var a=<m:serverExec expr='N CAPS S CAPS=+$$GET^%W1PRM("ABCCAPS") D PUT^%W1PRM("ABCCAPS",1-CAPS) W (1-CAPS)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&VL")
 hrf=HrefWithoutPrmS(hrf,"&CAPS")

 hrf=hrf+"&CAPS="+a+"&VL="+GetVl("rkvid")
 //alert("CapsLock.hrf="+hrf)
 self.location.replace(hrf)
}

function CalcVl(el)
{
  if ( el == null || el == undefined ) return "!"
  var vl=el.value
  if ( !isNaN(vl) ) return vl

  if ( vl.indexOf("+")>-1 || vl.indexOf("-")>-1 || vl.indexOf("*")>-1 || vl.indexOf("/")>-1 )
    {
     var a=Calc(vl)
     if ( a.substr(0,1) == '!' )
     {
       MsgI(a.substr(1) )
       return "!" 
     }
     el.value=Format(a,1)

     <m:if expr='$G(@$$^W4PRM@("ROUND"))' >
     el.value=Math.round(a)
     </m:if>
   }

  return el.value
}

function Calc(rkvl)
{
  var prm="w4digit.Calc;"+rkvl
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^%L4CLC(PRM)' varName='PRM' varValue='prm' />
  return a
}

function SetRkvFocus(el)
{
 el.focus()

 <m:if expr='+$$^W4SMALL=0'>
 el.select()
 </m:if>


 el.style.backgroundColor="lightblue"
 el.style.color="black"
 setCookie("RKVID"+GetJB(),el.id,1)
}

function LostRkvFocus(el)
{
 if ( el == null || el == undefined ) return
 
 var vl0=el.value 
 vl=vl0

 <m:if expr='$L($G(%ARG("VT")))&$L($G(%ARG("VZ")))'>
  var prm="LostRkvFocus;<m:out expr='$G(%ARG("VT"))' />;<m:out expr='$G(%ARG("VZ"))' />"
  //alert("w4digit.LostRkvFocus.prm="+prm)
  var cd=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$NM^W4PAY($P(PRM,";"),$P(PRM,";",2),$$GET^%W1PRM("NP"))' varName='PRM' varValue='prm' />
  cd=Trim(cd)
  //alert("cd="+cd)
  if ( cd.indexOf("SUM") > -1 || cd.indexOf("PAY") > -1 )
  {
   var vl=CalcVl(el)
  }
 </m:if>

 if ( vl == "!" ) return

 if ( el.id == 'topayid' ) 
 {
  var prm="w4digit.LostRkvFocus" 
  var itra=<m:serverExec expr='W $$ITRA^W4HZMST($$GETP^%W1PRM("HZM"))' varName='PRM' varValue='prm' />
  itra=+Trim(itra)
  //alert("LostRkvFocus. vl="+vl+"  itra=" +itra )
  if ( ( !(vl < itra) && itra > 0 ) || ( !( vl > itra) && itra < 0 ) )
  {
    el.value=itra
    vl=el.value
  }
  var rkv=GetDigLetRkv()
  if ( rkv !== null && rkv !== undefined )
  {
    rkv.value=vl
  }
 }
 if ( vl0.indexOf("/") > -1 ) setCookie("DIV"+GetJB(),1,1)

 /*
 el.style.backgroundColor="white"
 el.style.color="black"
 */
}

function BgCSelected(rkv)
{
 if ( typeof rkv == 'undefined' ) return false
// --- was /* 09/10/23
 var bgc=rkv.style.backgroundColor
 //alert("rkv.selected="+rkv.selected())
 //alert("bgc="+bgc)
 if ( (bgc !== 'white' && bgc !=='' && bgc !== "#ffffff" && bgc !== "lightyellow") || WasSel(rkv) ) return true

 if ( isTextSelected(rkv) || WasSel(rkv) ) return true
 return false
}

