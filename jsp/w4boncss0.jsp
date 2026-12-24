
<!-- -------------------- w4boncss.jsp ---------------- -->
<style>
@font-face {
    font-family: 'open_sans_hebrewbold';
    src: url('./ttf/opensanshebrew-bold-webfont.woff2') format('woff2'),
         url('./ttf/opensanshebrew-bold-webfont.woff') format('woff');
    font-weight: normal;
    font-style: normal;

}

@font-face {
    font-family: 'open_sans_hebrewregular';
    src: url('./ttf/opensanshebrew-regular-webfont.woff2') format('woff2'),
         url('./ttf/opensanshebrew-regular-webfont.woff') format('woff'),
         url('./ttf/OpenSansHebrew-Regular.ttf') format('truetype');
    font-weight: normal;
    font-style: normal;

}

@font-face {
    font-family: 'otzar';
    src: url('./otzar/Otzar1.ttf') format('truetype');
    font-weight: normal;
    font-style: normal;
}

.txtnorm {
  font-family: otzar ; //open_sans_hebrewregular;
  font-size: <m:out expr='$S($$1024^W4WDSCR:18,1:20)' />px;
  font-weight:normal
}

.txtbold {
  font-family: otzar ; //open_sans_hebrewbold;
  font-size: <m:out expr='$S($$1024^W4WDSCR:18,1:20)' />px;
  font-weight:bold;
}

.roundsize {
 width: 30px;
 height:28px
} 

.tbl {
 width:100%;
 font-family: otzar ; //open_sans_hebrewregular;
 font-size: <m:out expr='$S($$1024^W4WDSCR:14,1:16)' />px;
}

.tblbon {
 width:100%;
 height:50%;
 cellspacing:0;
 cellpadding:4
}

.tblbon1 {
 width:100%;
 height:<m:out expr='$S($$1024^W4WDSCR:50,1:63)' />%;
 cellspaing:0;
 cellpadding:10 ;
 border-radius:8px;
 border:2px solid #b8cbef
}

.tdselobj {
 font-family : otzar ; //open_sans_hebrewregular;
 font-size: <m:out expr='$S($$1024^W4WDSCR:"20px",1:"26px")' />;
 padding-right:7px;
}

.tblselobj {
 position:absolute ;
 font-family : otzar ; //open_sans_hebrewregular;
 font-size: <m:out expr='$S($$1024^W4WDSCR:"20px",1:"24px")' />;
 padding-right:7px;
 width:<m:out expr='$S($$1024^W4WDSCR:97,1:107)' />px;
 height:<m:out expr='$S($$1024^W4WDSCR:78,1:80)' />px;
 border:2px solid #b8cbef;
 border-radius:8px;
 background-color:rgba(255, 255, 255,1);
 display:none;
 zIndex:100;
}

.txtobj {
  font-family: otzar ; //open_sans_hebrewregular;
  font-size: <m:out expr='$S($$1024^W4WDSCR:20,1:22)' />px;
}

.tdkbnum {
 font-family : otzar ; //open_sans_hebrewbold;
 font-size: <m:out expr='$S($$1024^W4WDSCR:"20px",1:"26px")' />;
 font-weight:bold;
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

.tdkbc {
 text-align:center;
 font-size: <m:out expr='$S($$1024^W4WDSCR:"20px",1:"26px")' />;
 font-weight:bold;
 background-color:#534e93;
 color:white;
 border-radius:8px;
 cursor:pointer;
}

.divdop {
  width:<m:out expr='$S($$1024^W4WDSCR:28,1:33)' />px;
  height: 0px;
  <m:if expr='+$$1024^W4WDSCR'>
  margin: 7px 18px 7px 18px;
  </m:if>
  <m:if expr='+$$1024^W4WDSCR=0'>
  margin: 8px 20px 8px 20px;
  </m:if>
  border: solid 2px #534e93;
  background-color: #534e93;
  border-radius:8px
}

.tdobjnum {
 font-family : otzar ; //open_sans_hebrewbold;
 font-size: <m:out expr='$S($$1024^W4WDSCR:"20px",1:"26px")' />;
 font-weight:bold;
 padding-right:7px;
 border-left:solid 2px #b8cbef
}

.mainitem {
 width:100%;
 cellspacing:0;
 cellpadding:4;
 font-family: otzar ; //open_sans_hebrewregular;
 font-size: <m:out expr='$S($$1024^W4WDSCR:15,1:17)' />px;
 font-weight:bold;
 background-color:#ededed
}

.tdmsgbon {
 background-color:#534e93;
}

.msgtxt {
 background-color: rgba(255,255,255,1) ;
 color : #534e93;
 font-family: otzar ; //open_sans_hebrewbold;
 font-size: <m:out expr='$S($$1024^W4WDSCR:15,1:17)' />px;
 
}
</style>

