function scr45_DialogueBox(arg0, arg1, arg2)
{
    var _character = arg0;
    var _string = arg1;
    var _drawStatic = arg2;
    
    with (o45_Portrait)
        instance_destroy();
    
    var portrait = instance_create(camera_get_view_x(view_get_camera(0)) + 8, camera_get_view_y(view_get_camera(0)) + 8, o45_Portrait);
    
    if (_drawStatic)
    {
        with (o45__Game)
            scrSfx(soundDialogueStatic, 30);
    }
    else
    {
        portrait.char = _character * 2;
        portrait.staticCount = 0;
    }
    
    portrait.charNext = _character * 2;
    scrDrawTextBoxOpenedExSplit(64, 0, 304, 68, -1000, _string, 34, 3);
}
