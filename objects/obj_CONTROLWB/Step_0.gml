if obj_GabBird.cima and obj_GabBird.ground {
	instance_create_layer(obj_GabBird.x, obj_GabBird.y + 15, "Fumacinha", obj_Fumacinha);
}

TimeCountWB++;


if TimeCountWB > IntervalWB {
	instance_create_layer(0, irandom_range(0, 1080), "Passarinhos", obj_Passarinho);
	TimeCountWB = 0;
}


if room = WB_Boss and !instance_exists(obj_ColisorPorta) and !instance_exists(obj_WB_Boss) {
	instance_create_layer(obj_GabBird.x, obj_GabBird.y, "Instances_1", obj_ColisorPorta);
}


//Criar Luz na fase

