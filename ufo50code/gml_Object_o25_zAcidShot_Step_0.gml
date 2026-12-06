var _destroy = false;
var _hit = instance_place(x, y, o25__RockBreak);

if (verify(_hit))
{
    if (scrOnScreenEx(0))
        scrSfx(soundCrack[scrIRandomRange(0, 4)], 35);
    
    with (_hit)
    {
        hp -= 1;
        instance_create(x + rand(0, 16), y + rand(0, 16), o25_RockChunk);
    }
    
    instance_create(x, y, o25_fxAcid);
    instance_destroy();
    exit;
}

_hit = instance_place(x, y, obj_floor);

if (verify(_hit))
{
    if (rectangle_in_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, _hit.bbox_left, _hit.bbox_top, _hit.bbox_right, _hit.bbox_bottom - 8) > 0)
        instance_destroy();
}
