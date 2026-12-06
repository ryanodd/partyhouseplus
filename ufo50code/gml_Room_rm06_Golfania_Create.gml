scrInitRoom();

if (!instance_exists(o06__Game))
    instance_create(room_width + 16, 0, o06__Game);

if (!instance_exists(o06_Darkness))
    instance_create(room_width + 16, 0, o06_Darkness);
