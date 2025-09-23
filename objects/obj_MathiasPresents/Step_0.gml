_countTitle1++;


if _countTitle1 > room_speed * 5{
	instance_create_layer(x,y,"Instances", obj_InAssociation);
	instance_destroy();
}