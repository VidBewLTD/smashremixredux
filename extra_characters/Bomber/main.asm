// Bomberman.asm - minimal action/animation mapping to prevent crashes
// Bomberman is a MARIO clone with 36 custom animations. Previously main.asm was empty,
// so the game used base Mario animations on Bomberman's custom model for every action,
// which crashes on actions where the bone layout differs. Map all available
// custom anims and keep everything else on base Mario data (-1).

scope Bomberman {

    insert SPARKLE_, "moveset/SPARKLE.bin"; Moveset.GO_TO(SPARKLE_)
    insert SHIELD_BREAK_, "moveset/SHIELD_BREAK.bin"; Moveset.GO_TO(SPARKLE_)
    insert STUN_, "moveset/STUN.bin"; Moveset.GO_TO(STUN_) // loops
    insert SLEEP_, "moveset/SLEEP.bin"; Moveset.GO_TO(SLEEP_) // loops

    // Locomotion / grounded
    Character.edit_action_parameters(BOMBER, Action.Idle,                  File.BOMBER_ANIM_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.Entry,                 File.BOMBER_ANIM_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.ReviveWait,            File.BOMBER_ANIM_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(BOMBER, 0x06,                         File.BOMBER_ANIM_IDLE,                   -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.Walk1,                 File.BOMBER_ANIM_COMPAT_014,                  -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.Walk2,                 File.BOMBER_ANIM_COMPAT_015,                  -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.Walk3,                 File.BOMBER_ANIM_COMPAT_016,                  -1,                         -1)
    Character.edit_action_parameters(BOMBER, 0x0E,                         File.BOMBER_ANIM_WALK_END,               -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.Dash,                  File.BOMBER_ANIM_DASH,                   -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.Run,                   File.BOMBER_ANIM_RUN,                    -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.RunBrake,              File.BOMBER_ANIM_RUN_BRAKE,              -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.Turn,                  File.BOMBER_ANIM_TURN,                   -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.TurnRun,               File.BOMBER_ANIM_RUN_TURN,               -1,                         -1)

    // Air / jump / fall
    Character.edit_action_parameters(BOMBER, Action.JumpSquat,             File.BOMBER_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.ShieldJumpSquat,       File.BOMBER_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.JumpF,                 File.BOMBER_ANIM_JUMP_F,                 jump,                         -1)
    Character.edit_action_parameters(BOMBER, Action.JumpB,                 File.BOMBER_ANIM_JUMP_B,                 jump,                         -1)
    Character.edit_action_parameters(BOMBER, Action.JumpAerialF,           File.BOMBER_ANIM_JUMP_AF,                jump_aerial,                         -1)
    Character.edit_action_parameters(BOMBER, Action.JumpAerialB,           File.BOMBER_ANIM_JUMP_AB,                jump_aerial,                         -1)
    Character.edit_action_parameters(BOMBER, Action.Fall,                  File.BOMBER_ANIM_FALL,                   -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.FallAerial,            File.BOMBER_ANIM_FALL_AIR,               -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.FallSpecial,           File.BOMBER_ANIM_FALL_SPECIAL,           -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.LandingLight,          File.BOMBER_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.LandingHeavy,          File.BOMBER_ANIM_JUMPSQUAT,              -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.Pass,                  File.BOMBER_ANIM_PASS,                   -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.ShieldDrop,            File.BOMBER_ANIM_PASS,                   -1,                         -1)
    Character.edit_action_parameters(BOMBER,   0xDC,                   -1,                         jab3,                 -1)
    Character.edit_action_parameters(BOMBER,   0xDF,                   -1,                         neutral_b,                 -1)
    Character.edit_action_parameters(BOMBER,   0xE0,                   -1,                         neutral_b,                    -1)
    Character.edit_action_parameters(BOMBER,   0xE3,                   -1,                         tornado,                    -1)
    Character.edit_action_parameters(BOMBER,   0xE4,                   -1,                        tornado,                    -1)
    Character.edit_action_parameters(BOMBER, Action.CliffCatch,        -1,                   cliffcatch,                         -1)
    Character.edit_action_parameters(BOMBER, Action.CliffAttackQuick2,        -1,                   cliffattackquick2,                         -1)

    // Crouch / teeter
    Character.edit_action_parameters(BOMBER, Action.Crouch,                File.BOMBER_ANIM_CROUCH,                 -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.CrouchIdle,            File.BOMBER_ANIM_CROUCH_IDLE,            -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.CrouchEnd,             File.BOMBER_ANIM_CROUCH_END,             -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.Teeter,                File.BOMBER_ANIM_TEETER,                 -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.TeeterStart,           File.BOMBER_ANIM_TEETER_START,           -1,                         -1)

    // Downed / damage-adjacent (only what we have custom anims for)
    Character.edit_action_parameters(BOMBER, Action.DownBounceU,           File.BOMBER_ANIM_DOWNBOUNCE_U,           -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.DownStandU,            File.BOMBER_ANIM_DOWNSTAND_U,            -1,                         -1)
    Character.edit_action_parameters(BOMBER, Action.Tech,                  -1,                   tech,                         -1)
    Character.edit_action_parameters(BOMBER, Action.TechB,                  -1,                   tech,                         -1)
    Character.edit_action_parameters(BOMBER, Action.TechF,                  -1,                   techf,                         -1)
    Character.edit_action_parameters(BOMBER,    Action.ShieldBreak,     -1,                         SHIELD_BREAK_,               -1)
    Character.edit_action_parameters(BOMBER,    Action.ShieldBreakFall,     -1,                         SPARKLE,               -1)
    Character.edit_action_parameters(BOMBER,    Action.Stun,            File.GOEMON_STUN,           STUN_,                       -1)
    Character.edit_action_parameters(BOMBER,    Action.Sleep,           File.GOEMON_STUN,           SLEEP_,                     -1)
    Character.edit_action_parameters(BOMBER,    Action.Taunt,           File.BOMBER_ANIM_VICTORY,          noherewego,                      -1)

    Character.edit_menu_action_parameters(BOMBER, 0x1,            File.BOMBER_ANIM_TAUNT,        noherewego,                         -1)
    Character.edit_menu_action_parameters(BOMBER, 0x2,            File.BOMBER_ANIM_VICTORY2,        noherewego,                         -1)
    Character.edit_menu_action_parameters(BOMBER, 0x3,            File.BOMBER_ANIM_CSS,             noherewego,                         -1)
    Character.edit_menu_action_parameters(BOMBER, 0x4,            File.BOMBER_ANIM_CSS,             -1,                         -1)
    Character.edit_menu_action_parameters(BOMBER, 0x5,            File.BOMBER_ANIM_CLAP,            -1,                         -1)
    Character.edit_menu_action_parameters(BOMBER, 0x9,            File.BOMBER_ANIM_PUPPET_FALL,     -1,                         -1)
    Character.edit_menu_action_parameters(BOMBER, 0xA,            File.BOMBER_ANIM_PUPPET_REVIVE,   -1,                         -1)
    Character.edit_menu_action_parameters(BOMBER, 0xD,            File.BOMBER_ANIM_1P_POSE,         -1,                         -1)
    Character.edit_menu_action_parameters(BOMBER, 0xE,            File.BOMBER_ANIM_1P_CPU_POSE,     -1,                         -1)

    // Set menu zoom size.
    Character.table_patch_start(menu_zoom, Character.id.BOMBER, 0x4)
    float32 1.10
    OS.patch_end()

    // Skip base-Mario entry script (custom model has no matching entry choreography).
    Character.table_patch_start(entry_script, Character.id.BOMBER, 0x4)
    dw 0x8013DD68
    OS.patch_end()

    // Crowd chant (CHANT.aifc). Must be 0x2 with dh, matching all other characters.
    Character.table_patch_start(crowd_chant_fgm, Character.id.BOMBER, 0x2)
    dh FGM.CHANT
    OS.patch_end()
}
