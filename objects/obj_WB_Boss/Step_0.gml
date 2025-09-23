script_execute(estado_Boss_WB);

if hp_WB <=0 {
	derrota_WB = true
}
if obj_GabBird.atingido_por_projetil_WB {
	hp_WB = 10;	
} else {
	hp_WB = hp_WB;
}
if derrota_WB = true {
	vspeed = 5;
}
if place_meeting(x,y,obj_colisorMORTE) {
	instance_destroy();
}