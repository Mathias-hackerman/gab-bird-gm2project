/// @description Inserir descrição aqui
// Teclas
direita = keyboard_check(ord("D"));
esquerda = keyboard_check(ord("A"));
corrida = keyboard_check_pressed(ord("S"));
cima = keyboard_check_pressed(ord("W"));
voo = keyboard_check(vk_space);
ground = place_meeting(x,y+1,obj_Parede);
estou_na_parede = place_meeting(x-1,y,obj_Parede) || place_meeting(x+1,y,obj_Parede);
em_cima_do_inimigo = place_meeting(x,y+1,obj_Beraldinho);
atingido_pelo_inimigo = place_meeting(x-1,y,obj_Beraldinho);
atingido_pelo_praiano = place_meeting(x-1,y,obj_praiano);
atingido_por_projetil_WB = place_meeting(x-1,y,obj_Boss_WB_projetil);
atingido_por_meteoro_WC = place_meeting(x-1,y,obj_Meteor);
atingido_por_explosao_WC = place_meeting(x-1,y,obj_explosion);
entrar_na_porta = keyboard_check(vk_enter);
equipar = keyboard_check(ord("E"))
em_contato_com_arma = place_meeting(x,y,obj_item_arminha);
em_contato_com_porta = place_meeting(x,y,obj_ColisorPorta);
if(estou_na_parede){
	if(vveloc > 1){
		vveloc = 1;
		if(cima){
			vveloc -= 13;
			hveloc += 5;
		}
	}
}
hveloc = direcao * veloc

#region //Mortes
//Definindo a morte

if place_meeting(x,y+1,obj_colisorMORTE) or place_meeting(x-1,y,obj_colisorMORTE) or place_meeting(x+1,y,obj_colisorMORTE) {
	morte = true;
} else if (atingido_pelo_inimigo) {
	morte = true;
} else if place_meeting(x,y,obj_bala_Joao) {
	morte = true;
} else if place_meeting(x,y,obj_BossWA_Mao_Direita) {
	morte = true;
} else if place_meeting(x,y,obj_BossWA_Mao_Esquerda){
	morte = true;
} else if place_meeting(x,y,obj_BossWA_Projetil){
	morte = true;
} else if (atingido_pelo_praiano) {
	morte = true;
} else if place_meeting(x,y,obj_Crocodilo) {
	morte = true;
} else if (atingido_por_projetil_WB) {
	morte = true;
} else if (atingido_por_meteoro_WC) {
	morte = true;
} else if (atingido_por_explosao_WC) {
	morte = true;
} else if (place_meeting(x,y+1, obj_Lava)){
	morte = true;
} else if (place_meeting(x,y+1, obj_BossFINAL_HANDS_P1_D)){
	morte = true ;
} else {
	morte = false
}
//Setando checkpoint
if morte = true {
	if room = WAboss {
		room_goto(WAbossp1);
	}
	x = obj_CheckPoint.x
	y = obj_CheckPoint.y
}
#endregion
#region//Movimento
hveloc = (direita - esquerda) * veloc;
//Coyote Time
if (ground){
	coyote_time = coyote_time_max;
}
#endregion
#region//Gravidade
if !ground {
	vveloc += gravidade;
} else {
	coyote_time--;
}
#endregion
#region//Pulo
if cima and coyote_time > 0 {
	coyote_time = 0;
	vveloc = 0;
	vveloc -= 13;
}
#endregion
#region//Botao de Corrida
if corrida {
	if !ground{
		if (global.stamina > 0){	
			if (hveloc < 0)
			{
				hveloc = hveloc - velCorrida;
				global.stamina -= 1;
			} else {
				hveloc = hveloc + velCorrida;
				global.stamina -= 1;
			}
	    }
		alarm[0] = room_speed * 10;
	}
	
}
else
{
	hveloc = hveloc;
}
#endregion
#region//Voo
if voo {
	if !ground and !cima{
		gravidade = 0.1;
	}
} else {
	gravidade = 0.5;
}
#endregion
#region//Colisão
if place_meeting(x + hveloc, y, obj_Parede){
	while !place_meeting(x + sign(hveloc), y, obj_Parede){
		x += sign(hveloc);
	}
	
	hveloc = 0;
}

x += hveloc;

if place_meeting(x, y + vveloc, obj_Parede){
	while !place_meeting(x, y + sign(vveloc), obj_Parede){
		y += sign(vveloc);
	}
	
	vveloc = 0;
	
}

y += vveloc
#endregion
#region//Animação
if direita and ground {
	sprite_index = spr_GabBird_MOVING
} else if esquerda and ground{
	sprite_index = spr_GabBird_MOVING
} else if (vveloc != 0){
	sprite_index = spr_GabBird_FLYING
} else {
	sprite_index = spr_GabBird_IDLE
}
#endregion
#region //Desbloqueando Mundo 2


#endregion