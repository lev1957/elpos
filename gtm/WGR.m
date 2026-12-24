WGR ; [ 20.10.21 11:50 ] [ 27.05.10 09:20 ] [
 W !?20,"***********************************"
 W !?20,"*   GLOBAL RESTORING FROM W.G     *"
 W !?20,"***********************************"
Z R !!,"KILL OLD GLOBALS ? (Y/N) <Y>",OTB
  I OTB="" S OTB="Y"
  I OTB="^" Q
  I OTB'="Y",OTB'="N" G Z
  I OTB="Y" D
  .S N="" F  S N=$O(^SHP("%GSW4",N)) Q:N=""  D
  ..S A=$G(^(N)) Q:A?.P
  ..S GL="^"_$$SPA^%L1FRM(^(N))
  ..Q:'$D(@GL)
  ..D
  ...I $$SPA^%L1FRM(A)="W4OPT" D  Q
  ....K ^W4OPT0 M ^W4OPT0=^W4OPT K ^W4OPT
  ...K @GL
  ..W !,GL_" - KILLED",!
  ;
  D ^%L1GI
  S N="" F  S N=$O(^W4OPT("BO",N)) Q:N=""  D
  .I $D(^W4OPT0("BO",N,"PSWLVL")) D
  ..S ^W4OPT("BO",N,"PSWLVL")=^W4OPT0("BO",N,"PSWLVL")
  Q
 
 
 
 
 
