.class public abstract Lxj/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Z

.field public static final b:Z

.field public static final c:Z

.field public static final d:Z

.field public static final e:Z

.field public static final f:Z

.field public static final g:Z

.field public static final h:Z

.field public static final i:Z

.field public static final j:Z

.field public static final k:Z

.field public static final l:Z

.field public static final m:Z

.field public static final n:Z

.field public static final o:Z

.field public static final p:Z

.field public static final q:Z

.field public static final r:F

.field public static final s:Z

.field public static final t:Z

.field public static final u:Z

.field public static final v:Z

.field public static final w:Z

.field public static final x:Z

.field public static final y:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 10

    const-string v0, "US"

    invoke-static {}, Lxj/b;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lxj/a;->c:Z

    const-string v0, "SEC_FLOATING_FEATURE_COMMON_SUPPORT_DISABLED_MENU_K05"

    invoke-static {v0}, Lhi/a;->r(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lxj/a;->d:Z

    const-string v0, "SEC_FLOATING_FEATURE_SYSTEMUI_SUPPORT_BRIEF_NOTIFICATION"

    invoke-static {v0}, Lhi/a;->r(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lxj/a;->f:Z

    const-string v0, "SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_FOLDABLE_TYPE_FLIP"

    invoke-static {v0}, Lhi/a;->r(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lxj/a;->p:Z

    const-string v1, "SEC_FLOATING_FEATURE_AUDIO_SUPPORT_DC_MOTOR_HAPTIC_FEEDBACK"

    invoke-static {v1}, Lhi/a;->r(Ljava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lxj/a;->v:Z

    const-string v1, "CHINA"

    invoke-static {}, Lxj/b;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lxj/a;->b:Z

    const-string v1, "USA"

    invoke-static {}, Lxj/b;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    const-string v1, "SEC_FLOATING_FEATURE_COMMON_CONFIG_EDGE"

    invoke-static {v1}, Lhi/a;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    const-string v5, "phonecolor"

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    sput-boolean v2, Lxj/a;->e:Z

    invoke-static {v1}, Lhi/a;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    move v2, v4

    goto :goto_2

    :cond_2
    :goto_1
    move v2, v3

    :goto_2
    sput-boolean v2, Lxj/a;->h:Z

    invoke-static {v1}, Lhi/a;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    const-string v5, "WINNER"

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    move v2, v3

    goto :goto_3

    :cond_3
    move v2, v4

    :goto_3
    sput-boolean v2, Lxj/a;->k:Z

    invoke-static {v1}, Lhi/a;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    const-string v5, "TOP"

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    move v2, v3

    goto :goto_4

    :cond_4
    move v2, v4

    :goto_4
    sput-boolean v2, Lxj/a;->l:Z

    invoke-static {v1}, Lhi/a;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    const-string v5, "q2"

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    move v2, v3

    goto :goto_5

    :cond_5
    move v2, v4

    :goto_5
    sput-boolean v2, Lxj/a;->m:Z

    const-string v2, "SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_FOLDABLE_TYPE_FOLD"

    invoke-static {v2}, Lhi/a;->r(Ljava/lang/String;)Z

    move-result v2

    sput-boolean v2, Lxj/a;->o:Z

    const-string v5, "ro.build.characteristics"

    invoke-static {v5}, Lhi/a;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "tablet"

    if-eqz v6, :cond_6

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_6

    move v6, v3

    goto :goto_6

    :cond_6
    move v6, v4

    :goto_6
    sput-boolean v6, Lxj/a;->u:Z

    if-nez v6, :cond_8

    if-eqz v2, :cond_7

    goto :goto_7

    :cond_7
    move v2, v4

    goto :goto_8

    :cond_8
    :goto_7
    move v2, v3

    :goto_8
    sput-boolean v2, Lxj/a;->j:Z

    const-string v2, "ro.product.vendor.device"

    invoke-static {v2}, Lhi/a;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v6, "bloom"

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    goto :goto_9

    :cond_9
    move v2, v4

    :goto_9
    sput-boolean v2, Lxj/a;->n:Z

    if-eqz v0, :cond_a

    if-nez v2, :cond_a

    move v0, v3

    goto :goto_a

    :cond_a
    move v0, v4

    :goto_a
    sput-boolean v0, Lxj/a;->q:Z

    invoke-static {v1}, Lhi/a;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5}, Lhi/a;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_b

    invoke-virtual {v2, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_b

    move v2, v3

    goto :goto_b

    :cond_b
    move v2, v4

    :goto_b
    if-eqz v2, :cond_c

    const v2, 0x3f883127    # 1.064f

    goto :goto_c

    :cond_c
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_c
    if-eqz v0, :cond_10

    const-string v5, "devicescale"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_d

    goto :goto_e

    :cond_d
    const-string v6, ","

    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v6, v0

    move v7, v4

    :goto_d
    if-ge v7, v6, :cond_10

    aget-object v8, v0, v7

    invoke-virtual {v8, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_e

    add-int/lit8 v7, v7, 0x1

    goto :goto_d

    :cond_e
    const-string v0, ":"

    invoke-virtual {v8, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v5, v0

    const/4 v6, 0x2

    if-ge v5, v6, :cond_f

    goto :goto_e

    :cond_f
    :try_start_0
    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_e

    :catch_0
    move-exception v0

    const-string v5, "Edge.Feature"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    :goto_e
    sput v2, Lxj/a;->r:F

    invoke-static {v1}, Lhi/a;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "SEC_FLOATING_FEATURE_COMMON_CONFIG_SEP_CATEGORY"

    invoke-static {v2}, Lhi/a;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_11

    const-string v5, "off"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    :cond_11
    if-eqz v2, :cond_13

    const-string v0, "sep_lite"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    :cond_12
    move v0, v3

    goto :goto_f

    :cond_13
    move v0, v4

    :goto_f
    sput-boolean v0, Lxj/a;->s:Z

    const-string v0, "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_3D_SURFACE_TRANSITION_FLAG"

    invoke-static {v0}, Lhi/a;->r(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lxj/a;->g:Z

    if-nez v0, :cond_14

    const-string v0, "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_CAPTURED_BLUR"

    invoke-static {v0}, Lhi/a;->r(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    move v0, v3

    goto :goto_10

    :cond_14
    move v0, v4

    :goto_10
    sput-boolean v0, Lxj/a;->t:Z

    invoke-static {v1}, Lhi/a;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_15

    const-string v2, "landscape"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    move v0, v3

    goto :goto_11

    :cond_15
    move v0, v4

    :goto_11
    if-nez v0, :cond_17

    sget-boolean v0, Lxj/a;->j:Z

    if-eqz v0, :cond_16

    goto :goto_12

    :cond_16
    move v0, v4

    goto :goto_13

    :cond_17
    :goto_12
    move v0, v3

    :goto_13
    sput-boolean v0, Lxj/a;->i:Z

    invoke-static {v1}, Lhi/a;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_18

    const-string v2, "search"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_18

    move v0, v3

    goto :goto_14

    :cond_18
    move v0, v4

    :goto_14
    if-eqz v0, :cond_19

    sget-boolean v0, Lxj/a;->j:Z

    if-nez v0, :cond_19

    move v0, v3

    goto :goto_15

    :cond_19
    move v0, v4

    :goto_15
    sput-boolean v0, Lxj/a;->a:Z

    invoke-static {v1}, Lhi/a;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1a

    const-string v1, "avoidNotch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1a

    move v0, v3

    goto :goto_16

    :cond_1a
    move v0, v4

    :goto_16
    sput-boolean v0, Lxj/a;->w:Z

    invoke-static {}, Lhi/a;->P0()Z

    move-result v0

    sput-boolean v0, Lxj/a;->x:Z

    invoke-static {}, Lk9/c;->R()Ldk/a;

    move-result-object v0

    iget v1, v0, Ldk/a;->e:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1b

    const-string v1, "SEC_CUJ_EDGE_OPEN_PANEL"

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->getIntStaticValue(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Ldk/a;->e:I

    :cond_1b
    iget v0, v0, Ldk/a;->e:I

    if-eq v0, v2, :cond_1c

    goto :goto_17

    :cond_1c
    move v3, v4

    :goto_17
    sput-boolean v3, Lxj/a;->y:Z

    return-void
.end method

.method public static a()Z
    .locals 2

    const-string v0, "SEC_FLOATING_FEATURE_COMMON_CONFIG_EDGE"

    invoke-static {v0}, Lhi/a;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "handler_long_press_off"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
