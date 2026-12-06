if (o45__Game.hp <= 0)
    exit;

with (o45__Game)
    scrSfx(soundGuinGetItem, 70);

var _string = "";

switch (other.type)
{
    case 0:
        o45__Game.tranqs += 3;
        _string = "guin_item_tranq";
        break;
    
    case 1:
        _string = "guin_item_bullet";
        o45__Game.bullets += 3;
        break;
    
    case 2:
        _string = "guin_item_grenade";
        o45__Game.grenades += 1;
        break;
    
    case 3:
        _string = "guin_item_stun";
        o45__Game.stunNades += 1;
        break;
    
    case 4:
        _string = "guin_item_health";
        
        if (o45__Game.hp == o45__Game.hpMax)
            scr45_GainScore(2, 50, x, y);
        else
            o45__Game.hp = min(o45__Game.hpMax, o45__Game.hp + 1);
        
        break;
    
    case 99:
        with (o45__Game)
            scrSfx(soundExtend, 70);
        
        _string = "guin_item_1up";
        o45__Game.recoveriesExtra++;
        cashOutRoom = true;
        break;
    
    case 100:
        _string = "guin_item_card_r";
        o45__Game.cardRed = true;
        cashOutRoom = true;
        break;
    
    case 101:
        _string = "guin_item_card_g";
        o45__Game.cardGreen = true;
        cashOutRoom = true;
        break;
    
    case 102:
        _string = "guin_item_card_b";
        o45__Game.cardBlue = true;
        cashOutRoom = true;
        break;
}

scrDrawTextBox("", scrString(_string), "");

with (other)
    instance_destroy();
