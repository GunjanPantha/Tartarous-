/// scr_shield_push_player()
/// Prevent player from entering the shield

if (instance_exists(obj_boss_shield)) {
    var shield = instance_find(obj_boss_shield, 0);
    if (shield.visible) {
        var dx = x - shield.x;
        var dy = y - shield.y;
        var dist = point_distance(x, y, shield.x, shield.y);
        var shield_radius = shield.shield_radius;
        
        if (dist < shield_radius) {
            var push_dir = point_direction(shield.x, shield.y, x, y);
            var push_dist = shield_radius - dist;
            x += lengthdir_x(push_dist, push_dir);
            y += lengthdir_y(push_dist, push_dir);
        }
    }
}
