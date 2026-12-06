var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (state == 0)
{
    var _start = false;
    
    with (o31_Mas)
    {
        if (state == STATE_GAMEPLAY)
            _start = true;
    }
    
    if (_start)
        state = 1;
}
else if (state == 1)
{
    t = ++t % 60;
    
    if (t == 0)
    {
        soundTrig = true;
        emove = true;
        state = 10;
    }
}

if (state == 10)
{
    if (espd > 6)
    {
        espd *= 0.99;
        espd = max(espd, 6);
    }
    else if (!waveWait || instance_number(oEnemy) == 0)
    {
        if (t-- <= 0)
        {
            t = 0;
            state = 30;
        }
    }
}
else if (state == 20)
{
    if (espd < 30)
    {
        espd += (1/3);
        espd = min(espd, 30);
    }
    else if (estep == 1)
    {
        door = doorNext;
        state++;
    }
}
else if (state == 21)
{
    if (estep == 0)
    {
        with (o31_Mas)
        {
            scrSfx(soundElevatorStop, 50, false, false);
            yCamBump = 2;
        }
        
        emove = false;
        
        if (wave < 17)
        {
            wave++;
            state = 30;
        }
        else
        {
            var camc = instance_create(x, y, o31_CamSetTimed);
            camc.t = 90;
            camc.mode = UnknownEnum.Value_1;
            
            with (wall)
                instance_destroy();
            
            instance_create(160, y + 32, o31_ElevatorDoor);
            state = 99;
        }
    }
}

if (state == 30)
{
    switch (wave)
    {
        case 0:
            spawnSet = 0;
            waveWait = true;
            state = 31;
            break;
        
        case 1:
            spawnSet = 0;
            waveWait = false;
            state = 31;
            break;
        
        case 2:
            spawnSet = 0;
            waveWait = true;
            state = 31;
            break;
        
        case 3:
            doorNext = 2;
            state = 20;
            break;
        
        case 4:
            spawnSet = 1;
            waveWait = true;
            state = 31;
            break;
        
        case 5:
            spawnSet = 0;
            waveWait = false;
            state = 31;
            break;
        
        case 6:
            doorNext = 2;
            state = 20;
            break;
        
        case 7:
            spawnSet = 0;
            state = 31;
            break;
        
        case 8:
            spawnSet = 2;
            state = 31;
            break;
        
        case 9:
            spawnSet = 3;
            waveWait = true;
            state = 31;
            break;
        
        case 10:
            spawnSet = 3;
            waveWait = true;
            state = 31;
            break;
        
        case 11:
            doorNext = 2;
            state = 20;
            break;
        
        case 12:
            spawnSet = 0;
            waveWait = false;
            state = 31;
            break;
        
        case 13:
            spawnSet = 2;
            state = 31;
            break;
        
        case 14:
            spawnSet = 0;
            waveWait = true;
            state = 31;
            break;
        
        case 15:
            spawnSet = 3;
            waveWait = true;
            state = 31;
            break;
        
        case 16:
            spawnSet = 3;
            waveWait = true;
            state = 31;
            break;
        
        case 17:
            doorNext = 1;
            state = 20;
            break;
    }
}

if (state == 31)
{
    if (spawnSet == 0)
    {
        t = ++t % 15;
        
        if (t == 0)
        {
            var _RIGHT = 0;
            var _TOP = 1;
            var _LEFT = 2;
            var _BOTTOM = 3;
            var bpos = scrChoose(_RIGHT, _TOP, _LEFT, _BOTTOM);
            var xb, yb;
            
            if (bpos == _RIGHT)
            {
                xb = (_xview + 384) - 32;
                yb = _yview + 8 + (scrIRandom(12) * 16);
            }
            else if (bpos == _TOP)
            {
                xb = _xview + 48 + 8 + (scrIRandom(17) * 16);
                yb = _yview - 16;
            }
            else if (bpos == _LEFT)
            {
                xb = _xview + 32;
                yb = _yview + 8 + (scrIRandom(12) * 16);
            }
            else
            {
                xb = _xview + 48 + 8 + (scrIRandom(17) * 16);
                yb = _yview + 216 + 16;
            }
            
            var b = instance_create(xb, yb, o31_eBat);
            num = ++num % 4;
            
            if (num == 0)
            {
                if (wave == 7 || wave == 12)
                    t = 90;
                
                state = 40;
            }
        }
    }
    else if (spawnSet == 1 || spawnSet == 2)
    {
        t = ++t % 40;
        
        if (t == 0)
        {
            if (spawnSet == 1)
            {
                if (num == 0)
                    instance_create((_xview + 144) - 12, _yview + 40, o31_eGoon);
                else if (num == 1)
                    instance_create((_xview + 240) - 12, _yview + 40, o31_eGoon);
            }
            else if (spawnSet == 2)
            {
                if (num == 0)
                    instance_create((_xview + 240) - 12, _yview + 40, o31_eGoon);
                else if (num == 1)
                    instance_create((_xview + 144) - 12, _yview + 40, o31_eGoon);
            }
            
            num = ++num % 3;
            
            if (num == 0)
            {
                soundTrig = true;
                emove = true;
                
                if (wave != 13)
                    t = 90;
                
                door += 10;
                wave++;
                state = 10;
            }
        }
    }
    else if (spawnSet == 3)
    {
        var spawnPos;
        spawnPos[0] = scrIRandom(69);
        spawnPos[1] = scrIRandom(69);
        spawnPos[2] = scrIRandom(69);
        
        while (spawnPos[1] == spawnPos[0])
            spawnPos[1] = scrIRandom(69);
        
        while (spawnPos[2] == spawnPos[0] || spawnPos[2] == spawnPos[1])
            spawnPos[2] = scrIRandom(69);
        
        for (var i = 0; i < 3; i++)
        {
            var _x = _xview + 112 + 8 + ((spawnPos[i] % 10) * 16);
            var _y = ((_yview + 80) - 8) + ((spawnPos[i] div 10) * 16);
            instance_create(_x, _y, o31_ePorkrat);
        }
        
        if (wave == 9)
        {
            with (o31_ePorkrat)
                yd = -512;
        }
        
        state = 40;
    }
}
else if (state == 40)
{
    if (!waveWait || instance_number(oEnemy) == 0)
    {
        t = ++t % 60;
        
        if (t == 0)
        {
            wave++;
            state = 30;
        }
    }
}

if (emove)
{
    if (et++ >= espd)
    {
        if (soundTrig)
        {
            with (o31_Mas)
                scrSfx(soundElevatorStart, 50, false, false);
            
            soundTrig = false;
        }
        
        et = 0;
        estep = ++estep % 3;
        
        if (door > 10)
        {
            if (estep > 1)
                door = 0;
        }
    }
}

if (_yview <= 896)
    instance_destroy();

enum UnknownEnum
{
    Value_1 = 1
}
