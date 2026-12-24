function GetJB()
 {
  return <m:out expr='+$G(JB)' />
 }

function GetId(idname,win)
 {
  idname=idname+""
  if ( idname.indexOf(":") > -1 ) idname=ParseTxt(idname,":",1,1)
  if (typeof idname == 'undefined' ) return null
  if ( idname == "" ) return null
  if (typeof win == 'undefined' ) win=self
  return win.document.getElementById(idname)
 }

function GetVl(idname,win)
 {
   var Type=""
   if (typeof idname == 'undefined' ) return ""
   if ( idname == "" ) return ""

   if (typeof win == 'undefined' ) win=self
   if (win == '' ) win=self

   if ( idname.indexOf(":")>-1)
   {
     Type=ParseTxt(idname,":",2,2)
     idname=ParseTxt(idname,":",1,1)
     //alert("Type="+Type+" idname="+idname )
   }

   if ( Type == "D" ) { return Dat(idname,win) }

   if ( Type == "T" ) { return Time(idname,win) }


   var a=GetId(idname,win);
   var vl
   if ( a===null || a=== undefined ) return "";
   //alert("  value="+a.value )
   if ( a.type == "checkbox" || a.type == "radio" )
      {
        if ( a.checked ) { vl = '1' }
        else { vl='0' }
      }

   else if ( a.type == "select" )
     { vl=a.options[selectedIndex].value }

   else { vl= a.value }

   return vl
 }

function SetValue(Id,vl)
{
 if ( GetId(Id) == null || GetId(Id) == undefined ) return
 GetId(Id).value=vl
}

function SetReadOnly(Id,vl)
{
 if ( GetId(Id) == null || GetId(Id) == undefined ) return
 GetId(Id).readOnly=vl
}

function U2L(VL,LNG) 
{
 if (typeof VL=="undefined") return ""
 if (typeof LNG=="undefined") { LNG="<m:out expr='$$^%W1LNG' />" }
 if (VL=="") return ""

 var ou=""
 var smb,smb1
 for (var i=0; i< VL.length ; i++)
  {
   smb=VL.charCodeAt(i);
   if ( LNG !== "E" ) 
   {
    if (smb>95 && smb<123)
     {
      smb1=smb-32;
     }
    else { smb1=smb; }
   }
   else { smb1=smb }

   smb1=smb ; // -- 09/06/25

   ou=ou+String.fromCharCode(smb1);
  }
  VL=ou

 if ( LNG == "R" )
  { return U2R(VL); }

 var shift="<m:out expr='$$SHIFT^%W1LNG' />"
 if (shift==="") return;
 if (isNaN(shift)) return;
 shift=+shift

 var ou="";
 var smb,smb1;

 for (var i=0; i< VL.length ; i++)
 {
  smb=VL.charCodeAt(i);
  //alert(smb)

  if (smb>(shift+95) && smb<(shift+135))
   {
    smb1=smb-shift;
   }
  else { smb1=smb; }
  ou=ou+String.fromCharCode(smb1);
 }
 return ou;
}

