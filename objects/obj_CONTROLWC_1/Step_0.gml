IntervalWC++;


if IntervalWC > TimeCountWC {
	instance_create_layer(irandom_range(obj_GabBird.x + 300, obj_GabBird.x - 300), -200, "Instances", obj_Meteor);
	TimeCountWC = room_speed * 3;
	IntervalWC = 0;
}