W4DTMRPR ; [ 30.10.22 15:59 ] [ 07.04.22 20:08 ] [ 
SET(PRM) ; 
 N DAT,TIME,DD,MM,YY
 S DAT=$P(PRM,";")
 S DD=$E(DAT,1,2)
 S MM=$E(DAT,4,5)
 S YY=$E(DAT,7,8)
 ;
 S TM=$P(PRM,";",2)
 ;
 S ST="sudo date -s 20"_YY_"-"_MM_"-"_DD
 ZSY ST
 ;
 ZSY "sudo date -s "_TM
 ZSY "sudo /sbin/hwclock --systohc"
 H 10
 D LOADPRNPRG^W4SERV
 Q
 ;
HR ;
 W "<select style=""background-color:yellow"" "
 W " name=""SHAAhr"" id=""SHAAhrid"" "
 W " >"
 N I F I=0:1:23 D
 .W "<option value="""_I_""" "
 . I I=+$$T^%L1TIME($H) W " selected=""selected"" "
 .W ">"
 . W $TR($J(I,2)," ",0)
 .W "</option>",!
 W "</select>",!
 Q
 ;
 ;
MN ;
 W "<select style=""background-color:yellow"" "
 W " name=""SHAAmn"" id=""SHAAmnid"" "
 W " >"
 ;
 N I,TM
 F I=0:1:59 D
 .W "<option value="""_I_""""
 .S TM=$P($$T^%L1TIME($H),":",2)
 .I +I=+TM W " selected=""selected"" "
 .W " >"_$TR($J(I,2)," ",0)_"</option>",!
 W "</select>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
