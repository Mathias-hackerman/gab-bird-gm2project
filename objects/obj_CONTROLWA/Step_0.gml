if obj_GabBird.cima and obj_GabBird.ground {
	instance_create_layer(obj_GabBird.x, obj_GabBird.y + 15, "Fumacinha", obj_Fumacinha);
}

TimeCount++;

if TimeCount > Interval {
	instance_create_layer(0, irandom_range(925, 97), "Naves", obj_Navezinha);
	TimeCount = 0;
}

if room = WAboss and global.desbloqueou_WB = true and !instance_exists(obj_ColisorPorta){
	instance_create_layer(obj_GabBird.x, obj_GabBird.y, "Instances", obj_ColisorPorta);
} 