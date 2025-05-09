//show_debug_message("Collided with player"); // for testing

var heart_system = instance_find(obj_heart_system, 0);
if (instance_exists(heart_system)) {
    if (heart_system.hearts < 6) {
        heart_system.hearts += 1;
    }
}

instance_destroy();
