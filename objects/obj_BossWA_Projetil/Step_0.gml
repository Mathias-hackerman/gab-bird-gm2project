colisao_com_parede = place_meeting(x,y+1,obj_Parede)

vspeed = 10;

if colisao_com_parede {
	vspeed = 0;
	contadorPROJETIL++;
}
if contadorPROJETIL > 300{
	instance_destroy();
}