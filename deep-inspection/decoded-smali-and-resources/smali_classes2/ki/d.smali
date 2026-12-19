.class public abstract Lki/d;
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


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    const-string v2, "SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_FOLDABLE_TYPE_FOLD"

    invoke-static {v2}, Lhi/a;->q(Ljava/lang/String;)Z

    invoke-static {}, Lhi/a;->m()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "bloom"

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    sput-boolean v2, Lki/d;->a:Z

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v4

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v3

    :goto_1
    sput-boolean v0, Lki/d;->b:Z

    sput-boolean v1, Lki/d;->c:Z

    const-string v0, "SEC_FLOATING_FEATURE_SETTINGS_SUPPORT_S_PEN_HOVERING_N_DETACHMENT"

    invoke-static {v0}, Lhi/a;->q(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lki/d;->d:Z

    invoke-static {}, Lhi/a;->N()I

    move-result v0

    const v2, 0x222e0

    if-le v0, v2, :cond_2

    move v0, v3

    goto :goto_2

    :cond_2
    move v0, v4

    :goto_2
    sput-boolean v0, Lki/d;->e:Z

    invoke-static {}, Lhi/a;->F()I

    move-result v0

    rem-int/lit8 v0, v0, 0xa

    const/4 v2, 0x3

    if-ne v0, v2, :cond_3

    move v0, v3

    goto :goto_3

    :cond_3
    move v0, v4

    :goto_3
    sput-boolean v0, Lki/d;->f:Z

    const-string v0, "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_3D_SURFACE_TRANSITION_FLAG"

    invoke-static {v0}, Lhi/a;->q(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lki/d;->g:Z

    if-nez v0, :cond_4

    const-string v0, "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_CAPTURED_BLUR"

    invoke-static {v0}, Lhi/a;->q(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    move v4, v3

    :cond_4
    sput-boolean v4, Lki/d;->h:Z

    sput-boolean v1, Lki/d;->i:Z

    return-void
.end method
