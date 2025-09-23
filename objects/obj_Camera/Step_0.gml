if not instance_exists(target_) exit;

x = lerp(x, target_.x, 0)
y = lerp(y, target_.y - height_/4, 0)

camera_set_view_pos(view_camera[4], x - width_/2, y - height_/2);