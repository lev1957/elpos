W4LBLRAD(IDL,IDC,CHK,RZ,NM) ; [ 14.09.25 10:40 ] [ 07.09.25 11:11 ] [ 26.11.21 05:35 ] 
 I $G(NM)="" S NM="lblrad"
 W "<input type=""radio"" name="""_NM_""" id="""_IDC_""" style=""display:none"" checked="""" >"
 I '$G(RZ) S RZ=30
 W "<label id ="""_IDL_""" for="""_IDC_""" onClick=""ClickLabelRadio('"_IDL_"','"_IDC_"','"_RZ_"')"" >"
  I '$G(CHK) W "<img src=""w4radn.png"" height="""_RZ_""" width="""_RZ_"px"">"
  I $G(CHK) W "<img src=""w4radc.png"" height="""_RZ_""" width="""_RZ_"px"" >"
 W "</label>"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
