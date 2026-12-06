persistent = true;
state = 0;
t = 0;
pcol[0] = global.palette[3];
pcol[1] = global.palette[9];
cb = 0;
depth = -200;
scrInputClear();

for (var i = 0; i < 2; i++)
{
    sel[i] = 65;
    sel2[i] = 0;
    selBuffer[i] = 0;
    newPos[i] = 10;
    letter[i][0] = 32;
    letter[i][1] = 32;
    letter[i][2] = 32;
    tt[i] = 0;
    done[i] = 0;
}

currentSoundSet = 0;
soundNavi[0] = sfx_highscore00a;
soundSelect[0] = sfx_highscore00b;
soundUndo[0] = sfx_highscore00c;
soundFinish[0] = sfx_highscore00d;
