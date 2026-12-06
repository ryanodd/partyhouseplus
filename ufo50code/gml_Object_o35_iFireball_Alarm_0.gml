alarm[0] = 10;

if (instance_exists(oTextBox))
{
    alarm[0] = 1;
    exit;
}

if (moveDir != -1)
{
    ox += lengthdir_x(1, moveDir);
    oy += lengthdir_y(1, moveDir);
    var _opx = ox;
    var _opy = oy;
    
    with (o35__EnemyMap)
    {
        if (mx == _opx && my == _opy)
        {
            damageTaken += other.damageDeal;
            isBurning = other.burnAmount;
            
            if (mobMove == 4)
                moveDir = ((o35_Game.pDir + 180) % 360) / 90;
            
            with (other)
                instance_destroy();
        }
    }
    
    with (o35_iIceBlock)
    {
        if (ox == _opx && oy == _opy)
            instance_destroy();
    }
    
    if (ox == o35_Game.pX && oy == o35_Game.pY)
    {
        instance_destroy();
        scrDrawTextBoxEx(global.g35_tx, global.g35_ty, 240, 48, -10, "A FIREBALL EXPLODES", "AROUND YOU!", "");
        o35_Game.pX = ox;
        o35_Game.pY = oy;
        o35_Game.isBurning = burnAmount;
    }
    
    if (o35_Game.map[ox][oy] == "1" || o35_Game.map[ox][oy] == "4" || o35_Game.map[ox][oy] == "%" || o35_Game.map[ox][oy] == "5")
    {
        ox = _opx;
        oy = _opy;
        instance_destroy();
        exit;
    }
}
