ymove2 = rise2*(floatspeed2 - drag2*floatspeed2*(abs(y-ystart)/height2));
if (y > ybottom2) rise2 = -1;
if (y < ytop2) rise2 = 1;
y += ymove2;

if obj_GabBird.arma {
	instance_create_layer(x,y,"Instances_1", obj_Arminha);
	instance_destroy();
}