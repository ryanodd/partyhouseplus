if (!shotKilled)
    exit;

muteBGM();

with (o24_eCloud)
{
    var fx = scrFX(s24_FxSmoke, 1/3, x, y);
    instance_destroy();
}

with (o24_BigBomb)
{
    var fx = scrFX(s24_FxSmoke, 1/3, x, y);
    instance_destroy();
}

with (o24_eBullet2)
{
    var fx = scrFX(s24_FxSmoke, 1/3, x, y);
    instance_destroy();
}

var camset = collision_rectangle(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)) + 216, o24_CamSet, 0, 0);

if (verify(camset))
{
    with (camset)
        instance_destroy();
}

var trans = instance_create(x, y, o24_StageEnd);
trans.num = 0;
