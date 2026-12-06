depth = -300;

repeat (8)
    scr47Fx(x + scrRandomRange(-32, 32), y + scrRandomRange(-8, 8), s47_Smoke, scrRandomRange(0.1, 0.2), 1, 1, 0, scrRandom(360), scrRandomRange(1, 2), 0.025, -10);

image_speed = 0;
ballsize = sprite_get_height(sprite_index);
ballspeed = 1.25;
xsp = 0;
ysp = 0;
coinspeed = 0.1;
time = 0;
breaktimer = 0;
hitstun = 0;
coinindex = 0;
starting = true;
alarm[0] = 240;
x = room_width / 2;
xx = x;
yy = y;

if (verify(o47_Control))
{
    if (o47_Control.level == 0)
    {
        blockrows = 1;
        row = 0;
        blockspawned[row] = 0;
        blocknum[row] = 6;
        
        for (var i = 0; i <= blocknum[row]; i += 1)
        {
            blockx[row][i] = 96 + (32 * i);
            blocky[row][i] = 48;
        }
        
        row = 1;
        blockspawned[row] = 0;
        blocknum[row] = 5;
        
        for (var i = 0; i <= blocknum[row]; i += 1)
        {
            blockx[row][i] = 112 + (32 * i);
            blocky[row][i] = 64;
        }
        
        row = 0;
    }
    else if (o47_Control.level == 1)
    {
        blockrows = 1;
        row = 0;
        blockspawned[row] = 0;
        blocknum[row] = 5;
        blockx[0][0] = 64;
        blocky[0][0] = 48;
        blockx[0][1] = 96;
        blocky[0][1] = 48;
        blockx[0][2] = 160;
        blocky[0][2] = 48;
        blockx[0][3] = 224;
        blocky[0][3] = 48;
        blockx[0][4] = 288;
        blocky[0][4] = 48;
        blockx[0][5] = 320;
        blocky[0][5] = 48;
        row = 1;
        blockspawned[row] = 0;
        blocknum[row] = 5;
        blockx[1][0] = 48;
        blocky[1][0] = 64;
        blockx[1][1] = 112;
        blocky[1][1] = 64;
        blockx[1][2] = 176;
        blocky[1][2] = 64;
        blockx[1][3] = 208;
        blocky[1][3] = 64;
        blockx[1][4] = 272;
        blocky[1][4] = 64;
        blockx[1][5] = 336;
        blocky[1][5] = 64;
        row = 0;
    }
    else if (o47_Control.level == 2)
    {
        blockrows = 0;
        row = 0;
        blockspawned[row] = 0;
        blocknum[row] = 17;
        v = 0;
        blockx[0][v] = 112;
        blocky[0][v] = 32;
        v += 1;
        blockx[0][v] = 176;
        blocky[0][v] = 32;
        v += 1;
        blockx[0][v] = 208;
        blocky[0][v] = 32;
        v += 1;
        blockx[0][v] = 272;
        blocky[0][v] = 32;
        v += 1;
        blockx[0][v] = 48;
        blocky[0][v] = 48;
        v += 1;
        blockx[0][v] = 112;
        blocky[0][v] = 48;
        v += 1;
        blockx[0][v] = 272;
        blocky[0][v] = 48;
        v += 1;
        blockx[0][v] = 336;
        blocky[0][v] = 48;
        v += 1;
        blockx[0][v] = 48;
        blocky[0][v] = 64;
        v += 1;
        blockx[0][v] = 112;
        blocky[0][v] = 64;
        v += 1;
        blockx[0][v] = 272;
        blocky[0][v] = 64;
        v += 1;
        blockx[0][v] = 336;
        blocky[0][v] = 64;
        v += 1;
        blockx[0][v] = 48;
        blocky[0][v] = 80;
        v += 1;
        blockx[0][v] = 112;
        blocky[0][v] = 80;
        v += 1;
        blockx[0][v] = 272;
        blocky[0][v] = 80;
        v += 1;
        blockx[0][v] = 336;
        blocky[0][v] = 80;
        v += 1;
        blockx[0][v] = 48;
        blocky[0][v] = 96;
        v += 1;
        blockx[0][v] = 336;
        blocky[0][v] = 96;
        v += 1;
        row = 0;
    }
}

alarm[1] = 120;
