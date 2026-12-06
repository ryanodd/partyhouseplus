if (!reverse)
{
    time++;
    
    if (time == (length - 1))
        lastFrame = true;
    
    if (time == length)
        instance_destroy();
}
else
{
    time--;
    
    if (time == 1)
        lastFrame = true;
    
    if (time == 0)
        instance_destroy();
}

draw_set_color(color);
var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
var denom = length - 4;
var scale = time / denom;

if (type == -1)
    draw_rectangle(_xview, _yview, _xview + 384, _yview + 216, false);

if (type == 0)
{
    var blackTime = scale * 4;
    subtimer++;
    
    if (subtimer <= blackTime)
        draw_rectangle(_xview, _yview, _xview + 384, _yview + 216, false);
    
    if (subtimer >= 4)
        subtimer = 0;
}

if (type == 1)
{
    var grow = 12 * scale;
    
    for (var i = _xview; i < (_xview + 384); i += 24)
    {
        var centerX = i + 12;
        var leftX = ceil(centerX - grow);
        var rightX = ceil(centerX + grow);
        leftX = ceil(leftX / 4) * 4;
        rightX = ceil(rightX / 4) * 4;
        
        for (var j = _yview; j < (_yview + 216); j += 24)
        {
            var centerY = j + 12;
            var topY = ceil(centerY - grow);
            var bottomY = ceil(centerY + grow);
            topY = ceil(topY / 4) * 4;
            bottomY = ceil(bottomY / 4) * 4;
            draw_rectangle(leftX, topY, rightX, bottomY, false);
        }
    }
}

if (type == 2)
{
    var grow = 24 * scale;
    
    for (var i = _xview; i < (_xview + 384); i += 24)
    {
        var centerX = i + 12;
        var leftX = ceil(centerX - grow);
        leftX = ceil(leftX / 4) * 4;
        
        for (var j = _yview; j < (_yview + 216); j += 24)
        {
            var centerY = j + 12;
            draw_circle(centerX, centerY, centerX - leftX, false);
        }
    }
}

if (type == 3)
{
    var radius = ceil(24 * scale);
    radius = ceil(radius / 4) * 4;
    
    for (var i = _xview; i < (_xview + 384); i += 24)
    {
        var centerX = i + 12;
        
        for (var j = _yview; j < (_yview + 216); j += 24)
        {
            var centerY = j + 12;
            draw_triangle(centerX - radius, centerY, centerX, centerY - radius, centerX, centerY, false);
            draw_triangle(centerX - radius, centerY, centerX, centerY + radius, centerX, centerY, false);
            draw_triangle(centerX + radius, centerY, centerX, centerY - radius, centerX, centerY, false);
            draw_triangle(centerX + radius, centerY, centerX, centerY + radius, centerX, centerY, false);
        }
    }
}

if (type == 4)
{
    var grow = 48 * scale;
    
    for (var i = _xview; i < (_xview + 384); i += 24)
    {
        var centerX = i - 1;
        var rightX = ceil(centerX + grow);
        rightX = ceil(rightX / 8) * 8;
        
        for (var j = _yview; j < (_yview + 216); j += 24)
        {
            var centerY = j - 1;
            var bottomY = ceil(centerY + grow);
            bottomY = ceil(bottomY / 8) * 8;
            draw_triangle(centerX, centerY, rightX, centerY, centerX, bottomY, false);
        }
    }
}

if (type == 5)
{
    var grow = 12 * scale;
    
    for (var j = _yview; j < (_yview + 216); j += 24)
    {
        var centerY = j + 12;
        var topY = ceil(centerY - grow);
        var bottomY = ceil(centerY + grow);
        bottomY = ceil(bottomY / 2) * 2;
        topY = ceil(topY / 2) * 2;
        draw_rectangle(_xview, topY, _xview + 384, bottomY, false);
    }
}

if (type == 6)
{
    var grow = 12 * scale;
    
    for (var i = _xview; i < (_xview + 384); i += 24)
    {
        var centerX = i + 12;
        var leftX = ceil(centerX - grow);
        var rightX = ceil(centerX + grow);
        leftX = ceil(leftX / 2) * 2;
        rightX = ceil(rightX / 2) * 2;
        draw_rectangle(leftX, _yview, rightX, _yview + 216, false);
    }
}

