<!-- -------------------- w4alert.jsp ---------------- -->
<style>
#alertOverlay {
  position: fixed;
  inset: 0;
  background: rgba(0,0,0,0.4);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 9999;
}

#alertBox {
  background: #f2f2f2;
  border: 1px solid #666;
  padding: 20px;
  width: 1px;
  height: 1px;
  text-align: center;
  font-family: Arial, sans-serif;
  box-shadow: 0 4px 10px rgba(0,0,0,.4);
  border-radius: 10px; 
}

#alertBox button {
  margin-top: 15px;
  padding: 5px 18px;
}
</style>

<div id="alertOverlay" style="display:none">
  <div id="alertBox">
    <div id="alertText"></div>
    <button onclick="w1prcgCloseAlert()">OK</button>
  </div>
</div>


