W4LBLCHK(IDL,IDC,CHK,RZ) ; [ 16.01.23 18:42 ] [ 18.11.21 05:45 ] [ 17.11.21 13:55 ] 
 W "<input type=""checkbox"" id="""_IDC_""" style=""display:none"" "
 I $G(CHK) W "checked=""checked"" "
 W ">"
 I '$G(RZ) S RZ=30
 W "<label id ="""_IDL_""" for="""_IDC_""" onClick=""ClickLabelChk('"_IDL_"','"_IDC_"','"_RZ_"')"""">"
  I '$G(CHK) W "<img src=""w4chkboxn.png"" height="""_RZ_""" width="""_RZ_"px"">"
  I $G(CHK) W "<img src=""w4chkboxc.png"" height="""_RZ_""" width="""_RZ_"px"" >"
 W "</label>"
 Q
 
 
 
 
 
