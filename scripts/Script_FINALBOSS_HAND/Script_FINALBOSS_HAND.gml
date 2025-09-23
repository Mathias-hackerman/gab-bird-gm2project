 // Os recursos de script mudaram para a v2.3.0; veja
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para obter mais informações
function Script_Final_Boss_Mao_Identificando_Alvo(){
	pensamentos = "Identificando Alvo"
	count1H++;
	var target_H = obj_GabBird;
	x = target_H.x
	if count1H > 120{
		estadoMao_WC = Script_Final_Boss_Mao_Atacando;
	}
	
}
function Script_Final_Boss_Mao_Atacando(){
	pensamentos = "Atacando"
	var _contato_parede_mao_H = place_meeting(x,y+1,obj_colisor_H_FINALBOSS_P1);
	vspeed = 20;
	if _contato_parede_mao_H {
		estadoMao_WC = Script_Final_Boss_Mao_Voltando_Para_Posicao_Inicial;
	}

}
function Script_Final_Boss_Mao_Voltando_Para_Posicao_Inicial(){
	pensamentos = "Voltando"
	vspeed = -5;
	if y <= -700 {
		estadoMao_WC = Script_Final_Boss_Mao_Identificando_Alvo;
	}
}