function ClWeb(st)
{
 var st1=st.replace(/\%/g,"$1$");
 st1=st1.replace(/\#/g,"%23");
 st1=st1.replace(/\&amp;/g,"%26") ;
 st1=st1.replace(/\"/g,"%22") ;
 st1=st1.replace(/\#/g,"%23") ;
 st1=st1.replace(/\\/g,"%5C") ;
 st1=st1.replace(/\//g,"%2F") ;
 st1=st1.replace(/\`/g,"%60") ;
 st1=st1.replace(/\'/g,"%27") ;
 st1=st1.replace(/\+/g,"%2B") ;
 st1=st1.replace(/\=/g,"%3D") ;
 st1=st1.replace(/\&/g,"%26") ;
 st1=st1.replace(/\;/g,"%3B") ;
 st1=st1.replace(/\,/g,"%2C") ;
 return st1;
} 

function CnWeb(st)
{
 var st1=unescape(st)
 while(st1.indexOf("$1$")>-1)
 {
  st1=st1.replace("$1$","%") ;
 }
 return st1;
}

function Clear(txt)
 { var i,txt1,smb;
   txt1=""
   for (i=0; i<txt.length; i++)
   {
    smb=txt.charCodeAt(i)
    if (smb>31 && smb < 127 || smb>1000 || smb== 9 || smb==10 || smb==13 )
     {
      txt1=txt1+txt.substr(i,1)
     }
   }
   //alert("txt1="+txt1)
   return txt1
 }

function ClearNum(txt)
 { var i,txt1,smb;
   var j=0
   var flag=0
   txt1=""
   for (i=0; i<txt.length; i++)
   {
    smb=txt.charCodeAt(i)
    if (smb == 62 ) { j=0 }
    if (smb>44 && smb < 58 )
     {
      if ( smb == 45 && j > 0 ) {}
      else if ( smb == 47 ) {}
      else if ( smb == 46 && flag ==1 ) {}
      else {
       if ( j==0 ) txt1="" 
       j=j+1
       if ( smb == 46 && flag == 0 ) { flag = 1 }
       txt1=txt1+txt.substr(i,1)
      }
     }
   }
   return txt1
 }

function ClrRkv(Vl)
{
  //return ClWeb(U2L(Clear(Vl)))
  return ClWeb(U2L(Vl))
}

function ClrVl(ID,win)
{
 if (typeof win == 'undefined' ) win=self
 if (win == undefined || win == null ) win=self
 if (win == '' ) win=self

 var a=Clear(GetVl(ID,win));

 a=a.replace(/\~/g," ")
 //a=a.replace(/\?/g," ")
 a=a.replace(/\;/g,",") // -- was " " 19/02/20
 
 a=U2L(a);
 a=ClWeb(a);
 return a

}

function Select(ID)
{
 var el=document.getElementById(ID);
 if (el===null || el===undefined) return;
 el.select();
}

function Focus(ID)
{
 var el=document.getElementById(ID);
 if (el===null || el===undefined) return;
 el.focus();
}

function FocSel(El)
{
  if (El === null ) return ;
  if (El === undefined ) return ;
  if (El.disabled ) return;
  El.select();
  El.focus();
}

function Trim(str)
{
 str=str+""
 var j,smb
 for ( j=0 ; j< str.length ; j++ )
 {
  smb=str.charCodeAt(j)
  if ( smb < 33 )
   {
    str=str.substr(1)
   }
  else break ; 
 }

 for ( j=str.length-1 ; j< 0 ; j-- )
 {
   smb=str.charCodeAt(j)
   if ( smb <33 )
   {
    str=str.substr(0,str.length-1)
   }
   else break ;
 }

 return str
}

function ParseTxt(Str,Dlm,Start,Fin)
 {
  Str=Str+'';
  var arr=new Array(80);
  arr=Str.split(Dlm);
  var st;
  var i;
  if (Str.indexOf(Dlm)<0 && Start===1) {return Str;}
  if (Str.indexOf(Dlm)<0 && Start>1) {return '';}
  if (Start<1) {Start=1;}
  if (Fin>arr.length) {Fin=arr.length;}
  if (Start>arr.length) {return '';}
  st=arr[Start-1];
  for (i=Start;i<Fin;i++)
    {
       st=st+Dlm+arr[i]; 
    }
  return st;
 }

function getCookie(c_name)
{
 if (document.cookie.length>0)
  {
   c_start=document.cookie.indexOf(c_name + "=");
   if (c_start!==-1)
     { 
      c_start=c_start + c_name.length+1 ;
      c_end=document.cookie.indexOf(";",c_start);
      if (c_end==-1) c_end=document.cookie.length;
      return unescape(document.cookie.substring(c_start,c_end));
     } 
  }
 return "";
}


function setCookie(c_name,value,expiredays)
 {
  var exdate=new Date();
  exdate.setDate(exdate.getDate()+expiredays);
  var vl=c_name+"="+escape(value)+((expiredays==null) ? "" :";expires="+exdate.toGMTString())
  //alert("cookie_name:"+c_name+"  cookie_vl:"+vl)
  document.cookie=vl
 }

function HrefWithoutFirst(win,dlm)
{
 if ( typeof win == 'undefined' ) { win=self }
 if ( typeof dlm == 'undefined' ) { dlm="&FIRST=1" }

 if ( dlm.indexOf("=") == -1 ) dlm=dlm+"="
 
 var hrf=win.location.href
 var hrf1=ParseTxt(hrf,"http://",2,2)
 //if ( !isNaN(hrf1.substr(0,1)) ) hrf=hrf1
 //alert("HrefWithoutFirst:"+hrf)
 if (hrf.indexOf(dlm) > -1 )
 {
  var res=HrefWithoutPrmS(hrf,dlm)
  //alert("res="+res)
  return res
 }

 dlm="&NEW=1"
 if (hrf.indexOf(dlm) > -1 )
 {
  hrf=ParseTxt(hrf,dlm,1,1)+ParseTxt(hrf,dlm,2,2)
 }

 dlm="&NEWPAGE=1"
 if (hrf.indexOf(dlm) > -1 )
 {
  hrf=ParseTxt(hrf,dlm,1,1)+ParseTxt(hrf,dlm,2,2)
 }

 return hrf
}

function HrefWithoutPrm(win,dlm)
{
 var hrf=win.location.href
 if ( typeof dlm == 'undefined' ) { return hrf; }
 return HrefWithoutPrmS(hrf,dlm)
}

function HrefWithoutPrmS(hrf,dlm)
{
 //alert("hrf="+hrf+"  dlm="+dlm )
 if (hrf.indexOf(dlm) > -1 )
 {
  if (dlm.indexOf("=")==-1 ) dlm=dlm+"="

  var hrf1=ParseTxt(hrf,dlm,1,1)
  var hrf2=ParseTxt(hrf,dlm,2,2)
  if ( hrf2.length > 0 )
   {
    if (hrf2.substr(0,1) !== "&")
    {
     if (hrf2.indexOf("&") > -1 )
      { hrf2="&"+ParseTxt(hrf2,"&",2,80) }
     else { hrf2 = "" }
    }
   }
  hrf=hrf1+hrf2 
 }
  //alert("w1procg.HrefWithoutPrm: hrf="+hrf)
  return hrf
 }

function GetHrf(HRF)
{
  var prm='w1procg.GetHrf;'+HRF
  //alert("GetHrf.prm="+prm+"   jb="+GetJB() )
  var hrf=<m:serverExec expr='N HRF,A S HRF=$$^W4PRMSRV(PRM) S A=$$GET^W4STACK(HRF) S:A="" A="PUSTO" W A' varName='PRM' varValue='prm' />
  hrf=Trim(hrf)
  hrf=unescape(hrf)
  //alert("w1prcb.GetHrf.hrf="+hrf)
  return hrf
}

function BackHref(HRF,WIN,BTO)
{
  if ( typeof WIN == 'undefined' ) { WIN=self }
  var win=WIN
 
  if ( HRF.indexOf("!") == -1 && window.top == window.self )
  {
    <%@ include file="w4prsmnback.jsp" %>
  }
  if ( HRF.indexOf("!") > -1 ) HRF=HRF.substr(0,HRF.length-1)

  if ( typeof BTO == 'undefined' ) { BTO="" }

  if ( BTO == '1' )
  { RestTmpOrd() }

  var hrf=GetHrf(HRF)
  //alert("BackHref.hrf="+hrf)
  console.log("BackHref.hrf="+hrf)

  if ( hrf.indexOf("&PRSNLPROC") > -1)
  {
    <%@ include file="w4prsmnback.jsp" %>
  }

  hrf=HrefWithoutPrmS(hrf,"&PRSNLPROC")

  //alert("BackHref.hrf="+hrf+" WIN="+WIN+" HRF="+HRF) 
  if (hrf.indexOf("UNDEF") == -1 && hrf !== '' && hrf !=='PUSTO')
   {
    //alert("win.location.href="+hrf)
    WIN.location.href=hrf;
    return true;
   } 

   return false;
}

function Back2HrfFirst(IND,win,JSP)
{
  if ( typeof win == 'undefined' ) win=self
  if ( typeof JSP == 'undefined' ) JSP=""

  var hrf=GetHrf(IND)
  if ( JSP !=="" && hrf.indexOf(hrf,JSP) > -1 || JSP == "" )
  { 
   if ( hrf.indexOf("&FIRST=1")<0 )
   { 
    hrf=HrefWithoutPrmS(hrf,"&FIRST")
    hrf=hrf+"&FIRST=1"
   }
  }

  if ( hrf.indexOf(".jsp?") < 0 ) return false

  win.location.replace(hrf)
  return true
}


function PutHrf(HRF,hrf)
{
  if ( typeof HRF == "undefined" ) HRF=""
  if ( typeof hrf == "undefined" ) hrf=""
  if ( HRF == "" || hrf == "" ) return

  hrf=escape(hrf)

  if ( HRF == "REPBACK" ) HRF="REPBACK-S"

  var prm="w1procg.PutHrf;"+HRF+";"+hrf
  //alert("PutHrf:"+hrf)
  //var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N NMHRF,HRF S NMHRF=$P(PRM,";"),HRF=$P(PRM,";",2,200) D PUT^%W1PRM(NMHRF,HRF) W 1' varName='PRM' varValue='prm' />
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W4STACK(PRM) W 1' varName='PRM' varValue='prm' />
}

function Fmt(NMB,DEC)
 {
   if (NMB.length===0) {NMB='0.0';}
   if (isNaN(NMB)) {NMB='0.0';}
   var integ=ParseTxt(NMB,'.',1,1);
   if ( integ == "" ) integ= 0
   var drob=ParseTxt(NMB,'.',2,2);
   var lendr=drob.length;
 
   if (DEC===0) return Math.round(NMB);
   if (DEC<0) return Math.round(NMB);
 
   if (lendr<DEC) 
     {
       var dr=drob;
       for (var i=lendr; i<DEC ; i++ )
        {
             dr=dr+'0';
        }
        dr=dr.substr(0,DEC);
        return (integ+'.'+dr);
     }
 
   if (lendr>DEC) 
     {
       var dr=drob.substr(0,DEC);
       var drl=+drob.substr(DEC,1);
       if (drl>4) {dr=+dr+1;}
       dr=dr+''
       lendr=dr.length
       if (lendr<DEC) 
        {
          for (var i=lendr; i<DEC ; i++ )
             dr='0'+dr;
        }
       if (lendr>DEC) 
        {
         integ=+integ+1;
         dr='0000000000000'
         dr=dr.substr(0,DEC);
        }
       return (integ+'.'+dr);
     }
    return NMB;
 }

//DisplayMetrics metrics = new DisplayMetrics();

function KindOfDevice()
{
 return 0
 /*
 getActivity().getWindowManager().getDefaultDisplay().getMetrics(metrics);
 var float yInches= metrics.heightPixels/metrics.ydpi;
 var float xInches= metrics.widthPixels/metrics.xdpi;
 var double diagonalInches = Math.sqrt(xInches*xInches + yInches*yInches);
 if (diagonalInches>=11) return 0 
 if (diagonalInches>=7) return 1
 return 2
 */
}

function PrsnlBack()
{
 //var to="w4prsmnu.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&FIRST=1"
 var to="w4bo.jsp?JB="+GetJB()+"&FIRST=1"
 <m:if expr='+$$GETP^%W1PRM("PRSNLMENU")'>
  setTimeout('self.location.replace("'+to+'")',2000)
 </m:if>
}

function EnterPressed(cd)
{
 if ( cd !== 13 ) return false
 var old=sessionStorage.getItem("ttold");
 if ( old == null ) old=0 
 var tt=new Date().getTime()
 sessionStorage.setItem("ttold",tt)
 if (tt-old <400)  return false
 return true
}




