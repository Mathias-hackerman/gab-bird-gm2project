if room = WB1 {
	draw_sprite(spr_BossaBeach, 0, 52, 1791);
}
draw_set_font(Font1);
draw_set_color(c_white);
if obj_GabBird.em_contato_com_arma {
	draw_sprite(spr_E, 0, obj_item_arminha.x, obj_item_arminha.y - 100);
}
if room = WB_Boss and instance_exists(obj_WB_Boss) {
	draw_text(417, 62, obj_WB_Boss.hp_WB);
}
