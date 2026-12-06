if (!o09__Game.survivalMode)
{
    var _xv = camera_get_view_x(view_get_camera(0));
    instance_create(_xv - 16, 1504, o09__npcDog);
    instance_create(_xv - 16 - 16, 1520, o09__npcDog);
    instance_create(_xv - 16 - 8, 1536, o09__npcDog);
    instance_create(_xv + 384 + 16, 1504, o09__npcDog);
    instance_create(_xv + 384 + 16 + 16, 1520, o09__npcDog);
    instance_create(_xv + 384 + 16 + 8, 1536, o09__npcDog);
}
