GRAF ; GRAFIKA IN %S2ERG1 (CTRL+"<-" = ON ,CTRL+F6 - OFF) [ 05/23/99  4:58 PM ] [ 03/04/94 12:18 PM ]
  N %GR,%RR
G S %GR(1)="`1234567890-=\"  ; 14
  S %GR(2)="QWERTYUIOP[]"    ; 12
  S %GR(3)="ASDFGHJKL;'"     ; 11
  S %GR(4)="ZXCVBNM,./"      ; 10
  ;
  S %GR(5)="~!@#$%^&*()_+|"  ; 14
  S %GR(6)="qwertyuiop{}"    ; 12
  S %GR(7)="asdfghjkl:"""    ; 11
  S %GR(8)="zxcvbnm<>?"      ; 10
  ;
  S %RR(1)="176,179,177,178,219,220,221,222,223,240,254,196,205,186"  ; 14
  S %RR(2)="218,194,191,174,175,241,242,243,246,201,203,187"          ; 12
  S %RR(3)="195,197,180,252,250,249,248,247,204,206,185"              ; 11
  S %RR(4)="192,193,217,171,172,251,253,200,202,188"                  ; 10
  ;
  S %RR(5)="173,161,162,163,164,165,166,167,168,169,170,239,244,245"  ; 14
  S %RR(6)="214,210,183,224,225,226,227,228,229,213,209,184"          ; 12
  S %RR(7)="199,215,182,230,231,232,233,234,198,216,181"              ; 11
  S %RR(8)="211,208,189,235,236,237,238,212,207,190"                  ; 10
  ;
  S %SYM="" F I=1:1:8 S %SYM=%SYM_%GR(I)
  S %GRA="" F I=1:1:8 F I2=1:1:$L(%RR(I),",") S %GRA=%GRA_$C($P(%RR(I),",",I2))
  Q
GRA(ARG) ;
  I $A(ARG)>32&($A(ARG)<127) S ARG=$TR(ARG,%SYM,%GRA)
  Q ARG
HELP ;
  N %GR,%RR,LIN,KOD D G
  U $P:(NOECHO:NOWRAP)
  W #,%ENG F LIN=1:1:4 W !!?LIN>1*5+(LIN*3) D
  .F I=1:1:$L(%RR(LIN),",") S KOD=$P(%RR(LIN+4),",",I) W "  ",$C(KOD),"  "
  .; W !?LIN>1*5+(LIN*3) F I=1:1 S KOD=$P(%RR(LIN),",",I) Q:KOD=""  W "  " X %LIGHT W $C(KOD) X %XCL W "  "
  .W !?LIN>1*5+(LIN*3) X %LIGHT F I=1:1 S KOD=$P(%RR(LIN),",",I) Q:KOD=""  W "  " W $C(KOD) W "  "
  .X %XCL
  .W !?LIN>1*5+(LIN*3) F I=1:1:$L(%RR(LIN),",") W "  " W $E(%GR(LIN),I) W "  "
  Q
