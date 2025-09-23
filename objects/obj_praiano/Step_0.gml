/// @description Insert description here
// You can write your code in this editor

if !place_meeting(x,y+1,obj_Parede) {
	vvelocE += gravidadeE;
}
hvelocE = velocE * dir

if (hvelocE != 0){
	image_xscale = sign(dir);
}
#region //Colisao
if place_meeting(x + hvelocE, y, obj_Parede){
	while !place_meeting(x + sign(hvelocE), y, obj_Parede){
		x += sign(hvelocE);
	}
	
	hvelocE = 0;
}

x += hvelocE;

if place_meeting(x, y + vvelocE, obj_Parede){
	while !place_meeting(x, y + sign(vvelocE), obj_Parede){
		y += sign(vvelocE);
	}
	
	vvelocE = 0;
	
}

y += vvelocE
if derrota = false{
	if place_meeting(x + hvelocE, y, obj_colisorEd){
		while !place_meeting(x + sign(hvelocE), y, obj_colisorEd){
			x += sign(hvelocE);
		}
	
		hvelocE = 0;
		dir = dir * -1;
	}
}
#endregion 
#region //Mudando Para ataque
if distance_to_object(obj_GabBird) < distancia {
	ataque = true;
} else {
	ataque = false;
}
#endregion
#region //Atque muito pika mlk
if (ataque = true) {
	sprite_index = spr_praiano_WALKING;
	hvelocE = 16 * dir;
	
} else {
	sprite_index = spr_praiano_IDLE;
	hvelocE = velocE*dir
}

#endregion
if (derrota = true) {
	sprite_index = spr_Beraldinho_MORTO;
	alarm[0] = room_speed * 5;
	hvelocE = 0;
	velocE = 0;
}
// Inherit the parent event
event_inherited();

