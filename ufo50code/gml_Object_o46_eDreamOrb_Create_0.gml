event_inherited();
autoControl = false;
lifeMax = 240;

if (global.numPlayers == 2)
    lifeMax = floor(lifeMax * 1.25);

life = lifeMax;
worth = 0;
bonusTimer = 3600;
photoType = 9;
state = 0;
yy = y;
sine = 90;
ysin = 0;
rot = choose(0, 90, 180, 270);
snake[0] = instance_create(x, y - 32, o46_eDreamHead);
snake[0].dad = id;
xPrev[0] = x;
yPrev[0] = y;

for (var i = 1; i < 8; i++)
{
    snake[i] = instance_create(x, y, o46_eDreamBody);
    snake[i].image_index = (i + 1) % 2;
    snake[i].depth = i + 1;
    xPrev[i] = x;
    yPrev[i] = y;
    snake[0].body[i - 1] = snake[i];
}

stateShot = 0;
stepShot = 0;
tShot = 0;
tToast = 0;
popin = true;
tDraw = 0;
depth = 10;
