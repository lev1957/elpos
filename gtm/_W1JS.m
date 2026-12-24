%W1JS ; [ 18.12.25 17:07 ] [ 31.10.24 15:35 ] [ 08.06.23 07:35 ] 
 D ADDROW,PARSE,LEN,BDIKA,CLRNMB
 Q
ADDROW ; --> LenDlm(), Parse()
 W "function AddRowOrd(Tbl,Str,Dlm)",!
 W " {",!
 ;;W "   alert(""Tbl=""+Tbl+""  Str=""+Str+""  Dlm=""+Dlm)",!
 W "   var t=document.getElementById(Tbl);",!
 W "   var last=t.rows.length;",!
 W "   var newrow=t.insertRow(last);",!
 W "   for (i=1;i<=LenDlm(Str,Dlm);i++)",!
 W "     {",!
 W "       x=newrow.insertCell(0);",!
 W "     }",!
 W "   for (i=0;i<LenDlm(Str,Dlm);i++)",!
 W "     {",!
 W "        var fld=Parse(Str,Dlm,i+1,i+1);",!
 W "        newrow.cells[i].innerHTML=fld;",!
 W "     }",!
 W " }",!
 W !
 Q
PARSE ; -- no call
 W "function Parse(Str,Dlm,Start,Fin)",!
 W " {",!
 W "  Str=Str+'';",!
 W "  var arr=new Array(80);",!
 W "  arr=Str.split(Dlm);",!
 W "  var st;",!
 W "  var i;",!
 W "  if (Str.indexOf(Dlm)<0 && Start===1) {return Str;}",!
 W "  if (Str.indexOf(Dlm)<0 && Start>1) {return '';}",!
 W "  if (Start<1) {Start=1;}",!
 W "  if (Fin>arr.length) {Fin=arr.length;}",!
 W "  if (Start>arr.length) {return '';}",!
 W "  st=arr[Start-1];",!
 W "  for (i=Start;i<Fin;i++)",!
 W "    {",!
 W "       st=st+Dlm+arr[i]; ",!
 W "    }",!
 W "  return st;",!
 W " }",!
 W !
 Q
LEN ; -- no call
 W "function LenDlm(Str,Dlm)",!
 W " {",!
 W "  return Str.split(Dlm).length;",!
 W " }",!
 W !
 Q
TBLSEL ; --> Parse(), LenDlm(), SetCellSel()
 W "function CellSel(IDC,SEL)",!
 W "  {",!
 W "    var i,sel;",!
 W "    sel=""<option>""+Parse(SEL,""~"",1,1)+""</option>"";",!
 W "    for (i=2;i<=LenDlm(SEL,""~"");i++)",!
 W "      { sel=sel+""<option>""+Parse(SEL,""~"",i,i)+""</option>""; }",!
 ;;W "    alert('sel='+sel);",!
 W "    document.getElementById(IDC).innerHTML="
        W "'<select id=""SelMenu"" onchange=""SetCellSel(IDC)"">'+sel+'</select>';",!
 W "  }",!
 W !
 W "function SetCellSel(IDC)",!
 W "  {",!
 W "      var x=document.getElementById(""SelMenu"");",!
 W "      var y=document.getElementById(IDC);",!
 W "      y.innerHTML=x.options[x.selectedIndex].text;",!
 W "  }",!
 W !
 Q
DELROW ; -- no call
 W "function DelRow(Tbl,NRow)",!
 W " {",!
 W "   var t=document.getElementById(Tbl);",!
 W "   if (t !== null)",!
 W "     { t.deleteRow(NRow); }",!
 W " }",!
 W !
 Q
