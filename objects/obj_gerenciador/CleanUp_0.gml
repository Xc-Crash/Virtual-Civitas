if (part_system_exists(global.part_system)) {
    part_type_destroy(global.part_smoke);
    part_system_destroy(global.part_system);
}
