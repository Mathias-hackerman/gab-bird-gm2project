/// @description Inserir descrição aqui
// Você pode escrever seu código neste eds
draw_set_color(c_white);
draw_text(60,60,global.stamina)
if obj_GabBird.em_contato_com_arma {
	draw_sprite(spr_E, 0, obj_item_arminha.x, obj_item_arminha.y - 100);
}

if room = WAboss and instance_exists(obj_BossWA) {
	draw_text(285, 31, obj_BossWA.hp);
}