script_execute(estado);

if hp <= 0{
		_countMorte++;
		vspeed = 3;
		sprite_index = spr_BossWA_Morte;
		
}
if _countMorte > 120 {
		instance_destroy();
}