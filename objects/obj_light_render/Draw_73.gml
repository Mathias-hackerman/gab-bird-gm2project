if (!surface_exists(surf_lights)) {
	var _wid = surface_get_width(application_surface)
	var _hei = surface_get_height(application_surface)
	surf_lights = surface_create(_wid, _hei, surface_rgba16float);
}

surface_set_target(surf_lights)

draw_clear(ambient_light)

camera_apply(view_camera[5])

gpu_set_blendmode(bm_add)

// Desenha as Luzes
	with (obj_locais_iluminados) {
		draw_self();
	}
	if instance_exists(obj_Lava) {
		with (obj_Lava) {
			draw_self();
		}
	}

//draw_sprite_ext(spr_Luz, 0, obj_locais_iluminados.x, obj_locais_iluminados.y, 1, 1, 0, c_yellow, 1);

gpu_set_blendmode(bm_normal);
surface_reset_target();