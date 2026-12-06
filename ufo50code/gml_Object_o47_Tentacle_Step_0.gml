event_inherited();

if (state == 3 && party[1] > 150)
    depth = 100;
else
    depth = 1100;

if (state == 0)
{
    time++;
    xx += (((xgoal + (sin(time / timediv) * 16)) - xx) / 10);
    yy += (((ystart + (sin((time / timediv) * 2) * 8)) - yy) / 10);
    partx[0] += (xx - partx[0]) / 10;
    partx[1] += (partx[0] - partx[1]) / 10;
    partx[2] += (partx[1] - partx[2]) / 10;
    party[0] += ((partystart[0] + (sin((time / timediv) * 2) * 8)) - party[0]) / 9;
    party[1] += ((partystart[1] + (sin((time / timediv) * 2) * 8)) - party[1]) / 8;
    party[2] += ((partystart[2] + (sin((time / timediv) * 2) * 8)) - party[2]) / 7;
}

if (state >= 1)
{
    sprite_index = s47_TentaclePart;
    
    if (state < 3)
    {
        time += 0.5;
        xx += ((xgoal - xx) / 7);
        partx[0] += (xx - partx[0]) / 10;
        partx[1] += (partx[0] - partx[1]) / 10;
        partx[2] += (partx[1] - partx[2]) / 10;
    }
    
    if (state <= 2)
    {
        state += (1/15);
        
        if (state >= 2)
            state = 2;
    }
}

if (state == 2)
{
    sprite_index = s47_TentaclePart;
    xx += ((xgoal - xx) / 3);
    tentastretch *= 0.92;
    yy -= tentastretch;
    party[0] -= tentastretch / 1.2;
    party[1] -= tentastretch / 1.5;
    party[2] -= tentastretch / 1.7;
    state2timer -= 1;
    partx[0] += (xx - partx[0]) / 10;
    partx[1] += (xx - partx[1]) / 13;
    partx[2] += (xx - partx[2]) / 15;
    
    if (state2timer <= 0.5)
    {
        with (o47_Control)
            scrSfx(soundKingSquidSlap, 60);
        
        state2timer = state2timerdefault;
        tentastretch = tentastretchdefault;
        state = 3;
    }
}

if (state == 3)
{
    party[2] += (140 - party[2]) / 2;
    party[1] += (161 - party[1]) / 4;
    party[0] += (182 - party[0]) / 7;
    yy += ((208 - yy) / 12);
    mask_index = s47_TentacleMask;
    
    if (yy >= 148)
    {
        if (verify(oPlayer))
        {
            if (abs(x - oPlayer.x) > 2)
            {
                tentacleSlowApproachSpeed = 0;
                partx[0] += tentacleSlowApproachSpeed * -spawnSide;
                partx[1] += tentacleSlowApproachSpeed * -spawnSide;
                partx[2] += tentacleSlowApproachSpeed * -spawnSide;
                xx += (tentacleSlowApproachSpeed * -spawnSide);
            }
        }
    }
}

x = round(xx);
y = round(yy);
