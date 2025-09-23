_countTitle2++;


if _countTitle2 > room_speed * 5{
	instance_create_layer(x,y,"Instances", obj_Title);
	instance_create_layer(x,y,"Instances",obj_Title_GabBird);
	instance_destroy();
}