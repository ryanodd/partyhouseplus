if (!global.textboxExists && other.zVel == 0 && other.z <= 16)
{
    scrSfx(sfx_score01, 60);
    
    with (other)
    {
        ballDir = point_direction(other.x, other.y, x, y);
        ballSpeed = 0.5;
        zVel = 2;
    }
    
    scrDrawTextBoxOpenedExSplit(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, scrStringManual("game_meta_message_6", 0), 43, 3);
}
