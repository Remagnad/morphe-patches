.class public final Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# instance fields
.field public e:Lud/a;

.field public h:Lcom/honeyspace/ui/common/tips/TaskbarTips;

.field public i:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

.field public j:Lcom/honeyspace/ui/common/util/VibratorUtil;

.field public k:Lxd/m;

.field public l:Ltd/b;

.field public final m:Ljava/util/LinkedHashMap;

.field public n:Z

.field public o:I

.field public p:Z

.field public final q:Ljava/util/ArrayList;

.field public final r:Ljava/util/List;

.field public final s:Z

.field public final t:F

.field public final u:F

.field public final v:F

.field public final w:F

.field public x:[Z

.field public y:I

.field public z:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->m:Ljava/util/LinkedHashMap;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->n:Z

    const/4 p2, -0x1

    iput p2, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->o:I

    const/4 p2, 0x4

    new-array v0, p2, [Ljava/lang/Integer;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v3, 0x40

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x3

    aput-object v3, v0, v4

    invoke-static {v0}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->q:Ljava/util/ArrayList;

    const/4 v0, 0x5

    new-array v3, v0, [Ljava/lang/Integer;

    const/16 v5, 0x80

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v2

    const/16 v2, 0x100

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, p1

    const/16 p1, 0x200

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v1

    const/16 p1, 0x400

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v4

    const/16 p1, 0x800

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, p2

    invoke-static {v3}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->r:Ljava/util/List;

    invoke-static {}, Lcom/samsung/android/feature/SemFloatingFeature;->getInstance()Lcom/samsung/android/feature/SemFloatingFeature;

    move-result-object p1

    const-string p2, "SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_NAVIGATION_BAR_THEME"

    invoke-virtual {p1, p2}, Lcom/samsung/android/feature/SemFloatingFeature;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "getInstance()\n        .g\u2026IG_NAVIGATION_BAR_THEME\")"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "SupportHardKeyNavigationBar"

    invoke-static {p1, p2}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->s:Z

    const p1, 0x3f5642c8

    iput p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->t:F

    const p1, 0x3f2ebf72

    iput p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->u:F

    const p1, 0x3e4ccccd    # 0.2f

    iput p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->v:F

    const/high16 p1, 0x3e000000    # 0.125f

    iput p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->w:F

    new-array p1, v0, [Z

    fill-array-data p1, :array_0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->x:[Z

    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public static final g(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;I)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v10, p1

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->m:Ljava/util/LinkedHashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    const v4, 0x7f0d0096

    const/4 v11, 0x0

    invoke-virtual {v3, v4, v0, v11}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarKeyButtonView"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->m:Ljava/util/LinkedHashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v12, :cond_10

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->l:Ltd/b;

    const/4 v2, 0x0

    if-eqz v1, :cond_f

    const/16 v13, 0x40

    const/4 v14, 0x4

    const/4 v15, 0x2

    const/4 v9, 0x1

    if-eq v10, v9, :cond_3

    if-eq v10, v15, :cond_2

    if-eq v10, v14, :cond_1

    if-eq v10, v13, :cond_0

    move-object v3, v2

    goto :goto_1

    :cond_0
    const-string v3, "TYPE_BACK_ALT"

    invoke-virtual {v1, v3}, Ltd/b;->a(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :goto_0

    :cond_1
    const-string v3, "TYPE_RECENT"

    invoke-virtual {v1, v3}, Ltd/b;->a(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :goto_0

    :cond_2
    const-string v3, "TYPE_HOME"

    invoke-virtual {v1, v3}, Ltd/b;->a(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :goto_0

    :cond_3
    const-string v3, "TYPE_BACK"

    invoke-virtual {v1, v3}, Ltd/b;->a(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :goto_0
    move-object v3, v1

    :goto_1
    if-eq v10, v9, :cond_6

    if-eq v10, v15, :cond_5

    if-eq v10, v14, :cond_4

    if-eq v10, v13, :cond_6

    move v4, v11

    goto :goto_3

    :cond_4
    const/16 v1, 0xbb

    goto :goto_2

    :cond_5
    const/4 v1, 0x3

    :goto_2
    move v4, v1

    goto :goto_3

    :cond_6
    move v4, v14

    :goto_3
    const/4 v5, 0x0

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->h:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    if-eqz v6, :cond_e

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->i:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    if-eqz v7, :cond_d

    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->j:Lcom/honeyspace/ui/common/util/VibratorUtil;

    if-eqz v8, :cond_c

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->k:Lxd/m;

    if-eqz v1, :cond_b

    move-object/from16 v16, v1

    move-object v1, v12

    move/from16 v2, p1

    move v11, v9

    move-object/from16 v9, v16

    invoke-virtual/range {v1 .. v9}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->b(ILandroid/graphics/drawable/Drawable;IILcom/honeyspace/ui/common/tips/TaskbarTips;Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Lcom/honeyspace/ui/common/util/VibratorUtil;Lxd/m;)V

    invoke-virtual {v12, v11}, Landroid/view/View;->setFocusable(I)V

    if-eq v10, v11, :cond_9

    if-eq v10, v15, :cond_8

    if-eq v10, v14, :cond_7

    if-eq v10, v13, :cond_9

    const/4 v1, 0x0

    goto :goto_4

    :cond_7
    const v1, 0x7f130234

    goto :goto_4

    :cond_8
    const v1, 0x7f130232

    goto :goto_4

    :cond_9
    const v1, 0x7f130231

    :goto_4
    if-eqz v1, :cond_a

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v12}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    :cond_a
    const/4 v0, 0x0

    invoke-virtual {v12, v0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->setRipple(Z)V

    goto :goto_5

    :cond_b
    const-string v0, "taskbarNavButtonController"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_c
    const-string v0, "vibratorUtil"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_d
    const-string v0, "taskbarRecentTips"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_e
    const-string v0, "taskbarTips"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_f
    const-string v0, "taskbarIconResourceMapper"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_10
    :goto_5
    return-void
.end method

.method private final setButtonLayoutParams(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;)V
    .locals 8

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->p:Z

    const-string v1, "dataBinding"

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->e:Lud/a;

    if-nez v0, :cond_0

    goto/16 :goto_8

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    instance-of v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_2

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_1

    :cond_2
    move-object v0, v2

    :goto_1
    if-eqz v0, :cond_10

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->e:Lud/a;

    if-eqz p0, :cond_3

    iget-object p0, p0, Lud/a;->v:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    if-eqz p0, :cond_10

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    if-eqz p0, :cond_10

    invoke-virtual {p0}, Lvd/d;->L()I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-virtual {p0}, Lvd/d;->F()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_8

    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->e:Lud/a;

    if-nez v0, :cond_5

    goto/16 :goto_8

    :cond_5
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    goto :goto_2

    :cond_6
    move-object v0, v2

    :goto_2
    instance-of v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_7

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_3

    :cond_7
    move-object v0, v2

    :goto_3
    if-eqz v0, :cond_10

    iget v3, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->y:I

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eq v3, v6, :cond_9

    if-eq v3, v5, :cond_8

    move v7, v4

    goto :goto_4

    :cond_8
    iget v7, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->u:F

    goto :goto_4

    :cond_9
    iget v7, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->t:F

    :goto_4
    if-eq v3, v6, :cond_b

    if-eq v3, v5, :cond_a

    goto :goto_5

    :cond_a
    iget v4, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->w:F

    goto :goto_5

    :cond_b
    iget v4, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->v:F

    :goto_5
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->e:Lud/a;

    if-eqz p0, :cond_f

    iget-object p0, p0, Lud/a;->v:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    if-eqz p0, :cond_e

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    if-eqz v1, :cond_e

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->G:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz p0, :cond_c

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-nez p0, :cond_c

    goto :goto_6

    :cond_c
    const/4 v6, 0x0

    :goto_6
    if-eqz v6, :cond_d

    invoke-virtual {v1}, Lvd/d;->J()I

    move-result p0

    goto :goto_7

    :cond_d
    invoke-virtual {v1}, Lvd/d;->K()I

    move-result p0

    :goto_7
    int-to-float p0, p0

    mul-float/2addr p0, v7

    float-to-int p0, p0

    iput p0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-virtual {v1}, Lvd/d;->I()I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v4

    float-to-int p0, p0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    :cond_e
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_8

    :cond_f
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_10
    :goto_8
    return-void
.end method


# virtual methods
.method public final a(Landroid/content/res/Configuration;)V
    .locals 2

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    iget v0, p1, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    return-void

    :cond_1
    if-eqz p1, :cond_2

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    iput p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->o:I

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->m:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->setButtonLayoutParams(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;)V

    goto :goto_1

    :cond_2
    return-void
.end method

.method public final b(F)V
    .locals 4

    iput p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->z:F

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->m:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v2, v1, Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    check-cast v1, Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;

    goto :goto_1

    :cond_1
    move-object v1, v3

    :goto_1
    if-eqz v1, :cond_2

    invoke-virtual {v1, p1}, Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;->setDarkIntensity(F)V

    :cond_2
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v1, v0, Landroid/graphics/drawable/LayerDrawable;

    if-eqz v1, :cond_3

    move-object v3, v0

    check-cast v3, Landroid/graphics/drawable/LayerDrawable;

    :cond_3
    if-eqz v3, :cond_0

    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p1

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    mul-float/2addr v2, p1

    float-to-int v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    goto :goto_0

    :cond_4
    return-void
.end method

.method public final c()V
    .locals 14

    sget-wide v0, Lzl/b;->h:J

    const-wide/16 v2, 0x80

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const/4 v3, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v6

    :goto_0
    const-wide/16 v7, 0x100

    and-long/2addr v7, v0

    cmp-long v7, v7, v4

    if-eqz v7, :cond_1

    move v7, v3

    goto :goto_1

    :cond_1
    move v7, v6

    :goto_1
    const-wide/32 v8, 0x400000

    and-long/2addr v8, v0

    cmp-long v8, v8, v4

    if-eqz v8, :cond_2

    move v8, v3

    goto :goto_2

    :cond_2
    move v8, v6

    :goto_2
    const-wide/32 v9, 0x40000

    and-long/2addr v9, v0

    cmp-long v9, v9, v4

    if-eqz v9, :cond_3

    move v9, v3

    goto :goto_3

    :cond_3
    move v9, v6

    :goto_3
    iget-object v10, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->m:Ljava/util/LinkedHashMap;

    const/4 v11, 0x4

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v12, :cond_5

    if-eqz v2, :cond_4

    move v13, v11

    goto :goto_4

    :cond_4
    move v13, v6

    :goto_4
    invoke-virtual {v12, v13}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    const/4 v12, 0x2

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v12, :cond_7

    if-eqz v7, :cond_6

    move v13, v11

    goto :goto_5

    :cond_6
    move v13, v6

    :goto_5
    invoke-virtual {v12, v13}, Landroid/view/View;->setVisibility(I)V

    :cond_7
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    const/16 v13, 0x8

    if-eqz v12, :cond_a

    if-nez v8, :cond_9

    if-eqz v9, :cond_8

    goto :goto_6

    :cond_8
    move v8, v6

    goto :goto_7

    :cond_9
    :goto_6
    move v8, v13

    :goto_7
    invoke-virtual {v12, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_a
    const/16 v8, 0x40

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v8, :cond_c

    if-nez v9, :cond_b

    goto :goto_8

    :cond_b
    move v13, v6

    :goto_8
    invoke-virtual {v8, v13}, Landroid/view/View;->setVisibility(I)V

    :cond_c
    iget-object v8, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->r:Ljava/util/List;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_d
    :goto_9
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_10

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v9, :cond_d

    if-nez v2, :cond_f

    if-eqz v7, :cond_e

    goto :goto_a

    :cond_e
    move v12, v6

    goto :goto_b

    :cond_f
    :goto_a
    move v12, v11

    :goto_b
    invoke-virtual {v9, v12}, Landroid/view/View;->setVisibility(I)V

    goto :goto_9

    :cond_10
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->k:Lxd/m;

    if-eqz p0, :cond_12

    const-wide/16 v7, 0x1

    and-long/2addr v0, v7

    cmp-long v0, v0, v4

    if-eqz v0, :cond_11

    goto :goto_c

    :cond_11
    move v3, v6

    :goto_c
    iput-boolean v3, p0, Lxd/m;->h:Z

    return-void

    :cond_12
    const-string p0, "taskbarNavButtonController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final d(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/tips/TaskbarTips;Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Lcom/honeyspace/ui/common/util/VibratorUtil;Lxd/m;Ltd/b;)V
    .locals 1

    const-string v0, "honeyPot"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "vibratorUtil"

    invoke-static {p4, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "taskbarNavButtonController"

    invoke-static {p5, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "taskbarIconResourceMapper"

    invoke-static {p6, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->h:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    iput-object p3, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->i:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    iput-object p4, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->j:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iput-object p5, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->k:Lxd/m;

    iput-object p6, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->l:Ltd/b;

    return-void
.end method

.method public final e(Z)V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->m:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->setGesture(Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final f()V
    .locals 10

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->s:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->n:Z

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->q:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v1}, Lnm/m;->Q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    :goto_0
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->x:[Z

    array-length v2, v0

    const/4 v3, 0x0

    const/16 v4, 0x80

    move v5, v4

    move v4, v3

    :goto_1
    if-ge v3, v2, :cond_8

    aget-boolean v6, v0, v3

    iget-object v7, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->m:Ljava/util/LinkedHashMap;

    if-eqz v6, :cond_3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v6, :cond_2

    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {p0, v6}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->setButtonLayoutParams(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;)V

    :cond_2
    mul-int/lit8 v5, v5, 0x2

    goto :goto_2

    :cond_3
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v4, v6, :cond_7

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    const/16 v8, 0x40

    if-eq v6, v8, :cond_6

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_4

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    invoke-static {p0, v6}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->g(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;I)V

    :cond_4
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v6, :cond_6

    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {p0, v6}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->setButtonLayoutParams(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;)V

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    const/4 v9, 0x1

    if-ne v6, v9, :cond_6

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_5

    invoke-static {p0, v8}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->g(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;I)V

    :cond_5
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v6, :cond_6

    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {p0, v6}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->setButtonLayoutParams(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;)V

    :cond_6
    add-int/lit8 v4, v4, 0x1

    :cond_7
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    :cond_8
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->c()V

    iget v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->z:F

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->b(F)V

    return-void
.end method

.method public final getButtonOrder()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->q:Ljava/util/ArrayList;

    return-object p0
.end method

.method public final getDirection()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->o:I

    return p0
.end method

.method public final getExtraButtonCnt()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->y:I

    return p0
.end method

.method public final getExtraButtonOneGap()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->v:F

    return p0
.end method

.method public final getExtraButtonOneRatio()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->t:F

    return p0
.end method

.method public final getExtraButtonPos()[Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->x:[Z

    return-object p0
.end method

.method public final getExtraButtonTwoGap()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->w:F

    return p0
.end method

.method public final getExtraButtonTwoRatio()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->u:F

    return p0
.end method

.method public final getExtraButtons()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->r:Ljava/util/List;

    return-object p0
.end method

.method public final getHardKeyTablet()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->s:Z

    return p0
.end method

.method public final getLastDarkIntensity()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->z:F

    return p0
.end method

.method public final onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->findBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lud/a;

    if-eqz v0, :cond_0

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->e:Lud/a;

    :cond_0
    return-void
.end method

.method public final setButtonOrderDefault(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->n:Z

    return-void
.end method

.method public final setDirection(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->o:I

    return-void
.end method

.method public final setDocked(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->p:Z

    return-void
.end method

.method public final setDockedTaskbarValue(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->p:Z

    return-void
.end method

.method public final setExtraButtonCnt(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->y:I

    return-void
.end method

.method public final setExtraButtonPos([Z)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->x:[Z

    return-void
.end method

.method public final setGesture(Z)V
    .locals 0

    return-void
.end method

.method public final setGestureHint(Z)V
    .locals 0

    return-void
.end method

.method public final setLastDarkIntensity(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->z:F

    return-void
.end method
