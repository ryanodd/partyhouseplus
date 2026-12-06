if (!stunned && y < (other.y - 10))
{
    scrSfx(sfx_jump01, 55, false, false);
    
    if (fire2)
    {
        if (holdLeft || holdRight)
        {
            vspd = S_JUMPF_SPEED;
            hspd *= JUMPF_HBOOST;
            state = STATE_JUMPF;
            
            if (holdLeft)
                jumpLeft = true;
            else
                jumpLeft = false;
        }
        else
        {
            vspd = S_JUMP_SPEED;
            state = STATE_JUMP;
        }
    }
    else
    {
        vspd = S_JUMP_SPEED;
        state = STATE_JUMP;
    }
    
    doubleJump = 1 + o15_Game.iJump;
    doubleShot = false;
    airStop = false;
    varJumpCount = 0;
}
else if (!stunned)
{
    event_user(3);
}

with (other)
    hp -= 1;
