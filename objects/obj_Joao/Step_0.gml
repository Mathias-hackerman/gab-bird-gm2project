TimeCountJ++;

if TimeCountJ > IntervalJ {
	instance_create_layer(x,y,"Shoot", obj_bala_Joao);
	TimeCountJ = 0;
}