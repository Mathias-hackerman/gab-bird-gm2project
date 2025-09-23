// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function scr_crocodilo_de_boas(){
	vspeed = 0
	var _targetC = obj_GabBird
	sprite_index = spr_Crocodilo_DEBOAS
	x = lerp(x, _targetC.x, .05)
	
	_count1Croc++;
	if _count1Croc = room_speed * 5 {
		estado_Crocodilo = scr_crocodilo_preparando_ataque;
		_count1Croc = 0;
	}
}
function scr_crocodilo_preparando_ataque(){
	_count2Croc++;
	
	hvelocC = 0;
	
	if _count2Croc = room_speed * 1 {
		estado_Crocodilo = scr_crocodilo_atacando;
		_count2Croc = 0;
	}
	
}
function scr_crocodilo_atacando(){
	sprite_index = spr_Crocodilo_PUTASSO
	vspeed = -10
	x = lerp(x,obj_GabBird.x, .02);
	if  y <= pos_limite {
		estado_Crocodilo = scr_crocodilo_voltando;
	}
}
function scr_crocodilo_voltando(){
	vspeed = 10;
	x = lerp(x,obj_GabBird.x, .02);
	if y >= pos_inicial {
		estado_Crocodilo = scr_crocodilo_de_boas;
	}
}