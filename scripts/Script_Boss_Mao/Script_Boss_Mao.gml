// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_Boss_Mao_Identificando_Alvo(){
	_count1Mao++;
	var target_mao = obj_GabBird;
	x = target_mao.x
	if _count1Mao > 120{
		estadoMao = Script_Boss_Mao_Atacando;
	}
	
}
function Script_Boss_Mao_Atacando(){
	
	var _contato_parede_mao = place_meeting(x,y+1,obj_Parede);
	vspeed = 10;
	if _contato_parede_mao {
		estadoMao = Script_Boss_Mao_Voltando_Para_Posicao_Inicial;
	}

}
function Script_Boss_Mao_Voltando_Para_Posicao_Inicial(){
	var _posicao_incial_mao = -285
	vspeed = -5;
	if y = _posicao_incial_mao {
		estadoMao = Script_Boss_Mao_Identificando_Alvo;
	}
}