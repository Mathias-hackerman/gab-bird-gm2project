if room = WA1p1 and obj_GabBird.entrar_na_porta {
	room_goto(WA1);
}
if room = WA1 and obj_GabBird.entrar_na_porta {
	room_goto(WA2);
}
if room = WA2 and obj_GabBird.entrar_na_porta {
	room_goto(WAbossp1);
}
if room = WAbossp1 and obj_GabBird.entrar_na_porta {
	room_goto(WAboss);
}
if room = WAboss and obj_GabBird.entrar_na_porta {
	room_goto(WB1);
}
if room = WB1 and obj_GabBird.entrar_na_porta {
	room_goto(WB2);
}
if room = WB2 and obj_GabBird.entrar_na_porta {
	room_goto(WB_Boss);
}
if room = WB_Boss and obj_GabBird.entrar_na_porta {
	room_goto(WC_1);
}
if room = WC_1 and obj_GabBird.entrar_na_porta {
	room_goto(WC_2);
}
if room = WC_2 and obj_GabBird.entrar_na_porta {
	room_goto(WC_Boss_P1);
}
if room = WC_Boss_P1 and obj_GabBird.entrar_na_porta {
	room_goto(Transicao);
}
if room = Transicao and obj_GabBird.entrar_na_porta {
	instance_destroy(obj_GabBird);
}