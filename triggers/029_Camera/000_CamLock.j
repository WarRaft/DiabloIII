// @vjass.enable=1
//TESH.scrollpos=0
//TESH.alwaysfold=0
scope Camlock initializer InitTrig

//trigger CamLock
integer INDEX = 0
boolean array DEAD
unit array HERO
player array PLAYERS
integer array IND
//location LOC

//private function Actions takes nothing returns nothing
//local integer index = 0
//local real x
//local real y
//local real z

//loop
    //exitwhen index == INDEX
    //set x = GetUnitX(HERO[index])
    //set y = GetUnitY(HERO[index])
    //call MoveLocation(LOC,x,y)

    //if GetLocalPlayer() == PLAYERS[index] then
        //if udg_Inventory_Player_Is_Viewing[index] == false then

            //if DEAD[index] == false then
            //set z = GetCameraField(CAMERA_FIELD_ZOFFSET)+300 - (256- GetLocationZ(LOC))-GetCameraTargetPositionZ()
            //call SetCameraField(CAMERA_FIELD_ZOFFSET,z,1.0)
            //call SetCameraPosition(x,y)
            //call SetCameraField(CAMERA_FIELD_TARGET_DISTANCE,1850,0.1)
            //call SetCameraField(CAMERA_FIELD_ANGLE_OF_ATTACK,315,0.1)
            //call SetCameraField(CAMERA_FIELD_ROTATION,140,0.1)

            //endif
        //endif
    //endif
    //set index = index + 1
//endloop
//endfunction

private function InitTrig
    //set CamLock = CreateTrigger()
    //set LOC = Location(0,0)
    DEAD[0] = false
    DEAD[1] = false
    DEAD[2] = false
    DEAD[3] = false
    DEAD[4] = false
    DEAD[5] = false
//call TriggerRegisterTimerEvent(CamLock,0.2,true)
//call TriggerAddAction(CamLock, function Actions)
endfunction


endscope
