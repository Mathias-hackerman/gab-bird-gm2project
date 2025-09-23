
#region //Colisao
if place_meeting(x + hspFB, y, obj_Parede){
	while !place_meeting(x + sign(hspFB), y, obj_Parede){
			x += sign(hspFB);
		}
	
		hspFB = 0;
	}

	x += hspFB;

	if place_meeting(x, y + vspFB, obj_Parede){
		while !place_meeting(x, y + sign(vspFB), obj_Parede){
			y += sign(vspFB);
		}
	
		vspFB = 0;
	
	}

	y += vspFB
#endregion
#region //Gravidade
	if !place_meeting(x,y+1,obj_Parede) {
	vspFB += grvFB;
}
#endregion
#region //Verificando Player
targFB = obj_GabBird;

if distance_to_object(targFB) <= disFB {
	modo_de_ataque = true;
} else {
	modo_de_ataque = false;
	
}

#endregion
#region //Ataque
	if modo_de_ataque = true {
	
	hspFB = vspFB * dirFB
	image_xscale = sign(dirFB);
	dirFB = targFB.direcao
	
	
	
	
	
		
		
	}

#endregion
show_debug_message(modo_de_ataque);;