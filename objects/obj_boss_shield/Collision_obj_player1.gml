if (visible) {
    // Damage if not invincible
    if (!other.invincible) {
        var heart_system = instance_find(obj_heart_system, 0);
        if (instance_exists(heart_system)) {
            scr_lose_heart(heart_system);
        }
        other.invincible = true;
        other.invincible_timer = 0;
    }

    // Push player outside the shield
    var dx = other.x - x;
    var dy = other.y - y;
    var dist = point_distance(other.x, other.y, x, y);
    
    if (dist < shield_radius) {
        var push_dir = point_direction(x, y, other.x, other.y);
        other.x = x + lengthdir_x(shield_radius, push_dir);
        other.y = y + lengthdir_y(shield_radius, push_dir);
    }
}
