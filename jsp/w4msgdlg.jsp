<dialog id="dialogMsga"  dir="<m:out expr='$$^%W1DIR' />"
 style="position:absolute;top:<m:out expr='$$^W4KF(-150)' />px;width:<m:out expr='$$^W4KF(400)' />px;height:<m:out expr='$$^W4KF(200)' />px"
>

<p id="dialogSpace1"></p>

<div id="dialogMsgaTxt"
 style="text-align:center;<m:out expr="$$FONTFM^W4CSS1"/>;font-size:<m:out expr='$$^W3FSZ(16)' />"
>
</div> 

 <p id="dialogSpace2"></p>

 <div align="center" >
  <input type="button" id="dialogButtonClose"
    style="display:none;color:grey;width:<m:out expr='$$^W4KF(70)' />px;height:<m:out expr='$$^W4KF(50)' />px;<m:out expr='$$FONTFM^W4CSS1' />;font-size:<m:out expr='$$^W3FSZ(14)' />"
    value="<m:out expr='$$^%W1DICT("CLOSE")' />"
    onClick="GetId('dialogMsga').close()"
  />

  <table id="dialogTblYesNo" style="display:none" >
   <tr>
    <td>
     <button id="dialogButtonYes"
      style="color:green;width:<m:out expr='$$^W4KF(70)' />px;height:<m:out expr='$$^W4KF(50)' />px;<m:out expr='$$FONTFM^W4CSS1' />;font-size:<m:out expr='$$^W3FSZ(14)' />"
      onClick="GetId('dialogMsga').close();procDialYes(prmDialYes)"
     >
     </button>
    </td>

    <td>&nbsp;</td>
    <td>
     <button id="dialogButtonNo"
       style="color:red;width:<m:out expr='$$^W4KF(70)' />px;height:<m:out expr='$$^W4KF(50)' />px;<m:out expr='$$FONTFM^W4CSS1' />;font-size:<m:out expr='$$^W3FSZ(14)' />"
       onClick="GetId('dialogMsga').close();procDialNo(prmDialNo)"
      >
      </button>
    </td>
   </tr>
 </table>
 
 <div id="dialogDivSelect" style="display:none" >
  <select id="dialogSelect" style="font-size:<m:out expr='$$^W3FSZ(14)' />" >
  </select>
  <p id="dialogSpace3">&nbsp;</p>
  <input type="button"
    style="color:green;width:<m:out expr='$$^W4KF(70)' />px;height:<m:out expr='$$^W4KF(50)' />px;<m:out expr='$$FONTFM^W4CSS1' />;font-size:<m:out expr='$$^W3FSZ(14)' />"
    value="<m:out expr='$$^%W1DICT("SUBMIT")' />"
    onClick="GetId('dialogMsga').close();procDialSelect()"
  />
 </div>

 </div>
</dialog>




























