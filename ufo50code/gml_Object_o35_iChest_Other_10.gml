if (!opened)
{
    switch (contains)
    {
        case "ESSENCE":
            contain_text = scrStringFormatExt("chest_find_essence", 26, 2, string(containedName));
            o35_Game.essence += abs(contain_specific);
            opened = true;
            break;
        
        case "WEAPON":
            contain_text = scrStringFormatExt("chest_find_weapon", 26, 2, string(containedName));
            
            if (scr35_PlayerHasItem(contain_specific, 1, 1))
            {
                with (o35_Game)
                    scrSfx(soundItemPickup, 50);
                
                opened = true;
            }
            else
            {
                contain_text = scrStringSplit("inventory_full", 26, 2);
            }
            
            break;
        
        case "ARMOR":
            contain_text = scrStringFormatExt("chest_find_armor", 26, 2, string(containedName));
            
            if (scr35_PlayerHasItem(contain_specific, 1, 1))
            {
                with (o35_Game)
                    scrSfx(soundItemPickup, 50);
                
                opened = true;
            }
            else
            {
                contain_text = scrStringSplit("inventory_full", 26, 2);
            }
            
            break;
        
        case "GEMS":
            contain_text = scrStringFormatExt("chest_find_small", 26, 2, string(containedName));
            
            if (scr35_PlayerHasItem(UnknownEnum.Value_40, 1, gemValue))
            {
                with (o35_Game)
                    scrSfx(soundItemPickup, 50);
                
                opened = true;
            }
            else
            {
                contain_text = scrStringSplit("inventory_full", 26, 2);
            }
            
            break;
        
        default:
            contain_text = scrStringFormatExt("chest_find_normal", 26, 2, string(containedName));
            
            if (scr35_PlayerHasItem(contain_specific, 1, 1))
            {
                with (o35_Game)
                    scrSfx(soundItemPickup, 50);
                
                opened = true;
            }
            else
            {
                contain_text = scrStringSplit("inventory_full", 26, 2);
            }
            
            break;
    }
    
    scrDrawTextBoxEx(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, 48 + (16 * (contain_text[1] != "")), -10, scrString("chest_open_fresh"), contain_text[0], contain_text[1]);
    
    if (opened)
    {
        if (o35_Game.currentEnviron == 1)
            si = 74;
        else if (o35_Game.currentEnviron == 2)
            si = 80;
        else
            si = 7;
        
        interactName[0] = scrString("examine_chest_empty");
    }
}
else if (contains != "ESSENCE")
{
    var _str = scrStringFormatExt("chest_open_prior", 26, 3, containedName);
    scrDrawTextBoxEx(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, scrDrawTextBoxGetHeight(_str, 32, 16, 3), -10, _str[0], _str[1], _str[2]);
}
else
{
    var _str = scrStringFormatExt("chest_open_prior_essence", 26, 3, containedName);
    scrDrawTextBoxEx(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, scrDrawTextBoxGetHeight(_str, 32, 16, 3), -10, _str[0], _str[1], _str[2]);
}

used = true;

enum UnknownEnum
{
    Value_40 = 40
}
