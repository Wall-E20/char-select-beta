-- name: [CS] Beta
-- description: Beta if real mario

E_MODEL_BETA_W20 = smlua_model_util_get_id("betario_geo")

local BETA_PALETTE = {
    [PANTS]  = "0000ff",
    [SHIRT]  = "ff0000",
    [GLOVES] = "ffffff",
    [SHOES]  = "721b0e",
    [HAIR]   = "730600",
    [SKIN]   = "fec079",
    [CAP]    = "ff0000",
	[EMBLEM] = "ff0000"
}

local function on_character_select_load()
    CT_BETA_W20 = _G.charSelect.character_add("Beta",
        { "beta", "my leaks are giga",
            "L to switch to Luigi!" }, "Wall_E20",
        "ff0000",
        E_MODEL_BETA_W20, CT_MARIO, gTextures.mario_head, 1)
    
    _G.charSelect.character_add_palette_preset(E_MODEL_BETA_W20, BETA_PALETTE, "Beta")
end


hook_event(HOOK_ON_MODS_LOADED, on_character_select_load)




ACT_BETA_PUNCH_W20 = allocate_mario_action(ACT_FLAG_ATTACKING | ACT_GROUP_OBJECT)
ACT_BETA_PUNCH_MOVING_W20 = allocate_mario_action(ACT_FLAG_ATTACKING | ACT_FLAG_MOVING)
ACT_BETA_AIR_HIT_WALL_W20 = allocate_mario_action(ACT_FLAG_MOVING | ACT_FLAG_AIR | ACT_GROUP_AIRBORNE)
ACT_BETA_DECELERATING = allocate_mario_action(ACT_GROUP_MOVING | ACT_FLAG_MOVING)


--no betas? no movesets.
local function check_betas(m)
    if _G.charSelect.character_get_current_number(m.playerIndex) == CT_BETA_W20 then
        --#beta
        return true
    else
        return false
    end
end

local function beta_moveset_part1(m)
if not check_betas(m) then return end
    if m.action == ACT_TWIRLING then
        if m.vel.y <= 0 then
            m.actionState = 0
            m.actionArg = 0
        else
            m.actionState = 1
        end
    end
    
end

hook_event(HOOK_BEFORE_MARIO_UPDATE, beta_moveset_part1)

local function beta_moveset_part2(m, act, arg)
if not check_betas(m) then return end
    if act == ACT_TRIPLE_JUMP then
        play_character_sound(m, CHAR_SOUND_YAHOO_WAHA_YIPPEE)
        m.vel.y = 70
        return ACT_TWIRLING
    end
    if act == ACT_JUMP_KICK then
        return ACT_DIVE
    end
    if act == ACT_PUNCHING then
        return ACT_BETA_PUNCH_W20
    end
    if act == ACT_MOVE_PUNCHING then
        return ACT_BETA_PUNCH_MOVING_W20
    end
    if act == ACT_BRAKING and m.forwardVel < 30 then
        return ACT_BETA_DECELERATING
    end
    if act == ACT_BACKFLIP_LAND then
        return ACT_FREEFALL_LAND
    end
    if act == ACT_BACKFLIP then
        return ACT_JUMP
    end
    if act == ACT_AIR_HIT_WALL then
        return ACT_BETA_AIR_HIT_WALL_W20
    end
    if act == ACT_DECELERATING then
        return ACT_BETA_DECELERATING
    end
    if act == ACT_SPAWN_SPIN_AIRBORNE then
        return ACT_SPECIAL_TRIPLE_JUMP
    end
    
end

hook_event(HOOK_BEFORE_SET_MARIO_ACTION, beta_moveset_part2)


local function beta_moveset_part3(m)
if not check_betas(m) then return end
    if m.action == ACT_TWIRLING then
        if m.actionState == 1 then
            set_character_animation(m, CHAR_ANIM_DOUBLE_JUMP_RISE)
            set_anim_to_frame(m, 6)
            if m.input & INPUT_Z_PRESSED ~= 0 then
                set_mario_action(m, ACT_GROUND_POUND, 0)
                m.vel.y = -48
                m.forwardVel = 0
            end
        end
    end
    if m.action == ACT_IDLE and m.actionTimer == 1 then
        set_mario_action(m, ACT_START_SLEEPING, 0)
    end
    if m.action == ACT_GROUND_POUND then
        m.actionState = 1
        m.actionArg = m.actionArg + 1
        set_character_animation(m, CHAR_ANIM_START_GROUND_POUND)
        set_anim_to_frame(m, m.actionArg)
    end
    if m.wallKickTimer > 0 and (m.input & INPUT_A_PRESSED) ~= 0 then
        m.vel.y = 52.0
        m.faceAngle.y = m.faceAngle.y + 0x8000;
        set_mario_action(m, ACT_WALL_KICK_AIR, 0);
    end

    if m.action == ACT_WALKING and (m.intendedMag - m.forwardVel) > 3.0 and m.actionArg < 25 then
        m.forwardVel = m.forwardVel /1.04
        m.actionArg = m.actionArg + 1
    end

    if m.vel.y > 0 and m.action == ACT_FORWARD_ROLLOUT and (m.input & INPUT_NONZERO_ANALOG) == 0 then
        m.vel.y = m.vel.y / 2
    end
    if m.vel.y > 0 and m.action == ACT_SIDE_FLIP then
        m.vel.y = m.vel.y / 1.2
    end



    if m.playerIndex ~= 0 then return end

    if m.action == ACT_WALKING and m.wall ~= nil then
        stepping = true
    end
    if stepping and m.action == ACT_WALKING and m.wall == nil then
        m.forwardVel = 30
        stepping = false
    end

