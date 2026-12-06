function scr19_PropPlace(arg0)
{
    var currRoom = arg0;
    
    switch (currRoom)
    {
        case rm19_divers01:
            var bgProp = instance_create(2000, 880, o19_bgProp);
            bgProp.num = 1;
            bgProp = instance_create(400, 1504, o19_bgProp);
            bgProp.num = 1;
            bgProp = instance_create(1008, 480, o19_bgProp);
            bgProp.num = 3;
            break;
        
        case rm19_divers02:
            var bgProp = instance_create(432, 64, o19_bgProp);
            bgProp.num = 9;
            bgProp = instance_create(554, 64, o19_bgProp);
            bgProp.num = 8;
            bgProp = instance_create(752, 688, o19_bgProp);
            bgProp.num = 8;
            bgProp = instance_create(1232, 1184, o19_bgProp);
            bgProp.num = 9;
            bgProp = instance_create(400, 1408, o19_bgProp);
            bgProp.num = 10;
            bgProp = instance_create(864, 1072, o19_bgProp);
            bgProp.num = 5;
            bgProp = instance_create(816, 1152, o19_bgProp);
            bgProp.num = 5;
            bgProp.image_xscale = -1;
            bgProp = instance_create(1136, 880, o19_bgProp);
            bgProp.num = 11;
            break;
        
        case rm19_divers03:
            var bgProp = instance_create(192, 64, o19_bgProp);
            bgProp.num = 6;
            bgProp = instance_create(112, 1024, o19_bgProp);
            bgProp.num = 6;
            bgProp = instance_create(208, 1568, o19_bgProp);
            bgProp.num = 6;
            break;
        
        case rm19_divers04:
            var bgProp = instance_create(336, 1264, o19_bgProp);
            bgProp.num = 1;
            bgProp = instance_create(816, 2048, o19_bgProp);
            bgProp.num = 1;
            bgProp = instance_create(592, 2016, o19_bgProp);
            bgProp.num = 4;
            break;
        
        case rm19_divers06:
            var bgProp = instance_create(288, 416, o19_bgProp);
            bgProp.num = 9;
            bgProp = instance_create(192, 992, o19_bgProp);
            bgProp.num = 2;
            break;
        
        case rm19_divers07:
            var bgProp = instance_create(688, 912, o19_bgProp);
            bgProp.num = 7;
            break;
    }
    
    with (o19_bgProp)
    {
        switch (num)
        {
            case 1:
                sprite_index = s19_bgProp01;
                strProp = scr19_BGText("bg_skeleton");
                break;
            
            case 2:
                sprite_index = s19_bgProp02;
                strProp = scr19_BGText("bg_egg");
                break;
            
            case 3:
                sprite_index = s19_bgProp03;
                strProp = scr19_BGText("bg_sign");
                break;
            
            case 4:
                sprite_index = s19_bgProp04;
                strProp = scr19_BGText("bg_spear");
                break;
            
            case 5:
                sprite_index = s19_bgProp05;
                strProp = scr19_BGText("bg_statue");
                break;
            
            case 6:
                sprite_index = s19_bgProp06;
                image_speed = 0.02;
                strProp = scr19_BGText("bg_guts");
                break;
            
            case 7:
                sprite_index = s19_bgProp07;
                strProp = scr19_BGText("bg_skull");
                break;
            
            case 8:
                sprite_index = s19_bgProp08;
                strProp = scr19_BGText("bg_wall_decor_a");
                break;
            
            case 9:
                sprite_index = s19_bgProp09;
                strProp = scr19_BGText("bg_wall_decor_b");
                break;
            
            case 10:
                sprite_index = s19_bgProp10;
                strProp = scr19_BGText("bg_ufo");
                break;
            
            case 11:
                sprite_index = s19_bgProp11;
                image_speed = 0.02;
                strProp = scr19_BGText("bg_terminal");
                break;
        }
    }
}
