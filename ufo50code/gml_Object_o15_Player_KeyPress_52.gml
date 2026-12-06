exit;
instance_create(x, y - 12, o15_HighJumpBlast);
highJumpCount = highJumpCountMax;
highJumpMult = 4;
vspd = S_JUMP_SPEED * highJumpMult;
state = STATE_JUMP;