BDIKA ; --> Msg(),ClearFld(),Parse()
 W "function BDIKA(FLD,NMFLD,MIN,SUG)",!
 W " {",!
 W "  var sug=Parse(SUG,""-"",1,1);",!
 W "  var fld=document.getElementById(FLD);",!
 W "  if (fld===null) { Msg('FLDNOTDEF',FLD) ; return false; }",!
 W "  var fldvl=ClearFld(FLD);",!
 W "  fldvl=fldvl.replace(/-/g,'')",!
 ;
 I $$POLYGON^W4PRM D
 .W "  if ( FLD == 'STREET' ) {",!  
 . W "  if (fldvl.indexOf(',')<0) { MsgFoc(FLD,'FLDMUST',NMFLD+'!D','font-size:"_$$^W3FSZ(18)_";background-color:yellow');return false; }",!
 . W "  if (ParseTxt(fldvl,',',1,1)=='' || ParseTxt(fldvl,',',2,2)=='') { MsgFoc(FLD,'FLDMUST',NMFLD+'!D','font-size:"_$$^W3FSZ(18)_";background-color:yellow');return false; }",!
 .W " }",!!  
 ;
 W "  if (sug==='TEL') {",!
 W "    fldvl=fldvl.replace(/!/g,'')",!
 W "  }",!
 W "  var fldvl1=fldvl.replace(/ /g,'')",!
 ;;W "  alert(FLD+'='+Asc(fldvl))",!
 W "  var fldlen=fldvl1.length;",!
 W "  if (fldlen<1 && SUG.indexOf(""\-M"")>-1 ) { MsgFoc(FLD,'FLDMUST',NMFLD+'!D','font-size:"_$$^W3FSZ(18)_";background-color:yellow');return false; }",!
 W "  if (fldlen<1 && SUG.indexOf(""\-M"")===-1 ) {return true;}",!
 W "  var MAX=999;",!
 W !
 I $$^%W1LNG="H" D
 .W "  if (sug==='TEL') {",!
 .W "    if (fldlen<7 ) { MsgFoc(FLD,'FLDMIN',NMFLD+'!D;7');return false; }",!
 .W "    if (fldlen>"_$S($$^%W1LNG="H":11,1:14)_") { MsgFoc(FLD,'FLDMAX',NMFLD+'!D;"_$S($$^%W1LNG="H":11,1:14)_"');return false;}",!
 .W "    var vln=Parse(fldvl,'-',1,1)+Parse(fldvl,'-',2,2);",!
 .W "    if (isNaN(vln)===true) { MsgFoc(FLD,'FLDNUM',NMFLD+'!D');return false;}",!
 .W "    return true;",!
 .W "   }",!
 W !
 W "  if (sug==='EM') {",!
 W "    if (fldlen<7 ) { MsgFoc(FLD,'FLDMIN',NMFLD+'!D;7');return false; }",!
 W "    var pre=Parse(fldvl,'@',1,1);",!
 W "    var post=Parse(fldvl,'@',2,2);",!
 W "    if (post.length === 0) { MsgFoc(FLD,'FLDERR',NMFLD+'!D');return false; }",!
 W "    var post1=Parse(post,'.',1,1);",!
 W "    var post2=Parse(post,'.',2,2);",!
 W "    if (post1.length === 0) { MsgFoc(FLD,'FLDERR',NMFLD+'!D');return false; }",!
 W "    if (post2.length === 0) { MsgFoc(FLD,'FLDERR',NMFLD+'!D');return false; }",!
 W "    return true;",!
 W "   }",!
 W !
 W "  if (sug==='TX') {",!
 W "    if (isNaN(fldvl)===false) { MsgFoc(FLD,'FLDTXT',NMFLD+'!D');return false; }",!
 W "  }",!
 W !
 W "  if (sug==='N') {",!
 W "    if (isNaN(fldvl)===true) { MsgFoc(FLD,'FLDNUM',NMFLD+'!D');return false; }",!
 W "  }",!
 W !
 W "  if (sug==='NA') {",!
 W "    if (isNaN(fldvl.substr(0,1))===true && fldvl !== ""."" ) { MsgFoc(FLD,'FLDNUM',NMFLD+'!D');return false; }",!
 W "  }",!
 W !
 W " var MINS=MIN+'';",!
 W " if (MINS.indexOf('-')>-1)",!
 W "   { MAX=Parse(MINS,'-',2,2);",!
 W "     MIN=Parse(MINS,'-',1,1);",!
 W "   }",!
 W " if (isNaN(MAX) === false ) ",!
 W "  { ",!
 W "   if (fldlen>MAX) ",!
 W "      { MsgFoc(FLD,'FLDMAX',NMFLD+'!D;'+MAX);",!
 W "        return false;",!
 W "      }",!
 W "  }",!
 W !
 W " if (isNaN(MIN)===false)",!
 W "  {",!
 W "     if ( MIN>0 ) {",!
 W "         if (fldlen<MIN) { MsgFoc(FLD,'FLDMIN',NMFLD+'!D;'+MINS);return false; }",!
 W "     }",!
 W "  }",!
 W " return true;",!
 W " }",!
 W !
