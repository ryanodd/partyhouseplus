aliveTime = 0;
ballDir = ((y div 16) % 4) * 90;
aimDir = ballDir;
turnDir = 1 - (((y div 16) % 2) * 2);

with (myBody)
{
    if (sprite_index == s06_LadyBugBall)
        sprite_index = s06_LadyBugWalk;
}
