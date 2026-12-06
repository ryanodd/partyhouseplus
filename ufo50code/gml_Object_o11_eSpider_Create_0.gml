event_inherited();
yt = y;
yl = y + 64;
image_speed = 0.25;
depth = 10;
ttime = 0;
ysp = 1;
buffer = 160;
webCut = y;

while (!place_meeting(x, webCut - 16, oBlockPar))
{
    webCut -= 16;
    
    if (webCut <= 0)
    {
        webCut = 0;
        break;
    }
}

tRevive = -1;
invincible = 2;
