x1 = 1672;
x2 = 1712;
x3 = 1752;
x4 = 1792;

switch (genCount)
{
    case 0:
        obj = instance_create(x1, 160, o09__eGrunt);
        obj.state = 1000;
        genCount++;
        elevatorBackup = 0;
        alarm[4] = 40;
        break;
    
    case 1:
        obj = instance_create(x3, 160, o09__eGrunt);
        obj.state = 1000;
        genCount++;
        alarm[4] = 40;
        break;
    
    case 2:
        obj = instance_create(x2, 160, o09__eGrunt);
        obj.state = 1000;
        genCount++;
        alarm[4] = 40;
        break;
    
    case 3:
        obj = instance_create(x4, 160, o09__eGrunt);
        obj.state = 1000;
        genCount++;
        alarm[4] = 1;
        break;
    
    case 4:
        alarm[4] = 1;
        break;
    
    case 5:
        obj = instance_create(x4, 160, o09_eSkull);
        obj.state = 1000;
        genCount++;
        alarm[4] = 40;
        break;
    
    case 6:
        obj = instance_create(x1, 160, o09_eSkull);
        obj.state = 1000;
        genCount++;
        alarm[4] = 1;
        break;
    
    case 7:
        alarm[4] = 1;
        break;
    
    case 8:
        obj = instance_create(x2, 160, o09__eGrunt);
        obj.state = 1000;
        genCount++;
        alarm[4] = 40;
        break;
    
    case 9:
        obj = instance_create(x3, 160, o09__eGrunt);
        obj.state = 1000;
        genCount++;
        alarm[4] = 40;
        break;
    
    case 10:
        obj = instance_create(x1, 160, o09__eGrunt);
        obj.state = 1000;
        genCount++;
        alarm[4] = 40;
        break;
    
    case 11:
        obj = instance_create(x4, 160, o09__eGrunt);
        obj.state = 1000;
        genCount++;
        alarm[4] = 360;
        break;
    
    case 12:
        obj = instance_create(x3, 160, o09_eClown);
        obj.state = 1000;
        genCount++;
        alarm[4] = 360;
        break;
    
    case 13:
        obj = instance_create(x1, 160, o09_eClown);
        obj.state = 1000;
        genCount++;
        alarm[4] = 1;
        break;
    
    case 14:
        alarm[4] = 1;
        break;
    
    case 15:
        obj = instance_create(x4, 160, o09_eSkull);
        obj.state = 1000;
        genCount++;
        alarm[4] = 40;
        break;
    
    case 16:
        obj = instance_create(x1, 160, o09_eSkull);
        obj.state = 1000;
        genCount++;
        alarm[4] = 1;
        break;
    
    case 17:
        obj = instance_create(x2, 160, o09_eKarate);
        obj.state = 1000;
        genCount++;
        alarm[4] = 40;
        break;
    
    case 18:
        obj = instance_create(x3, 160, o09_eKarate);
        obj.state = 1000;
        genCount++;
        alarm[4] = 120;
        break;
}

if (genCount == 4 && killCount >= 4)
{
    genCount++;
    alarm[4] = 120;
}
else if (genCount == 7 && killCount >= 6)
{
    genCount++;
    alarm[4] = 120;
}
else if (genCount == 14 && killCount >= 12)
{
    genCount++;
    alarm[4] = 120;
}
