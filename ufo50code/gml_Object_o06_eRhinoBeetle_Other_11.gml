ballDir = round(point_direction(x, y, o06_zPlayer.x, o06_zPlayer.y) / 90) * 90;

if (scrOnScreenEx(32))
{
    if (place_meeting(x + 16, y, o06__Wall) || place_meeting(x + 16, y, o06__Slope) || place_meeting(x + 16, y, o06_WallShort))
        ballDir = clamp(ballDir, 90, 270);
    
    if (place_meeting(x, y + 16, o06__Wall) || place_meeting(x, y + 16, o06__Slope) || place_meeting(x, y + 16, o06_WallShort))
        ballDir = clamp(ballDir, 0, 180);
    
    if ((place_meeting(x, y - 16, o06__Wall) || place_meeting(x, y - 16, o06__Slope) || place_meeting(x, y - 16, o06_WallShort)) && ballDir > 0)
        ballDir = clamp(ballDir, 180, 360);
    
    if ((place_meeting(x - 16, y, o06__Wall) || place_meeting(x - 16, y, o06__Slope) || place_meeting(x - 16, y, o06_WallShort)) && ballDir < 270)
        ballDir = clamp(ballDir, 0, 90);
}

atX = x;
atY = y;
aimDir = ballDir;
returnLerp = 1;
