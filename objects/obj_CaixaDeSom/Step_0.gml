#region //SoundEffects
	if instance_exists(obj_GabBird){
		if obj_GabBird.cima and obj_GabBird.ground {
			audio_play_sound(sn_GabBirdJUMP, 1, false);
		}
	}

#endregion


if room != WA1 {
	audio_stop_sound(sn_WA1);
}
if room != WA2{
	audio_stop_sound(sn_WA2);
}
if room != WAboss {
	audio_stop_sound(sn_BossWA);
}
if room != WB1 {
	audio_stop_sound(sn_WB1)
}
if room != WB2 {
	audio_stop_sound(sn_WB2);
}
if room != WB_Boss {
	audio_stop_sound(sn_WBboss);
}
if room != WC_1 {
	audio_stop_sound(sn_WC1);
}
if room != WC_2{
	audio_stop_sound(sn_WC2)
}
if room != WC_Boss_P1 {
	audio_stop_sound(sn_WC_Boss_p1);
}