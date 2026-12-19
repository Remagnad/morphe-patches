.class public final enum Lh7/a;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum A:Lh7/a;

.field public static final enum A0:Lh7/a;

.field public static final enum B:Lh7/a;

.field public static final synthetic B0:[Lh7/a;

.field public static final enum C:Lh7/a;

.field public static final enum D:Lh7/a;

.field public static final enum E:Lh7/a;

.field public static final enum F:Lh7/a;

.field public static final enum G:Lh7/a;

.field public static final enum H:Lh7/a;

.field public static final enum I:Lh7/a;

.field public static final enum J:Lh7/a;

.field public static final enum K:Lh7/a;

.field public static final enum L:Lh7/a;

.field public static final enum M:Lh7/a;

.field public static final enum N:Lh7/a;

.field public static final enum O:Lh7/a;

.field public static final enum P:Lh7/a;

.field public static final enum Q:Lh7/a;

.field public static final enum R:Lh7/a;

.field public static final enum S:Lh7/a;

.field public static final enum T:Lh7/a;

.field public static final enum U:Lh7/a;

.field public static final enum V:Lh7/a;

.field public static final enum W:Lh7/a;

.field public static final enum X:Lh7/a;

.field public static final enum Y:Lh7/a;

.field public static final enum Z:Lh7/a;

.field public static final enum a0:Lh7/a;

.field public static final enum b0:Lh7/a;

.field public static final enum c0:Lh7/a;

.field public static final enum d0:Lh7/a;

.field public static final enum e0:Lh7/a;

.field public static final enum f0:Lh7/a;

.field public static final enum g0:Lh7/a;

.field public static final enum h0:Lh7/a;

.field public static final enum i:Lh7/a;

.field public static final enum i0:Lh7/a;

.field public static final enum j:Lh7/a;

.field public static final enum j0:Lh7/a;

.field public static final enum k:Lh7/a;

.field public static final enum k0:Lh7/a;

.field public static final enum l:Lh7/a;

.field public static final enum l0:Lh7/a;

.field public static final enum m:Lh7/a;

.field public static final enum m0:Lh7/a;

.field public static final enum n:Lh7/a;

.field public static final enum n0:Lh7/a;

.field public static final enum o:Lh7/a;

.field public static final enum o0:Lh7/a;

.field public static final enum p:Lh7/a;

.field public static final enum p0:Lh7/a;

.field public static final enum q:Lh7/a;

.field public static final enum q0:Lh7/a;

.field public static final enum r:Lh7/a;

.field public static final enum r0:Lh7/a;

.field public static final enum s:Lh7/a;

.field public static final enum s0:Lh7/a;

.field public static final enum t:Lh7/a;

.field public static final enum t0:Lh7/a;

.field public static final enum u:Lh7/a;

.field public static final enum u0:Lh7/a;

.field public static final enum v:Lh7/a;

.field public static final enum v0:Lh7/a;

.field public static final enum w:Lh7/a;

.field public static final enum w0:Lh7/a;

.field public static final enum x:Lh7/a;

.field public static final enum x0:Lh7/a;

.field public static final enum y:Lh7/a;

.field public static final enum y0:Lh7/a;

.field public static final enum z:Lh7/a;

.field public static final enum z0:Lh7/a;


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:I


# direct methods
.method public static constructor <clinit>()V
    .locals 121

    new-instance v0, Lh7/a;

    const-string v1, "setup_compat_status_bar_background"

    const-string v2, "CONFIG_STATUS_BAR_BACKGROUND"

    const/4 v3, 0x0

    const/4 v4, 0x4

    invoke-direct {v0, v2, v3, v1, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lh7/a;->i:Lh7/a;

    new-instance v1, Lh7/a;

    const-string v2, "setup_compat_light_status_bar"

    const-string v5, "CONFIG_LIGHT_STATUS_BAR"

    const/4 v6, 0x1

    const/4 v7, 0x2

    invoke-direct {v1, v5, v6, v2, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v1, Lh7/a;->j:Lh7/a;

    new-instance v2, Lh7/a;

    const-string v5, "CONFIG_NAVIGATION_BAR_BG_COLOR"

    const-string v8, "setup_compat_navigation_bar_bg_color"

    const/4 v9, 0x3

    invoke-direct {v2, v5, v7, v8, v9}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v2, Lh7/a;->k:Lh7/a;

    new-instance v5, Lh7/a;

    const-string v8, "setup_compat_navigation_bar_divider_color"

    const-string v10, "CONFIG_NAVIGATION_BAR_DIVIDER_COLOR"

    invoke-direct {v5, v10, v9, v8, v9}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v5, Lh7/a;->l:Lh7/a;

    new-instance v8, Lh7/a;

    const-string v10, "setup_compat_footer_bar_bg_color"

    const-string v11, "CONFIG_FOOTER_BAR_BG_COLOR"

    invoke-direct {v8, v11, v4, v10, v9}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v8, Lh7/a;->m:Lh7/a;

    new-instance v10, Lh7/a;

    const-string v11, "setup_compat_footer_bar_min_height"

    const-string v12, "CONFIG_FOOTER_BAR_MIN_HEIGHT"

    const/4 v13, 0x5

    const/4 v14, 0x6

    invoke-direct {v10, v12, v13, v11, v14}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v10, Lh7/a;->n:Lh7/a;

    new-instance v11, Lh7/a;

    const-string v12, "setup_compat_footer_bar_padding_start"

    const-string v15, "CONFIG_FOOTER_BAR_PADDING_START"

    invoke-direct {v11, v15, v14, v12, v14}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v11, Lh7/a;->o:Lh7/a;

    new-instance v12, Lh7/a;

    const-string v15, "CONFIG_FOOTER_BAR_PADDING_END"

    const/4 v3, 0x7

    const-string v9, "setup_compat_footer_bar_padding_end"

    invoke-direct {v12, v15, v3, v9, v14}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v12, Lh7/a;->p:Lh7/a;

    new-instance v9, Lh7/a;

    const-string v15, "CONFIG_LIGHT_NAVIGATION_BAR"

    const/16 v6, 0x8

    const-string v3, "setup_compat_light_navigation_bar"

    invoke-direct {v9, v15, v6, v3, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v9, Lh7/a;->q:Lh7/a;

    new-instance v3, Lh7/a;

    const-string v15, "setup_compat_footer_button_font_family"

    const-string v6, "CONFIG_FOOTER_BUTTON_FONT_FAMILY"

    const/16 v7, 0x9

    invoke-direct {v3, v6, v7, v15, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v3, Lh7/a;->r:Lh7/a;

    new-instance v6, Lh7/a;

    const-string v15, "CONFIG_FOOTER_BUTTON_ICON_ADD_ANOTHER"

    const/16 v7, 0xa

    const-string v13, "setup_compat_footer_button_icon_add_another"

    invoke-direct {v6, v15, v7, v13, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v6, Lh7/a;->s:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v15, "CONFIG_FOOTER_BUTTON_ICON_CANCEL"

    const/16 v7, 0xb

    const-string v14, "setup_compat_footer_button_icon_cancel"

    invoke-direct {v13, v15, v7, v14, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->t:Lh7/a;

    new-instance v14, Lh7/a;

    const-string v15, "CONFIG_FOOTER_BUTTON_ICON_CLEAR"

    const/16 v7, 0xc

    move-object/from16 v17, v13

    const-string v13, "setup_compat_footer_button_icon_clear"

    invoke-direct {v14, v15, v7, v13, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v14, Lh7/a;->u:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v15, "CONFIG_FOOTER_BUTTON_ICON_DONE"

    const/16 v7, 0xd

    move-object/from16 v18, v14

    const-string v14, "setup_compat_footer_button_icon_done"

    invoke-direct {v13, v15, v7, v14, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->v:Lh7/a;

    new-instance v14, Lh7/a;

    const-string v15, "CONFIG_FOOTER_BUTTON_ICON_NEXT"

    const/16 v7, 0xe

    move-object/from16 v19, v13

    const-string v13, "setup_compat_footer_button_icon_next"

    invoke-direct {v14, v15, v7, v13, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v14, Lh7/a;->w:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v15, "CONFIG_FOOTER_BUTTON_ICON_OPT_IN"

    const/16 v7, 0xf

    move-object/from16 v20, v14

    const-string v14, "setup_compat_footer_button_icon_opt_in"

    invoke-direct {v13, v15, v7, v14, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->x:Lh7/a;

    new-instance v14, Lh7/a;

    const-string v15, "CONFIG_FOOTER_BUTTON_ICON_SKIP"

    const/16 v7, 0x10

    move-object/from16 v21, v13

    const-string v13, "setup_compat_footer_button_icon_skip"

    invoke-direct {v14, v15, v7, v13, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v14, Lh7/a;->y:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v15, "CONFIG_FOOTER_BUTTON_ICON_STOP"

    const/16 v7, 0x11

    move-object/from16 v22, v14

    const-string v14, "setup_compat_footer_button_icon_stop"

    invoke-direct {v13, v15, v7, v14, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->z:Lh7/a;

    new-instance v14, Lh7/a;

    const-string v15, "CONFIG_FOOTER_BUTTON_PADDING_TOP"

    const/16 v7, 0x12

    const-string v4, "setup_compat_footer_button_padding_top"

    move-object/from16 v23, v13

    const/4 v13, 0x6

    invoke-direct {v14, v15, v7, v4, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v14, Lh7/a;->A:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v15, "CONFIG_FOOTER_BUTTON_PADDING_BOTTOM"

    const/16 v7, 0x13

    move-object/from16 v24, v14

    const-string v14, "setup_compat_footer_button_padding_bottom"

    invoke-direct {v4, v15, v7, v14, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->B:Lh7/a;

    new-instance v14, Lh7/a;

    const-string v15, "CONFIG_FOOTER_BUTTON_RADIUS"

    const/16 v7, 0x14

    move-object/from16 v25, v4

    const-string v4, "setup_compat_footer_button_radius"

    invoke-direct {v14, v15, v7, v4, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v14, Lh7/a;->C:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v13, "setup_compat_footer_button_ripple_alpha"

    const-string v15, "CONFIG_FOOTER_BUTTON_RIPPLE_COLOR_ALPHA"

    const/16 v7, 0x15

    move-object/from16 v26, v14

    const/4 v14, 0x7

    invoke-direct {v4, v15, v7, v13, v14}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->D:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_FOOTER_BUTTON_TEXT_SIZE"

    const/16 v15, 0x16

    const-string v7, "setup_compat_footer_button_text_size"

    move-object/from16 v27, v4

    const/4 v4, 0x6

    invoke-direct {v13, v14, v15, v7, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->E:Lh7/a;

    new-instance v4, Lh7/a;

    const/16 v7, 0x17

    const-string v14, "setup_compat_footer_button_text_style"

    const-string v15, "CONFIG_FOOTER_BUTTON_TEXT_STYLE"

    move-object/from16 v28, v13

    const/4 v13, 0x1

    invoke-direct {v4, v15, v7, v14, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->F:Lh7/a;

    new-instance v7, Lh7/a;

    const-string v13, "CONFIG_FOOTER_BUTTON_MIN_HEIGHT"

    const/16 v14, 0x18

    const-string v15, "setup_compat_footer_button_min_height"

    move-object/from16 v29, v4

    const/4 v4, 0x6

    invoke-direct {v7, v13, v14, v15, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lh7/a;->G:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v13, "CONFIG_FOOTER_BUTTON_ALIGNED_END"

    const/16 v14, 0x19

    const-string v15, "setup_compat_footer_button_aligned_end"

    move-object/from16 v30, v7

    const/4 v7, 0x2

    invoke-direct {v4, v13, v14, v15, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->H:Lh7/a;

    new-instance v7, Lh7/a;

    const-string v13, "CONFIG_FOOTER_BUTTON_DISABLED_ALPHA"

    const/16 v14, 0x1a

    const-string v15, "setup_compat_footer_button_disabled_alpha"

    move-object/from16 v31, v4

    const/4 v4, 0x7

    invoke-direct {v7, v13, v14, v15, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lh7/a;->I:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v13, "CONFIG_FOOTER_BUTTON_DISABLED_BG_COLOR"

    const/16 v14, 0x1b

    const-string v15, "setup_compat_footer_button_disabled_bg_color"

    move-object/from16 v32, v7

    const/4 v7, 0x3

    invoke-direct {v4, v13, v14, v15, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->J:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_FOOTER_PRIMARY_BUTTON_DISABLED_TEXT_COLOR"

    const/16 v15, 0x1c

    move-object/from16 v33, v4

    const-string v4, "setup_compat_primary_button_disabled_text_color"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->K:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_FOOTER_SECONDARY_BUTTON_DISABLED_TEXT_COLOR"

    const/16 v15, 0x1d

    move-object/from16 v34, v13

    const-string v13, "setup_compat_secondary_button_disabled_text_color"

    invoke-direct {v4, v14, v15, v13, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->L:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_FOOTER_PRIMARY_BUTTON_BG_COLOR"

    const/16 v15, 0x1e

    move-object/from16 v35, v4

    const-string v4, "setup_compat_footer_primary_button_bg_color"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->M:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_FOOTER_PRIMARY_BUTTON_TEXT_COLOR"

    const/16 v15, 0x1f

    move-object/from16 v36, v13

    const-string v13, "setup_compat_footer_primary_button_text_color"

    invoke-direct {v4, v14, v15, v13, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->N:Lh7/a;

    new-instance v7, Lh7/a;

    const-string v13, "CONFIG_FOOTER_PRIMARY_BUTTON_MARGIN_START"

    const/16 v14, 0x20

    const-string v15, "setup_compat_footer_primary_button_margin_start"

    move-object/from16 v37, v4

    const/4 v4, 0x6

    invoke-direct {v7, v13, v14, v15, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lh7/a;->O:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v13, "CONFIG_FOOTER_SECONDARY_BUTTON_BG_COLOR"

    const/16 v14, 0x21

    const-string v15, "setup_compat_footer_secondary_button_bg_color"

    move-object/from16 v38, v7

    const/4 v7, 0x3

    invoke-direct {v4, v13, v14, v15, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->P:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_FOOTER_SECONDARY_BUTTON_TEXT_COLOR"

    const/16 v15, 0x22

    move-object/from16 v39, v4

    const-string v4, "setup_compat_footer_secondary_button_text_color"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->Q:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v7, "CONFIG_FOOTER_SECONDARY_BUTTON_MARGIN_START"

    const/16 v14, 0x23

    const-string v15, "setup_compat_footer_secondary_button_margin_start"

    move-object/from16 v40, v13

    const/4 v13, 0x6

    invoke-direct {v4, v7, v14, v15, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->R:Lh7/a;

    new-instance v7, Lh7/a;

    const-string v13, "CONFIG_LAYOUT_BACKGROUND_COLOR"

    const/16 v14, 0x24

    const-string v15, "setup_design_layout_bg_color"

    move-object/from16 v41, v4

    const/4 v4, 0x3

    invoke-direct {v7, v13, v14, v15, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lh7/a;->S:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v13, "CONFIG_LAYOUT_MARGIN_START"

    const/16 v14, 0x25

    const-string v15, "setup_design_layout_margin_start"

    move-object/from16 v42, v7

    const/4 v7, 0x6

    invoke-direct {v4, v13, v14, v15, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->T:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_LAYOUT_MARGIN_END"

    const/16 v15, 0x26

    move-object/from16 v43, v4

    const-string v4, "setup_design_layout_margin_end"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->U:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_LAND_MIDDLE_HORIZONTAL_SPACING"

    const/16 v15, 0x27

    move-object/from16 v44, v13

    const-string v13, "setup_design_land_middle_horizontal_spacing"

    invoke-direct {v4, v14, v15, v13, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->V:Lh7/a;

    new-instance v7, Lh7/a;

    const-string v13, "CONFIG_HEADER_TEXT_COLOR"

    const/16 v14, 0x28

    const-string v15, "setup_design_header_text_color"

    move-object/from16 v45, v4

    const/4 v4, 0x3

    invoke-direct {v7, v13, v14, v15, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lh7/a;->W:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v13, "CONFIG_HEADER_TEXT_SIZE"

    const/16 v14, 0x29

    const-string v15, "setup_design_header_text_size"

    move-object/from16 v46, v7

    const/4 v7, 0x6

    invoke-direct {v4, v13, v14, v15, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->X:Lh7/a;

    new-instance v7, Lh7/a;

    const-string v13, "CONFIG_HEADER_FONT_FAMILY"

    const/16 v14, 0x2a

    const-string v15, "setup_design_header_font_family"

    move-object/from16 v47, v4

    const/4 v4, 0x5

    invoke-direct {v7, v13, v14, v15, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lh7/a;->Y:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v13, "CONFIG_HEADER_TEXT_MARGIN_TOP"

    const/16 v14, 0x2b

    const-string v15, "setup_design_header_text_margin_top"

    move-object/from16 v48, v7

    const/4 v7, 0x6

    invoke-direct {v4, v13, v14, v15, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->Z:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_HEADER_TEXT_MARGIN_BOTTOM"

    const/16 v15, 0x2c

    move-object/from16 v49, v4

    const-string v4, "setup_design_header_text_margin_bottom"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->a0:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v7, "CONFIG_LAYOUT_GRAVITY"

    const/16 v14, 0x2d

    const-string v15, "setup_design_layout_gravity"

    move-object/from16 v50, v13

    const/4 v13, 0x5

    invoke-direct {v4, v7, v14, v15, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->b0:Lh7/a;

    new-instance v7, Lh7/a;

    const-string v13, "CONFIG_ICON_MARGIN_TOP"

    const/16 v14, 0x2e

    const-string v15, "setup_design_icon_margin_top"

    move-object/from16 v51, v4

    const/4 v4, 0x6

    invoke-direct {v7, v13, v14, v15, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lh7/a;->c0:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_ICON_SIZE"

    const/16 v15, 0x2f

    move-object/from16 v52, v7

    const-string v7, "setup_design_icon_size"

    invoke-direct {v13, v14, v15, v7, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->d0:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v7, "CONFIG_HEADER_AREA_BACKGROUND_COLOR"

    const/16 v14, 0x30

    const-string v15, "setup_design_header_area_background_color"

    move-object/from16 v53, v13

    const/4 v13, 0x3

    invoke-direct {v4, v7, v14, v15, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->e0:Lh7/a;

    new-instance v7, Lh7/a;

    const-string v13, "CONFIG_HEADER_CONTAINER_MARGIN_BOTTOM"

    const/16 v14, 0x31

    const-string v15, "setup_design_header_container_margin_bottom"

    move-object/from16 v54, v4

    const/4 v4, 0x6

    invoke-direct {v7, v13, v14, v15, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lh7/a;->f0:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v13, "CONFIG_HEADER_AUTO_SIZE_ENABLED"

    const/16 v14, 0x32

    const-string v15, "setup_design_header_auto_size_enabled"

    move-object/from16 v55, v7

    const/4 v7, 0x2

    invoke-direct {v4, v13, v14, v15, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->g0:Lh7/a;

    new-instance v7, Lh7/a;

    const-string v13, "CONFIG_HEADER_AUTO_SIZE_MAX_TEXT_SIZE"

    const/16 v14, 0x33

    const-string v15, "setup_design_header_auto_size_max_text_size"

    move-object/from16 v56, v4

    const/4 v4, 0x6

    invoke-direct {v7, v13, v14, v15, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lh7/a;->h0:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_HEADER_AUTO_SIZE_MIN_TEXT_SIZE"

    const/16 v15, 0x34

    move-object/from16 v57, v7

    const-string v7, "setup_design_header_auto_size_min_text_size"

    invoke-direct {v13, v14, v15, v7, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->i0:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v7, "CONFIG_HEADER_AUTO_SIZE_MAX_LINE_OF_MAX_SIZE"

    const/16 v14, 0x35

    const-string v15, "setup_design_header_auto_size_max_line_of_max_size"

    move-object/from16 v58, v13

    const/4 v13, 0x1

    invoke-direct {v4, v7, v14, v15, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->j0:Lh7/a;

    new-instance v7, Lh7/a;

    const-string v13, "CONFIG_HEADER_AUTO_SIZE_LINE_SPACING_EXTRA"

    const/16 v14, 0x36

    const-string v15, "setup_design_header_auto_size_line_spacing_extra"

    move-object/from16 v59, v4

    const/4 v4, 0x6

    invoke-direct {v7, v13, v14, v15, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lh7/a;->k0:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_DESCRIPTION_TEXT_SIZE"

    const/16 v15, 0x37

    move-object/from16 v60, v7

    const-string v7, "setup_design_description_text_size"

    invoke-direct {v13, v14, v15, v7, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->l0:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v7, "CONFIG_DESCRIPTION_TEXT_COLOR"

    const/16 v14, 0x38

    const-string v15, "setup_design_description_text_color"

    move-object/from16 v61, v13

    const/4 v13, 0x3

    invoke-direct {v4, v7, v14, v15, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->m0:Lh7/a;

    new-instance v7, Lh7/a;

    const-string v14, "CONFIG_DESCRIPTION_LINK_TEXT_COLOR"

    const/16 v15, 0x39

    move-object/from16 v62, v4

    const-string v4, "setup_design_description_link_text_color"

    invoke-direct {v7, v14, v15, v4, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lh7/a;->n0:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v13, "CONFIG_DESCRIPTION_FONT_FAMILY"

    const/16 v14, 0x3a

    const-string v15, "setup_design_description_font_family"

    move-object/from16 v63, v7

    const/4 v7, 0x5

    invoke-direct {v4, v13, v14, v15, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->o0:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_DESCRIPTION_LINK_FONT_FAMILY"

    const/16 v15, 0x3b

    move-object/from16 v64, v4

    const-string v4, "setup_design_description_link_font_family"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->p0:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v7, "CONFIG_DESCRIPTION_TEXT_MARGIN_TOP"

    const/16 v14, 0x3c

    const-string v15, "setup_design_description_text_margin_top"

    move-object/from16 v65, v13

    const/4 v13, 0x6

    invoke-direct {v4, v7, v14, v15, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->q0:Lh7/a;

    new-instance v7, Lh7/a;

    const-string v14, "CONFIG_DESCRIPTION_TEXT_MARGIN_BOTTOM"

    const/16 v15, 0x3d

    move-object/from16 v66, v4

    const-string v4, "setup_design_description_text_margin_bottom"

    invoke-direct {v7, v14, v15, v4, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lh7/a;->r0:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_CONTENT_TEXT_SIZE"

    const/16 v15, 0x3e

    move-object/from16 v67, v7

    const-string v7, "setup_design_content_text_size"

    invoke-direct {v4, v14, v15, v7, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v7, Lh7/a;

    const-string v13, "CONFIG_CONTENT_TEXT_COLOR"

    const/16 v14, 0x3f

    const-string v15, "setup_design_content_text_color"

    move-object/from16 v68, v4

    const/4 v4, 0x3

    invoke-direct {v7, v13, v14, v15, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_CONTENT_LINK_TEXT_COLOR"

    const/16 v15, 0x40

    move-object/from16 v69, v7

    const-string v7, "setup_design_content_link_text_color"

    invoke-direct {v13, v14, v15, v7, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v7, "CONFIG_CONTENT_FONT_FAMILY"

    const/16 v14, 0x41

    const-string v15, "setup_design_content_font_family"

    move-object/from16 v70, v13

    const/4 v13, 0x5

    invoke-direct {v4, v7, v14, v15, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v7, Lh7/a;

    const-string v14, "CONFIG_CONTENT_LAYOUT_GRAVITY"

    const/16 v15, 0x42

    move-object/from16 v71, v4

    const-string v4, "setup_design_content_layout_gravity"

    invoke-direct {v7, v14, v15, v4, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v13, "CONFIG_CONTENT_PADDING_TOP"

    const/16 v14, 0x43

    const-string v15, "setup_design_content_padding_top"

    move-object/from16 v72, v7

    const/4 v7, 0x6

    invoke-direct {v4, v13, v14, v15, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->s0:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_CONTENT_INFO_TEXT_SIZE"

    const/16 v15, 0x44

    move-object/from16 v73, v4

    const-string v4, "setup_design_content_info_text_size"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_CONTENT_INFO_FONT_FAMILY"

    const/16 v15, 0x45

    const-string v7, "setup_design_content_info_font_family"

    move-object/from16 v74, v13

    const/4 v13, 0x5

    invoke-direct {v4, v14, v15, v7, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v7, Lh7/a;

    const-string v13, "CONFIG_CONTENT_INFO_LINE_SPACING_EXTRA"

    const/16 v14, 0x46

    const-string v15, "setup_design_content_info_line_spacing_extra"

    move-object/from16 v75, v4

    const/4 v4, 0x6

    invoke-direct {v7, v13, v14, v15, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_CONTENT_INFO_ICON_SIZE"

    const/16 v15, 0x47

    move-object/from16 v76, v7

    const-string v7, "setup_design_content_info_icon_size"

    invoke-direct {v13, v14, v15, v7, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v7, Lh7/a;

    const-string v14, "CONFIG_CONTENT_INFO_ICON_MARGIN_END"

    const/16 v15, 0x48

    move-object/from16 v77, v13

    const-string v13, "setup_design_content_info_icon_margin_end"

    invoke-direct {v7, v14, v15, v13, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_CONTENT_INFO_PADDING_TOP"

    const/16 v15, 0x49

    move-object/from16 v78, v7

    const-string v7, "setup_design_content_info_padding_top"

    invoke-direct {v13, v14, v15, v7, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v7, Lh7/a;

    const-string v14, "CONFIG_CONTENT_INFO_PADDING_BOTTOM"

    const/16 v15, 0x4a

    move-object/from16 v79, v13

    const-string v13, "setup_design_content_info_padding_bottom"

    invoke-direct {v7, v14, v15, v13, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_ITEMS_TITLE_TEXT_SIZE"

    const/16 v15, 0x4b

    move-object/from16 v80, v7

    const-string v7, "setup_design_items_title_text_size"

    invoke-direct {v13, v14, v15, v7, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v7, Lh7/a;

    const-string v14, "CONFIG_ITEMS_SUMMARY_TEXT_SIZE"

    const/16 v15, 0x4c

    move-object/from16 v81, v13

    const-string v13, "setup_design_items_summary_text_size"

    invoke-direct {v7, v14, v15, v13, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_ITEMS_SUMMARY_MARGIN_TOP"

    const/16 v15, 0x4d

    move-object/from16 v82, v7

    const-string v7, "setup_design_items_summary_margin_top"

    invoke-direct {v13, v14, v15, v7, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v7, "CONFIG_ITEMS_TITLE_FONT_FAMILY"

    const/16 v14, 0x4e

    const-string v15, "setup_design_items_title_font_family"

    move-object/from16 v83, v13

    const/4 v13, 0x5

    invoke-direct {v4, v7, v14, v15, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v7, Lh7/a;

    const-string v14, "CONFIG_ITEMS_SUMMARY_FONT_FAMILY"

    const/16 v15, 0x4f

    move-object/from16 v84, v4

    const-string v4, "setup_design_items_summary_font_family"

    invoke-direct {v7, v14, v15, v4, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v13, "CONFIG_ITEMS_PADDING_TOP"

    const/16 v14, 0x50

    const-string v15, "setup_design_items_padding_top"

    move-object/from16 v85, v7

    const/4 v7, 0x6

    invoke-direct {v4, v13, v14, v15, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_ITEMS_PADDING_BOTTOM"

    const/16 v15, 0x51

    move-object/from16 v86, v4

    const-string v4, "setup_design_items_padding_bottom"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_ITEMS_MIN_HEIGHT"

    const/16 v15, 0x52

    move-object/from16 v87, v13

    const-string v13, "setup_design_items_min_height"

    invoke-direct {v4, v14, v15, v13, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_ITEMS_DIVIDER_SHOWN"

    const/16 v15, 0x53

    const-string v7, "setup_design_items_divider_shown"

    move-object/from16 v88, v4

    const/4 v4, 0x2

    invoke-direct {v13, v14, v15, v7, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v7, "CONFIG_CARD_VIEW_INTRINSIC_WIDTH"

    const/16 v14, 0x54

    const-string v15, "setup_design_card_view_intrinsic_width"

    move-object/from16 v89, v13

    const/4 v13, 0x6

    invoke-direct {v4, v7, v14, v15, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->t0:Lh7/a;

    new-instance v7, Lh7/a;

    const-string v14, "CONFIG_CARD_VIEW_INTRINSIC_HEIGHT"

    const/16 v15, 0x55

    move-object/from16 v90, v4

    const-string v4, "setup_design_card_view_intrinsic_height"

    invoke-direct {v7, v14, v15, v4, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lh7/a;->u0:Lh7/a;

    new-instance v4, Lh7/a;

    const/16 v13, 0x56

    const-string v14, "progress_illustration_custom_default"

    const-string v15, "CONFIG_PROGRESS_ILLUSTRATION_DEFAULT"

    move-object/from16 v91, v7

    const/16 v7, 0x8

    invoke-direct {v4, v15, v13, v14, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->v0:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_PROGRESS_ILLUSTRATION_ACCOUNT"

    const/16 v15, 0x57

    move-object/from16 v92, v4

    const-string v4, "progress_illustration_custom_account"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->w0:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_PROGRESS_ILLUSTRATION_CONNECTION"

    const/16 v15, 0x58

    move-object/from16 v93, v13

    const-string v13, "progress_illustration_custom_connection"

    invoke-direct {v4, v14, v15, v13, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->x0:Lh7/a;

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_PROGRESS_ILLUSTRATION_UPDATE"

    const/16 v15, 0x59

    move-object/from16 v94, v4

    const-string v4, "progress_illustration_custom_update"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lh7/a;->y0:Lh7/a;

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_PROGRESS_ILLUSTRATION_FINAL_HOLD"

    const/16 v15, 0x5a

    move-object/from16 v95, v13

    const-string v13, "final_hold_custom_illustration"

    invoke-direct {v4, v14, v15, v13, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_PROGRESS_ILLUSTRATION_DISPLAY_MINIMUM_MS"

    const/16 v15, 0x5b

    const-string v7, "progress_illustration_display_minimum_ms"

    move-object/from16 v96, v4

    const/4 v4, 0x1

    invoke-direct {v13, v14, v15, v7, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v7, "CONFIG_LOADING_LOTTIE_DEFAULT"

    const/16 v14, 0x5c

    const-string v15, "loading_animation_custom_default"

    move-object/from16 v97, v13

    const/16 v13, 0x8

    invoke-direct {v4, v7, v14, v15, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v7, Lh7/a;

    const-string v14, "CONFIG_LOADING_LOTTIE_ACCOUNT"

    const/16 v15, 0x5d

    move-object/from16 v98, v4

    const-string v4, "loading_animation_custom_account"

    invoke-direct {v7, v14, v15, v4, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_LOADING_LOTTIE_CONNECTION"

    const/16 v15, 0x5e

    move-object/from16 v99, v7

    const-string v7, "loading_animation_custom_connection"

    invoke-direct {v4, v14, v15, v7, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v7, Lh7/a;

    const-string v14, "CONFIG_LOADING_LOTTIE_UPDATE"

    const/16 v15, 0x5f

    move-object/from16 v100, v4

    const-string v4, "loading_animation_custom_update"

    invoke-direct {v7, v14, v15, v4, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_LOADING_LOTTIE_FINAL_HOLD"

    const/16 v15, 0x60

    move-object/from16 v101, v7

    const-string v7, "loading_animation_custom_final_hold"

    invoke-direct {v4, v14, v15, v7, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v7, Lh7/a;

    const-string v13, "CONFIG_TRANSITION_TYPE"

    const/16 v14, 0x61

    const-string v15, "setup_design_transition_type"

    move-object/from16 v102, v4

    const/4 v4, 0x1

    invoke-direct {v7, v13, v14, v15, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const/16 v13, 0x62

    const-string v14, "loading_light_theme_customization_default"

    const-string v15, "CONFIG_LOTTIE_LIGHT_THEME_CUSTOMIZATION_DEFAULT"

    move-object/from16 v103, v7

    const/16 v7, 0x9

    invoke-direct {v4, v15, v13, v14, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_LOTTIE_LIGHT_THEME_CUSTOMIZATION_ACCOUNT"

    const/16 v15, 0x63

    move-object/from16 v104, v4

    const-string v4, "loading_light_theme_customization_account"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_LOTTIE_LIGHT_THEME_CUSTOMIZATION_CONNECTION"

    const/16 v15, 0x64

    move-object/from16 v105, v13

    const-string v13, "loading_light_theme_customization_connection"

    invoke-direct {v4, v14, v15, v13, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_LOTTIE_LIGHT_THEME_CUSTOMIZATION_UPDATE"

    const/16 v15, 0x65

    move-object/from16 v106, v4

    const-string v4, "loading_light_theme_customization_update"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_LOTTIE_LIGHT_THEME_CUSTOMIZATION_FINAL_HOLD"

    const/16 v15, 0x66

    move-object/from16 v107, v13

    const-string v13, "loading_light_theme_customization_final_hold"

    invoke-direct {v4, v14, v15, v13, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_LOTTIE_DARK_THEME_CUSTOMIZATION_DEFAULT"

    const/16 v15, 0x67

    move-object/from16 v108, v4

    const-string v4, "loading_dark_theme_customization_default"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_LOTTIE_DARK_THEME_CUSTOMIZATION_ACCOUNT"

    const/16 v15, 0x68

    move-object/from16 v109, v13

    const-string v13, "loading_dark_theme_customization_account"

    invoke-direct {v4, v14, v15, v13, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_LOTTIE_DARK_THEME_CUSTOMIZATION_CONNECTION"

    const/16 v15, 0x69

    move-object/from16 v110, v4

    const-string v4, "loading_dark_theme_customization_connection"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_LOTTIE_DARK_THEME_CUSTOMIZATION_UPDATE"

    const/16 v15, 0x6a

    move-object/from16 v111, v13

    const-string v13, "loading_dark_theme_customization_update"

    invoke-direct {v4, v14, v15, v13, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_LOTTIE_DARK_THEME_CUSTOMIZATION_FINAL_HOLD"

    const/16 v15, 0x6b

    move-object/from16 v112, v4

    const-string v4, "loading_dark_theme_customization_final_hold"

    invoke-direct {v13, v14, v15, v4, v7}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v7, "CONFIG_LOADING_LAYOUT_PADDING_TOP"

    const/16 v14, 0x6c

    const-string v15, "loading_layout_content_padding_top"

    move-object/from16 v113, v13

    const/4 v13, 0x6

    invoke-direct {v4, v7, v14, v15, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v7, Lh7/a;

    const-string v14, "CONFIG_LOADING_LAYOUT_PADDING_START"

    const/16 v15, 0x6d

    move-object/from16 v114, v4

    const-string v4, "loading_layout_content_padding_start"

    invoke-direct {v7, v14, v15, v4, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_LOADING_LAYOUT_PADDING_END"

    const/16 v15, 0x6e

    move-object/from16 v115, v7

    const-string v7, "loading_layout_content_padding_end"

    invoke-direct {v4, v14, v15, v7, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v7, Lh7/a;

    const-string v14, "CONFIG_LOADING_LAYOUT_PADDING_BOTTOM"

    const/16 v15, 0x6f

    move-object/from16 v116, v4

    const-string v4, "loading_layout_content_padding_bottom"

    invoke-direct {v7, v14, v15, v4, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v14, "CONFIG_LOADING_LAYOUT_HEADER_HEIGHT"

    const/16 v15, 0x70

    move-object/from16 v117, v7

    const-string v7, "loading_layout_header_height"

    invoke-direct {v4, v14, v15, v7, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v7, Lh7/a;

    const-string v13, "CONFIG_LOADING_LAYOUT_FULL_SCREEN_ILLUSTRATION_ENABLED"

    const/16 v14, 0x71

    const-string v15, "loading_layout_full_screen_illustration_enabled"

    move-object/from16 v118, v4

    const/4 v4, 0x2

    invoke-direct {v7, v13, v14, v15, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v13, Lh7/a;

    const-string v14, "CONFIG_LOADING_LAYOUT_WAIT_FOR_ANIMATION_FINISHED"

    const/16 v15, 0x72

    move-object/from16 v119, v7

    const-string v7, "loading_layout_wait_for_animation_finished"

    invoke-direct {v13, v14, v15, v7, v4}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    new-instance v4, Lh7/a;

    const-string v7, "CONFIG_PROGRESS_BAR_MARGIN_TOP"

    const/16 v14, 0x73

    const-string v15, "setup_design_progress_bar_margin_top"

    move-object/from16 v120, v13

    const/4 v13, 0x6

    invoke-direct {v4, v7, v14, v15, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lh7/a;->z0:Lh7/a;

    new-instance v7, Lh7/a;

    const-string v14, "CONFIG_PROGRESS_BAR_MARGIN_BOTTOM"

    const/16 v15, 0x74

    move-object/from16 v16, v4

    const-string v4, "setup_design_progress_bar_margin_bottom"

    invoke-direct {v7, v14, v15, v4, v13}, Lh7/a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lh7/a;->A0:Lh7/a;

    const/16 v4, 0x75

    new-array v4, v4, [Lh7/a;

    const/4 v14, 0x0

    aput-object v0, v4, v14

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v2, v4, v0

    const/4 v0, 0x3

    aput-object v5, v4, v0

    const/4 v0, 0x4

    aput-object v8, v4, v0

    const/4 v0, 0x5

    aput-object v10, v4, v0

    aput-object v11, v4, v13

    const/4 v0, 0x7

    aput-object v12, v4, v0

    const/16 v0, 0x8

    aput-object v9, v4, v0

    const/16 v0, 0x9

    aput-object v3, v4, v0

    const/16 v0, 0xa

    aput-object v6, v4, v0

    const/16 v0, 0xb

    aput-object v17, v4, v0

    const/16 v0, 0xc

    aput-object v18, v4, v0

    const/16 v0, 0xd

    aput-object v19, v4, v0

    const/16 v0, 0xe

    aput-object v20, v4, v0

    const/16 v0, 0xf

    aput-object v21, v4, v0

    const/16 v0, 0x10

    aput-object v22, v4, v0

    const/16 v0, 0x11

    aput-object v23, v4, v0

    const/16 v0, 0x12

    aput-object v24, v4, v0

    const/16 v0, 0x13

    aput-object v25, v4, v0

    const/16 v0, 0x14

    aput-object v26, v4, v0

    const/16 v0, 0x15

    aput-object v27, v4, v0

    const/16 v0, 0x16

    aput-object v28, v4, v0

    const/16 v0, 0x17

    aput-object v29, v4, v0

    const/16 v0, 0x18

    aput-object v30, v4, v0

    const/16 v0, 0x19

    aput-object v31, v4, v0

    const/16 v0, 0x1a

    aput-object v32, v4, v0

    const/16 v0, 0x1b

    aput-object v33, v4, v0

    const/16 v0, 0x1c

    aput-object v34, v4, v0

    const/16 v0, 0x1d

    aput-object v35, v4, v0

    const/16 v0, 0x1e

    aput-object v36, v4, v0

    const/16 v0, 0x1f

    aput-object v37, v4, v0

    const/16 v0, 0x20

    aput-object v38, v4, v0

    const/16 v0, 0x21

    aput-object v39, v4, v0

    const/16 v0, 0x22

    aput-object v40, v4, v0

    const/16 v0, 0x23

    aput-object v41, v4, v0

    const/16 v0, 0x24

    aput-object v42, v4, v0

    const/16 v0, 0x25

    aput-object v43, v4, v0

    const/16 v0, 0x26

    aput-object v44, v4, v0

    const/16 v0, 0x27

    aput-object v45, v4, v0

    const/16 v0, 0x28

    aput-object v46, v4, v0

    const/16 v0, 0x29

    aput-object v47, v4, v0

    const/16 v0, 0x2a

    aput-object v48, v4, v0

    const/16 v0, 0x2b

    aput-object v49, v4, v0

    const/16 v0, 0x2c

    aput-object v50, v4, v0

    const/16 v0, 0x2d

    aput-object v51, v4, v0

    const/16 v0, 0x2e

    aput-object v52, v4, v0

    const/16 v0, 0x2f

    aput-object v53, v4, v0

    const/16 v0, 0x30

    aput-object v54, v4, v0

    const/16 v0, 0x31

    aput-object v55, v4, v0

    const/16 v0, 0x32

    aput-object v56, v4, v0

    const/16 v0, 0x33

    aput-object v57, v4, v0

    const/16 v0, 0x34

    aput-object v58, v4, v0

    const/16 v0, 0x35

    aput-object v59, v4, v0

    const/16 v0, 0x36

    aput-object v60, v4, v0

    const/16 v0, 0x37

    aput-object v61, v4, v0

    const/16 v0, 0x38

    aput-object v62, v4, v0

    const/16 v0, 0x39

    aput-object v63, v4, v0

    const/16 v0, 0x3a

    aput-object v64, v4, v0

    const/16 v0, 0x3b

    aput-object v65, v4, v0

    const/16 v0, 0x3c

    aput-object v66, v4, v0

    const/16 v0, 0x3d

    aput-object v67, v4, v0

    const/16 v0, 0x3e

    aput-object v68, v4, v0

    const/16 v0, 0x3f

    aput-object v69, v4, v0

    const/16 v0, 0x40

    aput-object v70, v4, v0

    const/16 v0, 0x41

    aput-object v71, v4, v0

    const/16 v0, 0x42

    aput-object v72, v4, v0

    const/16 v0, 0x43

    aput-object v73, v4, v0

    const/16 v0, 0x44

    aput-object v74, v4, v0

    const/16 v0, 0x45

    aput-object v75, v4, v0

    const/16 v0, 0x46

    aput-object v76, v4, v0

    const/16 v0, 0x47

    aput-object v77, v4, v0

    const/16 v0, 0x48

    aput-object v78, v4, v0

    const/16 v0, 0x49

    aput-object v79, v4, v0

    const/16 v0, 0x4a

    aput-object v80, v4, v0

    const/16 v0, 0x4b

    aput-object v81, v4, v0

    const/16 v0, 0x4c

    aput-object v82, v4, v0

    const/16 v0, 0x4d

    aput-object v83, v4, v0

    const/16 v0, 0x4e

    aput-object v84, v4, v0

    const/16 v0, 0x4f

    aput-object v85, v4, v0

    const/16 v0, 0x50

    aput-object v86, v4, v0

    const/16 v0, 0x51

    aput-object v87, v4, v0

    const/16 v0, 0x52

    aput-object v88, v4, v0

    const/16 v0, 0x53

    aput-object v89, v4, v0

    const/16 v0, 0x54

    aput-object v90, v4, v0

    const/16 v0, 0x55

    aput-object v91, v4, v0

    const/16 v0, 0x56

    aput-object v92, v4, v0

    const/16 v0, 0x57

    aput-object v93, v4, v0

    const/16 v0, 0x58

    aput-object v94, v4, v0

    const/16 v0, 0x59

    aput-object v95, v4, v0

    const/16 v0, 0x5a

    aput-object v96, v4, v0

    const/16 v0, 0x5b

    aput-object v97, v4, v0

    const/16 v0, 0x5c

    aput-object v98, v4, v0

    const/16 v0, 0x5d

    aput-object v99, v4, v0

    const/16 v0, 0x5e

    aput-object v100, v4, v0

    const/16 v0, 0x5f

    aput-object v101, v4, v0

    const/16 v0, 0x60

    aput-object v102, v4, v0

    const/16 v0, 0x61

    aput-object v103, v4, v0

    const/16 v0, 0x62

    aput-object v104, v4, v0

    const/16 v0, 0x63

    aput-object v105, v4, v0

    const/16 v0, 0x64

    aput-object v106, v4, v0

    const/16 v0, 0x65

    aput-object v107, v4, v0

    const/16 v0, 0x66

    aput-object v108, v4, v0

    const/16 v0, 0x67

    aput-object v109, v4, v0

    const/16 v0, 0x68

    aput-object v110, v4, v0

    const/16 v0, 0x69

    aput-object v111, v4, v0

    const/16 v0, 0x6a

    aput-object v112, v4, v0

    const/16 v0, 0x6b

    aput-object v113, v4, v0

    const/16 v0, 0x6c

    aput-object v114, v4, v0

    const/16 v0, 0x6d

    aput-object v115, v4, v0

    const/16 v0, 0x6e

    aput-object v116, v4, v0

    const/16 v0, 0x6f

    aput-object v117, v4, v0

    const/16 v0, 0x70

    aput-object v118, v4, v0

    const/16 v0, 0x71

    aput-object v119, v4, v0

    const/16 v0, 0x72

    aput-object v120, v4, v0

    const/16 v0, 0x73

    aput-object v16, v4, v0

    const/16 v0, 0x74

    aput-object v7, v4, v0

    sput-object v4, Lh7/a;->B0:[Lh7/a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lh7/a;->e:Ljava/lang/String;

    iput p4, p0, Lh7/a;->h:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lh7/a;
    .locals 1

    const-class v0, Lh7/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lh7/a;

    return-object p0
.end method

.method public static values()[Lh7/a;
    .locals 1

    sget-object v0, Lh7/a;->B0:[Lh7/a;

    invoke-virtual {v0}, [Lh7/a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lh7/a;

    return-object v0
.end method
