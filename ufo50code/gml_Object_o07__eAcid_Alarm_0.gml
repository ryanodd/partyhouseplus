var xx = x / 16;

while (xx < ((x / 16) + image_xscale))
{
    var yy = y / 16;
    
    while (yy < ((y / 16) + image_yscale))
    {
        var _tilex = 3;
        var _tiley = 2;
        
        if (!position_meeting((xx * 16) + 8, (yy * 16) - 8, o07__eAcid) && !position_meeting((xx * 16) + 8, (yy * 16) - 8, obj_floor))
        {
            _tiley = 1;
            instance_create(xx * 16, yy * 16, o07_AcidSurfUp);
        }
        
        if (!position_meeting((xx * 16) + 8, (yy * 16) + 24, o07__eAcid) && !position_meeting((xx * 16) + 8, (yy * 16) + 24, obj_floor))
        {
            _tilex = 8;
            _tiley = 1;
            instance_create(xx * 16, yy * 16, o07_AcidSurfDown);
        }
        
        if (position_meeting((xx * 16) + 8, (yy * 16) + 24, o07__eAcid) && !position_meeting((xx * 16) + 8, (yy * 16) + 48, obj_floor) && !position_meeting((xx * 16) + 8, (yy * 16) + 48, o07__eAcid))
        {
            _tilex = 8;
            _tiley = 0;
        }
        
        tile_add(bg07_GravGuns, _tilex * 16, _tiley * 16, 16, 16, xx * 16, yy * 16, 200000);
        yy++;
    }
    
    xx++;
}
