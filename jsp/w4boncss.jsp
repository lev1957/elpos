
<!-- -------------------- w4boncss.jsp ---------------- -->
<style>
 .btnclose {
  position:absolute;
  left:<m:out expr='$S($$1024^W4WDSCR:47,1:48)' />%;
  width:<m:out expr='$S($$1024^W4WDSCR:6,1:4)' />%;
 }

@font-face {
    font-family: 'OpenSansHebrew-Bold';
    src: url('w4opshb-bold.ttf') format('truetype');
    font-weight: normal;
    font-style: normal;

}

@font-face {
    font-family: 'OpenSansHebrew-Regular';
    src: url('w4opshb-reg.ttf') format('truetype');
    font-weight: normal;
    font-style: normal;

}

@font-face {
    font-family: 'otzar';
    src: url('w4otzar.ttf') format('truetype');
    font-weight: normal;
    font-style: normal;
}

 .ifr {
   position: absolute;
   border: 2px ridge #dddddd;
   visibility: hidden;
   height:0;top:0;
   width:0;
   z-index: 100;
   font-family: Arial;
   font-size:"_$$^W3FSZ(11)_";
   background-color: rgba( 255, 255, 255, 1);
   color: black;
 }

.closebigorder {
 position:absolute; 
 top:10px;
left:10px;
 zIndex:100
} 

td,span,p {
  <m:out expr='$$NORMFONT^W4BONCSS' />;
  <m:out expr='$$TBLFONTSIZE^W4BONCSS' />;
  font-weight:normal
}

.txthdnorm {
  <m:out expr='$$NORMFONT^W4BONCSS' />;
  <m:out expr='$$HDFONTSIZE^W4BONCSS' />;
  <m:if expr='$$TAHOMA^W4BONCSS'>
  font-weight:bold
  </m:if>
}

.txtnorm {
  <m:out expr='$$NORMFONT^W4BONCSS' />;
  <m:out expr='$$HDFONTSIZE^W4BONCSS' />;
  font-weight:normal;
  color:<m:out expr='$$COLORV^W4BONCSS' />
}

.txtbold {
  <m:out expr='$$BOLDFONT^W4BONCSS' />;
  <m:out expr='$$HDFONTSIZE^W4BONCSS' />;
  font-weight:bold;
}

.txttime {
  <m:out expr='$$BOLDFONT^W4BONCSS' />;
  <m:out expr='$$ORDFONTSIZE^W4BONCSS' />;
  font-weight:bold;
  text-align:center;
}

.txtnomord {
  <m:out expr='$$NORMFONT^W4BONCSS' />;
  <m:if expr='+$$OPENHEBREW^W4BONCSS=0'>
   <m:out expr='$$HDFONTSIZE^W4BONCSS' />;
  </m:if>
  <m:if expr='+$$OPENHEBREW^W4BONCSS'>
   font-size:18px;
  </m:if>
  font-weight:bold;
}

.roundsize {
 width: 30px;
 height:28px
} 

.tbl {
 width:100%;
 <m:out expr='$$NORMFONT^W4BONCSS' />;
 <m:out expr='$$TBLFONTSIZE^W4BONCSS' />;
}

.tblcnc {
 width:100%;
 <m:out expr='$$BOLDFONT^W4BONCSS' />;
 <m:out expr='$$TBLFONTSIZE^W4BONCSS' />;
}

.tblbon {
 width:100%;
 height:50%;
}

.tblbon1 {
 width:100%;
 height:<m:out expr='$S($$TAHOMA^W4BONCSS:50,1:50)' />%;
 border-radius:8px;
 border:2px solid #b8cbef
}

.tdobjnum {
 <m:out expr='$$NORMFONT^W4BONCSS' />; 
 <m:out expr='$$KBFONTSIZE^W4BONCSS' />; 
 font-weight:bold;
 padding-right:7px;
 border-left:solid 2px #b8cbef
}

.tdselobj {
 <m:out expr='$$NORMFONT^W4BONCSS' />; 
 <m:out expr='$$KBFONTSIZE^W4BONCSS' />; 
 padding-right:7px;
}

.tblselobj  {
 position:absolute ;
 <m:out expr='$$NORMFONT^W4BONCSS' />; 
 <m:out expr='$$KBFONTSIZE^W4BONCSS' />; 
 padding-right:7px;
 width:<m:out expr='$S(+$$1024^W4WDSCR=0:97,1:107)' />px;
 height:<m:out expr='$S($$TAHOMA^W4BONCSS:78,1:80)' />px;
 border:2px solid #b8cbef;
 border-radius:8px;
 background-color:rgba(255, 255, 255,1);
 display:none;
 zIndex:100;
 <m:if expr='$$1024^W4WDSCR'>
  font-weight:bold
 </m:if>
}

