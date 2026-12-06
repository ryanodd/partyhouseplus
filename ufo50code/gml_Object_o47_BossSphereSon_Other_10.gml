with (o47_Control)
    scrSfx(soundBossSphereDetach, 55);

var _hardBall = instance_create(x, y, o47_BouncyBalls);
_hardBall.active = true;
_hardBall.invincible = true;
_hardBall.destroyOnScreenClear = false;
_hardBall.gravity = 0.03;
_hardBall.sprite_index = s47_BouncyBallMetal;
_hardBall.image_index = 1;
instance_destroy();
