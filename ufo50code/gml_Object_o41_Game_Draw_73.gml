if (!verify(o41_Mini))
    exit;

if (state == STATE_SHRINK && subState == 2)
{
    if (!surface_exists(snapshot))
        snapshot = surface_create(512, 512);
    
    if (surface_exists(snapshot))
        surface_copy(snapshot, 0, 0, application_surface);
    else
        exit;
    
    xQuant = (floor(o41_Mini.x / 16) * 16) + 8;
    var bgColorCount = false;
    
    for (var h = 0; h < 32; h++)
        bgColorCount[h] = 0;
    
    for (var j = 0; j < 8; j++)
    {
        var getPixel = surface_getpixel(snapshot, xQuant - 1 - camera_get_view_x(view_get_camera(0)), bboxBottom(o41_Mini) - j - camera_get_view_y(view_get_camera(0)));
        
        for (var p = 0; p < 32; p++)
        {
            if (getPixel == global.palette[p])
                bgColorCount[p]++;
        }
        
        getPixel = surface_getpixel(snapshot, (xQuant + 1) - camera_get_view_x(view_get_camera(0)), bboxBottom(o41_Mini) - j - camera_get_view_y(view_get_camera(0)));
        
        for (var p = 0; p < 32; p++)
        {
            if (getPixel == global.palette[p])
                bgColorCount[p]++;
        }
    }
    
    var highestCount = 0;
    microBGColor = 0;
    
    for (i = 0; i < 32; i++)
    {
        if (bgColorCount[i] > highestCount)
        {
            highestCount = bgColorCount[i];
            microBGColor = i;
        }
    }
    
    if (microBGColor == 8 || microBGColor == 0)
        microBGColor = 16;
    
    var i = 0;
    
    do
    {
        var getPixel = surface_getpixel(snapshot, xQuant - 16 - camera_get_view_x(view_get_camera(0)) - i, bboxBottom(o41_Mini) - 4 - camera_get_view_y(view_get_camera(0)));
        
        for (var p = 0; p < 32; p++)
        {
            if (getPixel == global.palette[p])
                microMapLeftColor = p;
        }
        
        i++;
    }
    until (microMapLeftColor != 24 || i > 4);
    
    i = 0;
    
    do
    {
        var getPixel = surface_getpixel(snapshot, ((xQuant + 16) - camera_get_view_x(view_get_camera(0))) + i, bboxBottom(o41_Mini) - 4 - camera_get_view_y(view_get_camera(0)));
        
        for (var p = 0; p < 32; p++)
        {
            if (getPixel == global.palette[p])
                microMapRightColor = p;
        }
        
        i++;
    }
    until (microMapRightColor != 24 || i > 4);
    
    microColorTotal = 0;
    
    for (var h = 0; h < 32; h++)
        microColors[h] = 0;
    
    if (!verify(microObjUnderID))
    {
        for (i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
            {
                var getPixel = surface_getpixel(snapshot, ((xQuant - 4) + i) - camera_get_view_x(view_get_camera(0)), (bboxBottom(o41_Mini) + 1 + j) - camera_get_view_y(view_get_camera(0)));
                var colorID;
                
                for (var p = 0; p < 32; p++)
                {
                    if (getPixel == global.palette[p])
                        colorID = p;
                }
                
                var newColor = true;
                
                for (var h = 0; h < 3; h++)
                {
                    if (colorID == microColors[h])
                        newColor = false;
                }
                
                if (newColor)
                {
                    microColors[microColorTotal] = colorID;
                    microColorTotal++;
                }
                
                microPattern[i][j] = colorID;
            }
        }
        
        if (collision_point(o41_Mini.x, o41_Mini.bbox_top - 1, oJPlat___Wall, 0, 1))
        {
            for (i = 0; i < 8; i++)
            {
                for (var j = 0; j < 3; j++)
                {
                    var getPixel = surface_getpixel(snapshot, ((xQuant - 4) + i) - camera_get_view_x(view_get_camera(0)), o41_Mini.y - 4 - j - camera_get_view_y(view_get_camera(0)));
                    var colorID;
                    
                    for (var p = 0; p < 32; p++)
                    {
                        if (getPixel == global.palette[p])
                            colorID = p;
                    }
                    
                    var newColor = true;
                    
                    for (var h = 0; h < 3; h++)
                    {
                        if (colorID == microColors[h])
                            newColor = false;
                    }
                    
                    if (newColor)
                    {
                        microColors[microColorTotal] = colorID;
                        microColorTotal++;
                    }
                    
                    microPatternCeil[i][j] = colorID;
                }
            }
        }
    }
    else
    {
        var width = bboxRight(microObjUnderID) - microObjUnderID.bbox_left;
        var halfWidth = round(width / 2);
        var centerX = microObjUnderID.bbox_left + halfWidth;
        var topY = microObjUnderID.bbox_top;
        
        for (i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
            {
                var getPixel = surface_getpixel(snapshot, ((centerX - 4) + i) - camera_get_view_x(view_get_camera(0)), (topY + j) - camera_get_view_y(view_get_camera(0)));
                var colorID;
                
                for (var p = 0; p < 32; p++)
                {
                    if (getPixel == global.palette[p])
                        colorID = p;
                }
                
                var newColor = true;
                
                for (var h = 0; h < 3; h++)
                {
                    if (colorID == microColors[h])
                        newColor = false;
                }
                
                if (colorID == microBGColor)
                    newColor = false;
                
                if (newColor)
                {
                    microColors[microColorTotal] = colorID;
                    microColorTotal++;
                }
                
                microPattern[i][j] = colorID;
            }
        }
    }
    
    if (microColorTotal == 0)
    {
        microColors[microColorTotal] = 24;
        microColorTotal++;
    }
    
    draw_set_color(c_black);
    draw_rectangle(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)) + 216, false);
}
