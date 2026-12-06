if (!instance_exists(o06_zPlayer))
    exit;

if (instance_exists(o06__Game) && o06__Game.golfStrokes == 0)
    exit;

with (o06_zPlayer)
{
    if (false && freeMove)
        exit;
    
    if (state == UnknownEnum.Value_6)
        exit;
    
    if (state == UnknownEnum.Value_5)
        exit;
    
    if (state == UnknownEnum.Value_7)
        exit;
}

if (isFlying)
{
    if (z == 0 && point_distance(oCamera.x, oCamera.y, xstart, ystart) <= 8)
    {
        sprite_index = s06_ParBotFly;
        z = 8;
        var assessment = scrString("parbot_assess_none");
        
        if (o06__Game.golfSandRoll)
            assessment = scrString("parbot_assess_sand");
        
        if (o06__Game.golfWaterRoll)
            assessment = scrString("parbot_assess_water");
        
        if (o06__Game.golfBuster)
            assessment = scrString("parbot_assess_buster");
        
        if (o06__Game.golfBrake)
            assessment = scrString("parbot_assess_brake");
        
        if (o06__Game.golfSandRoll && o06__Game.golfWaterRoll && o06__Game.golfBuster && o06__Game.golfBrake)
            assessment = scrString("parbot_assess_all");
        
        scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, scrString("parbot_escape1"), assessment, scrString("parbot_escape2"), "", scrString("parbot_escape3"), "");
        
        if (instance_exists(o06__Game))
            o06__Game.portraitFrame = 3;
        
        done = true;
    }
    
    if (z < 160 && !global.textboxExists && done)
    {
        sprite_index = s06_ParBotFly;
        z += 2;
        x -= (image_xscale * 2);
    }
    else if (z >= 160)
    {
        instance_destroy();
    }
}
else if (destroyed > 0)
{
    if (!global.textboxExists || destroyed > 200)
    {
        instance_create(x, y, oFX_ExplosionBig);
        
        if (!(room == rm06_Golfania3 && !scrOnScreenEx(16)))
            scr06_GainStrokes(3 + parCount, true);
        
        instance_destroy();
        exit;
    }
    else
    {
        destroyed++;
        
        if ((destroyed % 10) == 0)
            instance_create(x + scrIRandomRange(-8, 8), y + scrIRandomRange(-8, 8), oFX_ExplosionSmall);
    }
}
else
{
    var _activation = false;
    
    if (myActivator == -4)
    {
        _activation = abs(o06_zPlayer.x - x) < 192 && abs(o06_zPlayer.y - y) < 108;
    }
    else
    {
        with (myActivator)
        {
            if (place_meeting(x, y, o06_zPlayer))
                _activation = true;
        }
    }
    
    if ((_activation && !(abs(o06_zPlayer.x - x) > 384 || abs(o06_zPlayer.y - y) > 384)) || alarm[2] > 0)
    {
        if (active == false && point_distance(oCamera.x, oCamera.y, xstart, ystart) > 8)
        {
            alarm[2] = 50;
        }
        else if (alarm[2] == 49)
        {
            scrDrawTextBoxExSplit(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, scrString("parbot_sighted"), (global.g06_tw / 8) - 3, 3);
            
            if (instance_exists(o06__Game))
                o06__Game.portraitFrame = 3;
        }
        else if (global.textboxExists && !active)
        {
            alarm[2] = 45;
        }
    }
    
    if (!o06_zPlayer.isMoving)
    {
        if (alarm[2] == 1 && !global.textboxExists)
            global.g06_inactive_time = 50;
        
        if (active && !_activation && (abs(o06_zPlayer.x - x) > 384 || abs(o06_zPlayer.y - y) > 384))
        {
            active = false;
            parCount += parSub;
            parSub = 0;
            alarm[2] = -1;
        }
        
        if (parCount <= 0)
            isFlying = true;
    }
}

enum UnknownEnum
{
    Value_5 = 5,
    Value_6,
    Value_7
}
