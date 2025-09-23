// Os recursos de script mudaram para a v2.3.0; veja
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para obter mais informações
function Script_Boss_WB_DEBOAS(){
	sprite_index = spr_WB_Boss_DEBOAS
	WB_b_count1++;
	
	
	if WB_b_count1 > room_speed * 5 {
		estado_Boss_WB = Script_Boss_WB_Ataque
		WB_b_count1 = 0;
	}
}
function Script_Boss_WB_Ataque(){
	sprite_index = spr_WB_Boss_Ataque1
	WB_b_count2++
	cool_down_WB_count++;
    if cool_down_WB_count > cool_down_WB {
		instance_create_layer(3, 591, "Instances", obj_Boss_WB_projetil);
		cool_down_WB_count = 0;
		cool_down_WB = room_speed * irandom_range(2, 3.5);
	}
	
	
	
	
	
	//contador
	if WB_b_count2 > room_speed * irandom_range(10, 15) {
		estado_Boss_WB = Script_Boss_WB_DEBOAS;
		WB_b_count2 = 0;
	}
}