<html>
<style>

.table-cell {
  position: relative;
  padding: 10px;
  border: 1px solid #000;
}

.div-element {
  position: absolute;
  background-color: lightgray;
  color:black;
  width: 100px;
  height: 100px;
  display: none;
  bottom: 0;
  left: -100px;
}

[dir="ltr"] .div-element {
  left: auto;
  right: -100px;
}
</style>

<script>
function OnClick(el)
{
 var divel=el.querySelector('.div-element')
 divel.style.display="block"
}

function OnLoad()
{
}
</script>

<body onLoad="OnLoad()" >
<div align="center">
<BR><BR><BR>
<table dir="rtl" width="60%" border="1">
  <tr>
    <td class="table-cell" width="10%" onClick="OnClick(this)" >
      <div class="div-element">This div content</div>
       This cell content
    </td>
    <td class="table-cell" onClick="OnClick(this)">&nbsp;</td>
    <td>&nbsp;</td>
  </tr>
</table>
</div>
</body>
