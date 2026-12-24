<style>
.w4cmbbox {
 border: <m:out expr='$$BORDER^W4CMBBOX' />;
 position:absolute;
 font-size:<m:out expr='$$FONTSIZE^W4CMBBOX' />;
 border-radius:6px;
 line-height:<m:out expr='$$LINEHEIGHT^W4CMBBOX' />px;
 overflow:none;
 <m:out expr='$$FONTFAMILY^W4CMBBOX' />;
 background-color:<m:out expr='$$BG^W4CMBBOX' />;
}

.cmbbox td {
 padding-right:<m:out expr='$$PADDING^W4CMBBOX' />px;
 padding-left:<m:out expr='$$PADDING^W4CMBBOX' />px;
}

.tr0 {
 color:grey;
}

.cmbcur {
 background-color:rgba(0,0,0,.1);
 border:grey 
}

#trcmbdown,#trcmbup {
 background-color:<m:out expr='$$BGARROW^W4CMBBOX' />;
 height:<m:out expr='$$HEIGHTARROW^W4CMBBOX' />px;
}

#trcmbdown,#trcmbup td {
 padding-right:0;
 padding-left:0;
 background-color:lightgrey;
 text-align:center;
}

#cmbdown,#cmbup {
 text-align:center;
}
</style>