end

hook_event(HOOK_MARIO_UPDATE, beta_moveset_part3)


local function beta_moveset_part4(m)
    if not check_betas(m) then return end

    if m.action == ACT_GROUND_POUND then
        m.vel.y = 0
    end
    
end

--hook_event(HOOK_ON_SET_MARIO_ACTION, beta_moveset_part4)











------------Actions ---
--hi
--- here to beta?
-- this is my beta!


local function mario_update_beta_punch(m) 
    local endAction
    local crouchEndAction
    local animFrame

    if (m.action & ACT_FLAG_MOVING) ~= 0 then
        endAction = ACT_WALKING
        crouchEndAction = ACT_CROUCH_SLIDE
    else 
        endAction = ACT_IDLE
        crouchEndAction = ACT_CROUCHING
    end

    if m.actionArg == 0 then
            --play_character_sound(m, CHAR_SOUND_PUNCH_YAH);
            play_sound(SOUND_ACTION_TWIRL,m.marioObj.header.gfx.cameraToObject)
            m.actionArg = 1
            --// Fall-through:
    elseif m.actionArg == 1 then
            set_character_animation(m, CHAR_ANIM_FIRST_PUNCH);
            if (is_anim_past_end(m) ~= 0) then
                m.actionArg = 2;
            else 
                m.actionArg = 1;
            end
            if (m.marioObj.header.gfx.animInfo.animFrame >= 2) then
                if (m.marioObj.numCollidedObjs > 0) then
                    for i = 0, m.marioObj.numCollidedObjs do
                        local collidedobj = obj_get_collided_object(m.marioObj, i)
                        if obj_is_grabbable(collidedobj) then
                            m.usedObj = collidedobj
                            mario_grab_used_object(m)
                            if get_id_from_behavior(m.usedObj.behavior) == id_bhvBowser then
                                set_mario_action(m, ACT_PICKING_UP_BOWSER, 0)
                            else
                                set_mario_action(m, ACT_PICKING_UP, 0)
                            end
                        end
                    end
                end
                m.flags = m.flags | MARIO_PUNCHING;
            end

    elseif m.actionArg == 2 then
            set_character_animation(m, CHAR_ANIM_FIRST_PUNCH_FAST);

            if (m.marioObj.header.gfx.animInfo.animFrame <= 0) then
                m.flags = m.flags | MARIO_PUNCHING;
            end

            if (m.input & INPUT_B_PRESSED) ~= 0 then
                m.actionArg = 5;
            end

            if (is_anim_at_end(m) ~= 0) then
                set_mario_action(m, endAction, 0);
            end

    elseif m.actionArg == 5 then

           play_sound(SOUND_ACTION_SIDE_FLIP_UNK ,m.marioObj.header.gfx.cameraToObject)
            m.actionArg = 6

    elseif m.actionArg == 6 then
           --play_mario_action_sound(m, CHAR_SOUND_PUNCH_HOO, 1);
            animFrame = set_character_animation(m, CHAR_ANIM_GROUND_KICK);

            if (animFrame >= 0 and animFrame < 8) then
                m.flags =  m.flags | MARIO_KICKING;
            end

            if (is_anim_at_end(m) ~= 0 ) then
                set_mario_action(m, endAction, 0);
            end

    elseif m.actionArg == 9 then
            --play_mario_action_sound(m, CHAR_SOUND_PUNCH_HOO, 1);
            set_character_animation(m, CHAR_ANIM_BREAKDANCE);
            animFrame = m.marioObj.header.gfx.animInfo.animFrame;

            if (animFrame >= 2 and animFrame < 8) then
                m.flags = m.flags | MARIO_TRIPPING;
            end

            if (is_anim_at_end(m)~= 0) then
                set_mario_action(m, crouchEndAction, 0);
            end
    end

    return false;
end


