with (o31_Mas)
    scrSfx(soundDestructibleBreak[scrIRandom(2)], 50, false, false);

var _fx = scrFX(sprite_index, 0.1, x, y);
_fx.flickerMode = true;
_fx.flickerOn = 2;
_fx.flickerOff = 2;
_fx.image_index = 1;
_fx.depth = depth;
instance_destroy();
