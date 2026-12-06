instance_create(x, y, o15_DemonHead);
obj = instance_create(x - 48, y, o15_DemonHand);
obj.faceLeft = true;
instance_create(x + 48, y, o15_DemonHand);
offY = -16;
state = -1;
moveCount = 120;
explodeTime = 2;
depth = 2;