local function act_beta_punching(m) 

    if (m.input & INPUT_UNKNOWN_10) ~= 0 then
        return drop_and_set_mario_action(m, ACT_SHOCKWAVE_BOUNCE, 0);
    end



    m.actionState = 1;
    mario_update_beta_punch(m);
    local gs = perform_ground_step(m);

    if m.action == ACT_BETA_PUNCH_MOVING_W20 then
        if (should_begin_sliding(m) ~= 0) then 
            return set_mario_action(m, ACT_BEGIN_SLIDING, 0);
        end
        if (m.forwardVel >= 0.0) then
            apply_slope_decel(m, 0.5);
        else 
            if ((m.forwardVel + m.forwardVel + 8.0) >= 0.0) then
                m.forwardVel = 0.0;
            end
            apply_slope_accel(m);
        end

        if gs == GROUND_STEP_LEFT_GROUND then
                set_mario_action(m, ACT_FREEFALL, 0)
        else if gs == GROUND_STEP_NONE then
                set_mario_particle_flags(m, PARTICLE_DUST, 0)
            end
        end
    else
        if (m.input & (INPUT_NONZERO_ANALOG | INPUT_A_PRESSED | INPUT_OFF_FLOOR | INPUT_ABOVE_SLIDE)) ~= 0 then
            return check_common_action_exits(m)
        end
        m.forwardVel = 0
    end
end


local function act_beta_air_hit_wall(m) 

    mario_drop_held_object(m);

    m.actionTimer = m.actionTimer + 1

    if (m.actionTimer) <= 2 then
        if (m.input & INPUT_A_PRESSED)~= 0 then
            m.vel.y = 52.0
            m.faceAngle.y = m.faceAngle.y + 0x8000;
            set_mario_action(m, ACT_WALL_KICK_AIR, 0);
        end
    elseif (m.forwardVel >= 38.0) then
        m.wallKickTimer = 3
        if (m.vel.y > 0.0) then
            m.vel.y = 0.0
        end

        --set_mario_particle_flags(m, PARTICLE_VERTICAL_STAR, 0);
        set_mario_action(m, ACT_BACKWARD_AIR_KB, 0);
    else 
        m.wallKickTimer = 3
        if (m.vel.y > 0.0) then
            m.vel.y = 0.0
        end

        if (m.forwardVel > 8.0) then
            mario_set_forward_vel(m, -8.0)
        end
        set_mario_action(m, ACT_SOFT_BONK, 0);
    end

    set_character_animation(m, CHAR_ANIM_START_WALLKICK);
end


local function act_beta_decelerating(m)
    local val0C = 0x1000
    local slopeClass = mario_get_floor_class(m)

    if (should_begin_sliding(m) ~= 0) then
        set_mario_action(m, ACT_BEGIN_SLIDING, 0);
    end

    if (m.input & INPUT_A_PRESSED) ~= 0 then
        set_jump_from_landing(m);
    end

    if (m.input & INPUT_NONZERO_ANALOG) ~= 0 then
         m.faceAngle.y = m.intendedYaw - approach_s32(math.s16(m.intendedYaw - m.faceAngle.y), 0, degrees_to_sm64(10), degrees_to_sm64(10))
        m.forwardVel = 2
    end

    if ((update_decelerating_speed(m) ~= 0) or m.forwardVel < 15) and (m.input & INPUT_NONZERO_ANALOG) == 0 then
        set_mario_action(m, ACT_IDLE, 0)
    end

    local gs = perform_ground_step(m)
    if gs == GROUND_STEP_LEFT_GROUND then
        set_mario_action(m, ACT_FREEFALL, 0);
    elseif gs == GROUND_STEP_HIT_WALL then
        if (slopeClass == SURFACE_CLASS_VERY_SLIPPERY) then
            mario_bonk_reflection(m, 1)
        else
            mario_set_forward_vel(m, 0.0)
        end
    end

    if (slopeClass == SURFACE_CLASS_VERY_SLIPPERY) then
        set_character_animation(m, CHAR_ANIM_IDLE_HEAD_LEFT);
        play_sound(SOUND_MOVING_TERRAIN_SLIDE + m.terrainSoundAddend, m.marioObj.header.gfx.cameraToObject);
        adjust_sound_for_speed(m);
        set_mario_particle_flags(m, PARTICLE_DUST, 0);
    else

        set_character_anim_with_accel(m, CHAR_ANIM_WALKING, val0C);
        play_step_sound(m, 10, 49);
    end
end



hook_mario_action(ACT_BETA_PUNCH_W20, act_beta_punching)
hook_mario_action(ACT_BETA_PUNCH_MOVING_W20, act_beta_punching)
hook_mario_action(ACT_BETA_AIR_HIT_WALL_W20, act_beta_air_hit_wall)
hook_mario_action(ACT_BETA_DECELERATING, act_beta_decelerating)