CLRFLD ;
 W "function ClearFld(FLD) ",!
 W "{",!
 W " var fl=document.getElementById(FLD);",!
 W " if ( fl === null) return 'NULL';",!
 w " var fld=fl.value;",!
 ;;W "  alert('CLRFLD1: '+FLD+'='+fld)",!
 W " if (fld.length === 0) {return '';}",!
 W "  var a=fld;",!
 W " if (fld.charCodeAt(0) === 160 )"
 W "  {",!
 W "     a=a.substr(1);",!
 W "  }",!
 W " if (fld.charCodeAt(0) === 32 )"
 W "  {",!
 W "     a=a.substr(1);",!
 W "  }",!
 W " if (a.charCodeAt(0) === 34 )"
 W "  {",!
 W "     a=a.substr(1,a.length-2);",!
 W "  }",!
 W " var i,a1,smb;",!
 W " var a1=""""",!
 W "  for (i=0; i<a.length; i++)",!
 W "  {",!
 W "   smb=a.charCodeAt(i)",!
 W "   if (smb>31 && smb < 127 || smb>1000 )",!
 W "     {a1=a1+a.substr(i,1)}",!
 W "   }",!
 ;;W "  alert('CLRFLD2: '+FLD+'='+fld)",!
 W " return a1;",!
 W "}",!
 W !
ASC ;
 W "function Asc(VL)",!
 W " {",!
 W "  VL=VL+'';",!
 W "  var st='';",!
 W "  for (var j=0; j<VL.length; j++)",!
 W "    {st=st+VL.charCodeAt(j)+',';}",!
 W "  st=st.substr(0,st.length-1);",!
 W "  return st;",!
 W " }",!
 Q
CLRNMB ;
 W "function ClearNmb(Vl) ",!
 W "{",!
 W "  var a=Vl+'';",!
 W "  if (a.length === 0) {return '';}",!
 W "   var i ;",!
 W "   var a1='' ",!
 W "   for (i=0 ; i <a.length ; i++ )",!
 W "     {",!
 W "       if (Vl.charCodeAt(i) <45 || Vl.charCodeAt(i) > 57 ) continue ;",!
 W "       if (Vl.charCodeAt(i) == 47 ) continue ;",!
 W "       a1=a.substr(i)",!
 W "       break;",!
 W "      }",!
 W "   return a1;",!
 W "}",!
 Q
DT ;
 W "function VldDD(DID)",!
 W " {",!
 W "   var dd=document.getElementById(DID);",!
 W "   if ( dd.value>31 ) {",!
 ;W "      dd.value="""";",!
 W "      dd.select();",!
 W "      dd.focus();",!
 W "   }",!
 W " }",!
 W !
 W "function VldMM(MID)",!
 W " {",!
 W "   var mm=document.getElementById(MID);",!
 W "   if (mm.value>12 ) {",!
 ;W "      mm.value="""";",!
 W "      mm.select();",!
 W "      mm.focus();",!
 W "   }",!
 W " }",!
 W !
 W "function VldYY(YY)",!
 W " {",!
 W " }",!
 W !
 Q
READONLY ;
 W !
 W "function ReadOnly(RKV)",!
 W "{",!
 W "var rkv=document.getElementById(RKV);",!
 W "if (rkv===null) {return;}",!
 W "rkv.readOnly=true;",!
 W "}",!
 W !
 Q
DISABLE ;
 W !
 W "function Disable(RKV)",!
 W "{",!
 W "var rkv=document.getElementById(RKV);",!
 W "if (rkv===null) {return;}",!
 W "rkv.disabled=true;",!
 W "}",!
 W !
 Q
SETFOCUS ;
 W !
 W "function SetFocus(RKV)",!
 W "{",!
 W "var rkv=document.getElementById(RKV)",!
 W "if (rkv===null) {return;}",!
 W "rkv.focus();",!
 W "}",!
 W !
 Q
FORMAT ;
 W !
 W "function Format(NMB,DEC)",!
 W "{",!
 W "  if (NMB == null || NMB == undefined ) return ''",!
 W "  if (typeof DEC =='undefined' ) DEC=2",!
 W "  if (NMB.length===0) {NMB=""0.0"";}",!
 W "  if (isNaN(NMB)) {NMB=""0.0"";}",!
 W "  var integ=ParseTxt(NMB,""."",1,1);",!
 W "  var drob=ParseTxt(NMB,""."",2,2);",!
 W "  var lendr=drob.length;",!
 W !
 W "  if (DEC===0) return Math.round(NMB);",!
 W "  if (DEC<0) return Math.round(NMB);",!
 W !
 W "  if (lendr<DEC) ",!
 W "    {",!
 W "      var dr=drob;",!
 W "      for (var i=lendr; i<DEC ; i++ )",!
 W "       {",!
 W "            dr=dr+'0';",!
 W "       }",!
 W "       dr=dr.substr(0,DEC);",!
 W "       return (integ+"".""+dr);",!
 W "    }",!
 W !
 W "  if (lendr>DEC) ",!
 W "    {",!
 W "      var dr=drob.substr(0,DEC);",!
 W "      var drl=+drob.substr(DEC,1);",!
 W "      if (drl>4) {dr=+dr+1;}",!
 W "      dr=dr+''",!
 W "      lendr=dr.length",!
 W "      if (lendr<DEC) ",!
 W "       {",!
 W "         for (var i=lendr; i<DEC ; i++ )",!
 W "            dr='0'+dr;",!
 W "       }",!
 W "      if (lendr>DEC) ",!
 W "       {",!
 W "        integ=+integ+1;",!
 W "        dr='0000000000000'",!
 W "        dr=dr.substr(0,DEC);",!
 W "       }",!
 W "      return (integ+"".""+dr);",!
 W "    }",!
 W "   return NMB;",!
 W "}",!
 W !
 Q
MSG ; --> LenDlm(),ParseTxt()
 W "function Message(txt)",!
 W " {",!
 W "  var a=""""",!
 W "  for (var i=0;i<LenDlm(txt,"","");i++)",!
 W "   {a=a+String.fromCharCode(ParseTxt(txt,",",i+1,i+1))}",!
 W "   alert(a)  ",!
 W " }",!
 Q
