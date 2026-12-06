used = true;

switch (o35_Game.currentEnviron)
{
    case 0:
        if (o35_Game.map[ox][oy] == "T")
        {
            with (o35_Game)
                scrSfx(soundTorchExtinguish, 50);
            
            var _str = scrStringSplit("env_torch_extinguish", 28, 3);
            scrDrawTextBoxEx(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, 48, -10, _str[0], _str[1], _str[2]);
            o35_Game.map[ox][oy] = "t";
            instance_destroy();
        }
        else
        {
            used = false;
        }
        
        break;
    
    case 1:
        if (o35_Game.map[ox][oy] == "T")
        {
            with (o35_Game)
                scrSfx(soundTorchExtinguish, 50);
            
            var _str = scrStringSplit("env_fungus_extinguish", 28, 3);
            scrDrawTextBoxEx(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, 48, -10, _str[0], _str[1], _str[2]);
            o35_Game.map[ox][oy] = "t";
        }
        else if (o35_Game.map[ox][oy] == "t")
        {
            with (o35_Game)
                scrSfx(soundMiscDebuff, 50);
            
            var _str = scrStringSplit("env_fungus_ignite", 28, 3);
            scrDrawTextBoxEx(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, 48, -10, _str[0], _str[1], _str[2]);
            o35_Game.map[ox][oy] = "T";
            o35_Game.stam = 0;
        }
        
        break;
    
    case 2:
        if (o35_Game.map[ox][oy] == "T")
        {
            with (o35_Game)
                scrSfx(soundTorchExtinguish, 50);
            
            var _str = scrStringSplit("env_hole_extinguish", 28, 3);
            scrDrawTextBoxEx(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, 48, -10, _str[0], _str[1], _str[2]);
            o35_Game.essence += 10;
            interactName[0] = scrString("env_hole_prompt2");
            o35_Game.map[ox][oy] = "t";
        }
        else if (o35_Game.map[ox][oy] == "t")
        {
            if (o35_Game.essence > 0)
            {
                with (o35_Game)
                    scrSfx(soundMiscDebuff, 50);
                
                var _str = scrStringSplit("env_hole_ignite1", 28, 3);
                scrDrawTextBoxEx(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, 48, -10, _str[0], _str[1], _str[2]);
                o35_Game.essence = max(o35_Game.essence - 30, 0);
                interactName[0] = scrString("env_hole_prompt1");
                o35_Game.map[ox][oy] = "T";
            }
            else
            {
                with (o35_Game)
                    scrSfx(soundPlayerDamage, 50);
                
                var _str = scrStringSplit("env_hole_ignite2", 28, 3);
                scrDrawTextBoxEx(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, 48, -10, _str[0], _str[1], _str[2]);
                o35_Game.hp = max(o35_Game.hp - 25, 1);
            }
        }
        
        break;
}