.txtobj, .tblselobj td {
 <m:if expr='+$$OPENHEBREW^W4BONCSS=0'>
  <m:out expr='$$NORMFONT^W4BONCSS' />; 
  <m:out expr='$$KBFONTSIZE^W4BONCSS' />; 

  <m:if expr='$$TAHOMA^W4BONCSS'>
  font-weight:bold
  </m:if>
 </m:if>

 <m:if expr='+$$OPENHEBREW^W4BONCSS'>
  <m:out expr='$$NORMFONT^W4BONCSS' />; 
  font-size:20px
 </m:if>
}

.tdkbnum {
 <m:out expr='$$NORMFONT^W4BONCSS' />; 
 <m:out expr='$$KBFONTSIZE^W4BONCSS' />; 
 <m:if expr='$$OTZAR24^W4BONCSS' >
 font-weight:bold;
 </m:if>
 text-align:center; 
 border: 2px solid #b8cbef;
 border-radius:8px;
 width:8%;
 cursor:pointer
}

.tdkbdel {
 background-color:#e80000;
 border-radius:8px
}

.tdkbc,.kbshow {
 text-align:center;
 <m:out expr='$$KBFONTSIZE^W4BONCSS' />; 
 background-color:<m:out expr='$$COLORV^W4BONCSS' />;
 color:white;
 border-radius:8px;
 cursor:pointer;
 font-weight:bold
}


.kbshow {
 <m:out expr='$$NORMFONT^W4BONCSS' />; 
 <m:out expr='$$KBFONTSIZE^W4BONCSS-$S($$1024^W4WDSCR:0,1:1)' />; 
 position:absolute;

 <m:if expr='+$$1024^W4WDSCR=0&($$OPENHEBREW^W4BONCSS=0)' >
 height:43px;
 top:33px;
 width:50px;
 </m:if>

 <m:if expr='+$$1024^W4WDSCR=0&($$OPENHEBREW^W4BONCSS)' >
 height:45px;
 top:27px;
 width:50px;
 </m:if>

 <m:if expr='+$$1024^W4WDSCR&($$OPENHEBREW^W4BONCSS)' >
 height:40px;
 top:33px;
 width:50px;
 </m:if>

 <m:if expr='$$OTZAR24^W4BONCSS' >
 height:40px;
 top:33px;
 width:50px;
 </m:if>

 <m:if expr='$$TAHOMA^W4BONCSS' >
 height:37px;
 top:31px;
 width:47px;
 </m:if>

 <m:if expr='$$ARIAL^W4BONCSS' >
 height:42px;
 top:34px;
 width:48px;
 </m:if>
}


#kbshow {
 position:absolute;
 color:white;
 <m:if expr='+$$1024^W4WDSCR=0' >
 top:-20px;
 left:<m:out expr='$S(+$$1024^W4WDSCR=0:10,1:0)' />px;
 </m:if>

 <m:if expr='$$TAHOMA^W4BONCSS' >
 top:-9px;
 left:<m:out expr='$S(+$$1024^W4WDSCR=0:10,1:8)' />px;
 font-weight:bold
 </m:if>

 <m:if expr='$$ARIAL^W4BONCSS' >
 top:-12px;
 left:10px;
 </m:if>
} 


.divdop {
  width:<m:out expr='$$WDDOPKAV^W4BONCSS' />px;
  height: 0px;

  <m:if expr='$$TAHOMA^W4BONCSS'>
  margin: 7px 8px 7px 8px;
  </m:if>

  <m:if expr='$$ARIAL^W4BONCSS'>
  margin: 8px 9px 8px 9px;
  </m:if>

  <m:if expr='$$OPENHEBREW^W4BONCSS!($$OTZAR24^W4BONCSS)'>
   margin: 7px 8px 7px 8px;
  </m:if>

  <m:if expr='$$1024^W4WDSCR=0&(+$$OPENHEBREW^W4BONCSS=0)'>
  margin: 8px 15px 8px 15px;
  </m:if>

  border: solid 2px <m:out expr='$$COLORV^W4BONCSS' />;
  background-color: <m:out expr='$$COLORV^W4BONCSS' />;
  border-radius:8px
}

#tbldop td,p {
 <m:if expr='+$$OPENHEBREW^W4BONCSS=0'>
  <m:out expr='$$NORMFONT^W4BONCSS' />; 
  <m:out expr='$$KBFONTSIZE^W4BONCSS' />; 
  <m:if expr='$$TAHOMA^W4BONCSS'>
  font-weight:bold
  </m:if>
 </m:if>

 <m:if expr='+$$OPENHEBREW^W4BONCSS'>
  <m:out expr='$$NORMFONT^W4BONCSS' />; 
  <m:out expr='$$DOPFONTSIZE^W4BONCSS' />; 
 </m:if>
}

