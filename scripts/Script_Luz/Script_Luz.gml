// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function criar_luz(_x, _y, _color, _intensity, _xscale, _yscale, _alvo = -10){
	var _luz  = instance_create_depth(_x, _y, 0, obj_locais_iluminados)
	_luz.image_blend = _color
	_luz.image_xscale = _xscale
	_luz.image_xscale = _xscale
	_luz.image_alpha = _intensity
	_luz.alvo = _alvo
}