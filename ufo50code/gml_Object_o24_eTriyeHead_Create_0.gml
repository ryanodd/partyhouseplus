event_inherited();
dangerous = false;
deathType = 2;
t = scrIRandomRange(3, 6) * 30;
num = 0;
xBase = x;
yBase = y;
ysin = 0;
ys = 0;
stretch = 0;

for (var i = 0; i < 4; i++)
{
    xNode[i] = x;
    yNode[i] = y;
}

acc = 0.015;
init = false;
inactiveDepth--;
soulDestroy = false;
depth = 10;
