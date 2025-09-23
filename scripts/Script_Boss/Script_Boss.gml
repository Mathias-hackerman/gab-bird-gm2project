randomize();

function scr_boss_parado(){
	sprite_index = spr_BossWA
	
	
	
	
	
	//Timer
	_count0 += 1;
	if _count0 > 600 {
		estado = scr_boss_escolher_estado;
		_count0 = 0;
	}
}
function scr_boss_escolher_estado(){
	sprite_index = spr_BossWA
	if alarm[0] <= 0{
		var _ataque = choose(scr_boss_ataque_1, scr_boss_ataque_2)
		estado = _ataque
		alarm[0] = 600;
		
	}
} 
function scr_boss_ataque_1(){
	sprite_index = spr_BossWA_Attack1
	_target = obj_GabBird
	if !instance_exists(obj_BossWA_Mao_Direita) and !instance_exists(obj_BossWA_Mao_Esquerda){
		instance_create_layer(irandom_range(_target.x + 600, _target.y + 300), -285, "Instances", obj_BossWA_Mao_Direita);
		instance_create_layer(irandom_range(_target.x - 600, _target.y - 300), -285, "Instances", obj_BossWA_Mao_Esquerda);	
	}
	
	
	//Voltando para a escolha
	_count1 += 1;
	if _count1 > room_speed * 15{
		estado = scr_boss_parado;
		_count1 = 0;
		instance_destroy(obj_BossWA_Mao_Direita)
		instance_destroy(obj_BossWA_Mao_Esquerda);
	}
}
function scr_boss_ataque_2(){
	sprite_index = spr_BossWA_Attack2

	
	//Criando as bolas de fogo
	cooldown1--;
	if cooldown1 < 0{
		instance_create_layer(irandom_range(obj_GabBird.x + 300, obj_GabBird.x - 300), 0,"Instances", obj_BossWA_Projetil);
		cooldown1 = cooldown1_max;
	}
	
	
	
	//Voltando para a escolha de ataques
	_count2 += 1;
	if _count2 > 600{
		estado = scr_boss_parado;
		_count2 = 0;
	}
}