.hddop {
  color:<m:out expr='$$COLORV^W4BONCSS' />;

 <m:if expr='+$$OPENHEBREW^W4BONCSS=0'>
  <m:out expr='$$NORMFONT^W4BONCSS' />; 
  <m:out expr='$$KBFONTSIZE^W4BONCSS' />; 
  <m:if expr='$$TAHOMA^W4BONCSS'>
  font-weight:bold
  </m:if>
 </m:if>

 <m:if expr='+$$OPENHEBREW^W4BONCSS'>
  <m:out expr='$$NORMFONT^W4BONCSS' />; 
  <m:out expr='$$DOPFONTSIZE^W4BONCSS' />; 
 </m:if>
}

.ordhd {
 <m:if expr='+$$OPENHEBREW^W4BONCSS=0' >
  text-align:center;
  font-weight:bold;
  <m:out expr='$$BOLDFONT^W4BONCSS' />; 
  <m:out expr='$$ORDFONTSIZE^W4BONCSS' />; 
 </m:if>

 <m:if expr='+$$OPENHEBREW^W4BONCSS' >
  text-align:center;
  <m:out expr='$$NORMFONT^W4BONCSS' />; 
  <m:out expr='$$ORDFONTSIZE^W4BONCSS' />; 
 </m:if>
}

.timeord,.timeprn {
 text-align:center;
 <m:out expr='$$NORMFONT^W4BONCSS' />; 
 <m:out expr='$$ORDFONTSIZE^W4BONCSS' />; 
 padding:2px;
 margin:2px;
}

.timeprn {
 background-color:grey;
 color:white;
 font-weight:bold
}

.mainitem {
 width:100%;
 cellspacing:0;
 cellpadding:4;

 <m:out expr='$$ORDFONTSIZE^W4BONCSS' />; 
 <m:out expr='$$BOLDFONT^W4BONCSS' />; 
 font-weight:bold;

 background-color:#ededed
}

.tdmsgbon {
 background-color:<m:out expr='$$COLORV^W4BONCSS' />;
}

.msgtxt {
 background-color: rgba(255,255,255,1) ;
 color : <m:out expr='$$COLORV^W4BONCSS' />;
 <m:out expr='$$NORMFONT^W4BONCSS' />; 
 <m:out expr='$$ORDFONTSIZE^W4BONCSS' />; 
 font-weight:bold;
}


.tbcmb {
 width:100%;
 border-radius:8px;
 border:2px solid #b8cbef;
 <m:if expr='+$$OPENHEBREW^W4BONCSS=0'>
  <m:out expr='$$NORMFONT^W4BONCSS' />; 
  <m:out expr='$$KBFONTSIZE^W4BONCSS' />; 
 </m:if>

 <m:if expr='+$$OPENHEBREW^W4BONCSS'>
  <m:out expr='$$BOLDFONT^W4BONCSS' />; 
  <m:out expr='$$DOPFONTSIZE^W4BONCSS' />; 
  font-weight:bold 
 </m:if>
}


.tbcmb td, .w4cmbbox td {
 <m:out expr='$$NORMFONT^W4BONCSS' />; 

 <m:if expr='+$$OPENHEBREW^W4BONCSS'>
  font-size:<m:out expr='$S($$1024^W4WDSCR:"18px",1:"22px")' />; 
 </m:if>

 <m:if expr='+$$OPENHEBREW^W4BONCSS=0'>
  <m:out expr='$$KBFONTSIZE^W4BONCSS' />; 
 </m:if>

 margin: 7px;

 <m:if expr='$$TAHOMA^W4BONCSS'>
  font-weight:bold;
 </m:if>
}


.allbonshd {
 <m:out expr='$$NORMFONT^W4BONCSS' />; 
 <m:out expr='$$KBFONTSIZE^W4BONCSS' />; 
 font-weight:bold;
 text-align:center;
 color:white
}

.ordsfrwd {
 position:absolute;
 top:<m:out expr="$$ORDARRTOP^W4BONCSS" />px ;
 left:0px;
}

.ordsback {
 position:absolute;
 top:<m:out expr="$$ORDARRTOP^W4BONCSS" />px ;
 left:<m:out expr="$$ORDARRBACK^W4BONCSS" />px ;
}

.tdadds {
 font-size:<m:out expr='$$TBLFONTSIZE^W4BONCSS' />;
 text-align:right;
 color:#0a0a0a;

 /*
 <m:if expr='+$$OPENHEBREW^W4BONCSS=0' >
 font-weight:bold; 
 </m:if>
 */
}

.tdqnt {
 background: linear-gradient(lightgrey,#ededed,lightgrey);
 border : 1px solid lightgrey ;
 border-radius:4px;
}

.tdqnt {
 color:#0a0a0a;
}

.tdcmtit {
 color:brown;
 font-weight:bold;
}

.cmtit {
 color: #534E93;
 padding-left:3px;
 padding-right:3px;
}
</style>




