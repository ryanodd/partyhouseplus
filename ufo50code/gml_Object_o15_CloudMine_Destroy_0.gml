if (scrOnScreenEx(0))
    scrFX(s15_Boom, 0.5, x, y);

obj = instance_create(x - 16, y, o15_CloudMaker);
obj.direction = 180;
instance_create(x + 16, y, o15_CloudMaker);
var plat = instance_create(x, y, o15_PlatCloud);
plat.visible = true;
