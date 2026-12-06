if (!noTrails)
{
    if (critical == 1)
    {
        scrSpriteColored(sprite_index, trailImage[1], trailX[1], trailY[1], faceDirection, 1, global.palette[16]);
        scrSpriteColored(sprite_index, trailImage[0], trailX[0], trailY[0], faceDirection, 1, 16777215);
    }
    
    if (critical == 2)
    {
        scrSpriteColored(sprite_index, trailImage[1], trailX[1], trailY[1], faceDirection, 1, global.palette[21]);
        scrSpriteColored(sprite_index, trailImage[0], trailX[0], trailY[0], faceDirection, 1, global.palette[13]);
    }
    
    if (critical == 3)
    {
        scrSpriteColored(sprite_index, trailImage[1], trailX[1], trailY[1], faceDirection, 1, global.palette[22]);
        scrSpriteColored(sprite_index, trailImage[0], trailX[0], trailY[0], faceDirection, 1, global.palette[14]);
    }
    
    if (critical == 4)
    {
        scrSpriteColored(sprite_index, trailImage[1], trailX[1], trailY[1], faceDirection, 1, global.palette[17]);
        scrSpriteColored(sprite_index, trailImage[0], trailX[0], trailY[0], faceDirection, 1, global.palette[9]);
    }
    
    if ((trailTimer % 4) == 0)
    {
        trailX[1] = trailX[0];
        trailY[1] = trailY[0];
        trailImage[1] = trailImage[0];
        trailX[0] = x;
        trailY[0] = y;
        trailImage[0] = image_index;
    }
}

var xShift = 0;
var yShift = 0;

if (rollAngle == 90)
    yShift = 16;

if (rollAngle == 180)
{
    xShift = 16;
    yShift = 16;
}

if (rollAngle == 270)
    xShift = 16;

scrFlicker(id, 16777215, 6, 7, x + xShift, y + yShift, faceDirection, 1, rollAngle);

if (type == o41_Max)
    scr41_DrawMaxWings(x, y);
