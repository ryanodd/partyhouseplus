scrSfx(sfx_damage00, 70);
doubleJump = 1 + o15_Game.iJump;
doubleShot = false;
stunned = true;
stunCount = stunCountMax - (10 * o15_Game.iRecov);
alarm[11] = 1;

if (other.x > x)
    hspd = -3;
else
    hspd = 3;

vspd = -2;