if (type == 7)
{
    var grow = 108 * scale;
    var topY = ceil(_yview + grow);
    var bottomY = ceil((_yview + 216) - grow);
    topY = round(topY / 8) * 8;
    bottomY = round(bottomY / 8) * 8;
    draw_rectangle(_xview, _yview, _xview + 384, topY, false);
    draw_rectangle(_xview, bottomY, _xview + 384, _yview + 216, false);
}

if (type == 8)
{
    var grow = 192 * scale;
    var leftX = ceil(_xview + grow);
    var rightX = ceil((_xview + 384) - grow);
    leftX = round(leftX / 8) * 8;
    rightX = round(rightX / 8) * 8;
    draw_rectangle(_xview, _yview, leftX, _yview + 216, false);
    draw_rectangle(rightX, _yview, _xview + 384, _yview + 216, false);
}

if (type == 9)
{
    var topY = ceil(_yview + (216 * scale));
    topY = round(topY / 8) * 8;
    draw_rectangle(_xview, _yview, _xview + 384, topY, false);
}

if (type == 10)
{
    var bottomY = ceil((_yview + 216) - (216 * scale));
    bottomY = round(bottomY / 8) * 8;
    draw_rectangle(_xview, bottomY, _xview + 384, _yview + 216, false);
}

if (type == 11)
{
    var leftX = ceil(_xview + (384 * scale));
    leftX = round(leftX / 8) * 8;
    draw_rectangle(_xview, _yview, leftX, _yview + 216, false);
}

if (type == 12)
{
    var rightX = ceil((_xview + 384) - (384 * scale));
    rightX = round(rightX / 8) * 8;
    draw_rectangle(rightX, _yview, _xview + 384, _yview + 216, false);
}

if (type == 13)
{
    var numBoxes = ceil(9 * scale);
    
    for (var i = _xview; i < (_xview + 384); i += 24)
    {
        for (var j = _yview; j < (_yview + 216); j += 24)
        {
            var leftX = i;
            var topY = j;
            var xPos = leftX;
            var yPos = topY;
            
            for (var k = 0; k < numBoxes; k++)
            {
                draw_rectangle(xPos, yPos, xPos + 7, yPos + 7, false);
                xPos += 16;
                
                if (xPos >= (leftX + 24))
                {
                    xPos -= 24;
                    yPos += 8;
                    
                    if (yPos >= (topY + 24))
                        yPos -= 24;
                }
            }
        }
    }
}

if (type == 14)
{
    var numBoxes = ceil(16 * scale);
    
    for (var i = _xview; i < (_xview + 384); i += 96)
    {
        for (var j = _yview; j < (_yview + 216); j += 96)
        {
            var leftX = i;
            var topY = j;
            var xPos = leftX;
            var yPos = topY;
            
            for (var k = 0; k < numBoxes; k++)
            {
                draw_rectangle(xPos, yPos, xPos + 23, yPos + 23, false);
                xPos += 72;
                
                if (xPos >= (leftX + 96))
                {
                    xPos -= 96;
                    yPos += 24;
                    
                    if (yPos >= (topY + 96))
                        yPos -= 96;
                }
            }
        }
    }
}

if (type == 15)
{
    var numBoxes = ceil(144 * scale);
    var moveDir = 0;
    var xPos = _xview;
    var yPos = _yview;
    
    for (var k = 0; k < numBoxes; k++)
    {
        draw_rectangle(xPos, yPos, xPos + 23, yPos + 23, 0);
        xPos += (dcos(moveDir) * 24);
        yPos -= (dsin(moveDir) * 24);
        
        if (k == 14 || k == 22 || k == 37 || k == 44 || k == 58 || k == 64 || k == 77 || k == 82 || k == 94 || k == 98 || k == 109 || k == 112 || k == 122 || k == 124 || k == 133 || k == 134)
            moveDir -= 90;
    }
}

if (type == 16)
{
    var _power = time / length;
    
    with (oScreenHandler)
        pal_bright = lerp(1, 0, _power);
}

if (type == 17)
{
    var _power = time / length;
    
    with (oScreenHandler)
        pal_bright = lerp(1, 2, _power);
}
