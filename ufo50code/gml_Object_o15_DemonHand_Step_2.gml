if (faceLeft)
    x = o15_DemonBody.x - 64;
else
    x = o15_DemonBody.x + 64;

y = o15_DemonBody.y + 16 + offY;

if (hp < 1)
    instance_destroy();