NEWORD ;
 W "function NewOrd(jb,code)",!
 W "{",!
 N A,B
 S A="""w3orddet.jsp?JB=""+jb+""&CODE=""+code"
 W " var wn=self.location.replace("_A_"+""&FULLWIN=1"")",!
 W "}",!
 W !
 Q
BACK2MAIN ;
 W "function Back2Main()",!
 W " {",!
 W "  self.location.replace("""_$$MAINWEB^W3PRM_""");",!
 W " }",!
 W !
 Q
MOD ;
 W "function Mod(Nmb1,Nmb2)",!
 W " {",!
 W "  if (Nmb1<0) Nmb1=-Nmb1;",!
 W "  if (Nmb2<0) Nmb2=-Nmb2;",!
 W "  while (Nmb1-Nmb2 >= 0)",!
 W "   {",!
 W "      Nmb1=Nmb1-Nmb2;",!
 W "   }",!
 W "    return Nmb1;",!
 W " }",!
 W !
 Q
ROUNDBUT(ID,TXT,ONCLICK,STYLE,DOP) ;
 D ^W4BUTTON(ID,TXT,ONCLICK,$G(STYLE),$G(DOP))
 Q
 W $$ROUNDTB(ID,$G(TXT),$G(ONCLICK),$G(STYLE),$G(DOP)) ;
 Q
 ;
ROUNDTB(ID,TXT,ONCLICK,STYLE,DOP) ;
 N DOPIMG,DOPHEIGHT,BG,WD,FS S BG="",FS=""
 S DOPIMG="",HG=20,WD=""
 ;
 I $G(DOP)="",$$GET^%W1PRM("COLOR")'["<UNDEF" D
 .N CL S CL=$$GET^%W1PRM("COLOR")
 .I $G(^[$$^W3MAIN]W3COLOR(CL,"BTNWH")) S DOP="wh,22"
 ;
 I $G(DOP)="-" S DOP=""
 ;
 I $G(DOP)'="" D
 .S DOPIMG=$P(DOP,",")
 .S:$P(DOP,",",2) HG=$P(DOP,",",2)
 .S BG=$P(DOP,",",3)
 .S WD=$P(DOP,",",4)
 .S FS=$P(DOP,",",5)
 ;
 ;;I $$GET^%W1PRM("REST"),DOPIMG="" S DOPIMG="rest"
 ;
 N TB
 S TB="<table id="""_ID_""" dir="""_$$^%W1DIR_""" border=""0"""
 S TB=TB_" cellspacing=""0px"" cellpadding=""0px"""
 S TB=TB_" style=""border-spacing:0px;cursor:default"_$S($L(BG):";background-color:"_BG,1:"")
 S TB=TB_";"_$$FONTFM^W3CSS
 I FS S TB=TB_";font-size:"_$$^W3FSZ(FS)
 ;
 S TB=TB_""""
 I HG S TB=TB_" height="""_HG_"px"""
 I WD S TB=TB_" width="""_WD_"px"""
 S TB=TB_">"
 S TB=TB_"<tr>"
 ;
 I $$^%W1DIR="RTL" D
 .S TB=TB_"<td style=""padding:0""><img src=""w3roundr"_DOPIMG_".png"" /></td>"
 I $$^%W1DIR="LTR" D
 .S TB=TB_"<td style=""padding:0""><img src=""w3roundl"_DOPIMG_".png"" /></td>"
 ;
 S TB=TB_"<td style=""background: url(w3roundm"_DOPIMG_".png)"
 I WD S TB=TB_";width:100%"
 S TB=TB_";padding:0;text-align:center;"_$G(STYLE)_""" "_$$^W4TOUCH_"="""_ONCLICK_""">&nbsp;"_TXT_"&nbsp;</td>"
 ;
 I $$^%W1DIR="RTL" D
 .S TB=TB_"<td style=""padding:0""><img src=""w3roundl"_DOPIMG_".png"" /></td>"
 I $$^%W1DIR="LTR" D
 .S TB=TB_"<td style=""padding:0""><img src=""w3roundr"_DOPIMG_".png"" /></td>"
 ;
 S TB=TB_"</tr></table>"
 Q TB
 ;
 ;
NOSELECT ;
 Q  ; -- 08/06/23
 ;
 W "<script>",!
 ;
 W "function disabletext(e){",!
 W "return false",!
 W "}",!
 ;
 W "function reEnable(){",!
 W "return true",!
 W "}",!
 ;
 W "var b=navigator.appName;",!
 W "if (b.indexOf(""Explorer"")>-1 )",!
 W " { document.onselectstart=new Function (""return false"") }",!
 W "else if (b.indexOf(""Opera"")>-1 )",!
 W " { document.onmousedown=new Function (""return false"") }",!
 W "else {",!
 W " if (window.sidebar){",!
 W "   document.onmousedown=disabletext",!
 W "   document.onclick=reEnable",!
 W "     }",!
 W " }",!
 W "</script>",!
 Q
CLEARSEL ;
 W "<script>",!
 W "function clearSelection() {",!
 W " var sel ;",!
 ;;W " alert(0)",!
 W " if(document.selection && document.selection.empty)",!
 W " {",!
 ;;W "  alert(1)",!
 W "  document.selection.empty() ;",!
 W " }",!
 W " else if(window.getSelection)",!
 W " {",!
 W "  sel=window.getSelection();",!
 ;;W "  alert(sel)",!
 W "  if(sel && sel.removeAllRanges)",!
 W "  { sel.removeAllRanges() ;}",!
 W " }",!
 W "}",!
 W "</script>",!
 Q
 ;
NOSELTBL(TBL) ;
 W "<script>",!
 W "function disabletext(e){",!
 W "return false",!
 W "}",!
 ;
 W "function reEnable(){",!
 W "return true",!
 W "}",!
 ;
 W "var b=navigator.appName;",!
 W "if (b.indexOf(""Explorer"")>-1 )",!
 W " { GetId('"_TBL_"').onselectstart=new Function (""return false"") }",!
 W "else if (b.indexOf(""Opera"")>-1 )",!
 W " { GetId('"_TBL_"').onmousedown=new Function (""return false"") }",!
 W "else {",!
 W " if (window.sidebar){",!
 W "   GetId('"_TBL_"').onmousedown=disabletext",!
 W "   GetId('"_TBL_"').onclick=reEnable",!
 W "     }",!
 W " }",!
 W "</script>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
