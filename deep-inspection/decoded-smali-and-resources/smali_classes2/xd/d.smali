.class public final Lxd/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public A:Z

.field public B:Z

.field public final e:Landroid/content/Context;

.field public final h:Lkotlinx/coroutines/CoroutineScope;

.field public final i:Ln8/e;

.field public final j:Lud/a;

.field public final k:Landroid/widget/FrameLayout;

.field public final l:Landroid/widget/FrameLayout;

.field public final m:Landroid/widget/FrameLayout;

.field public final n:Ljava/lang/String;

.field public o:Lcom/honeyspace/ui/common/tips/TaskbarTips;

.field public p:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

.field public q:Lcom/honeyspace/ui/common/util/VibratorUtil;

.field public r:Lxd/m;

.field public s:Ltd/b;

.field public t:Lxd/x0;

.field public final u:Lcom/android/systemui/shared/rotation/RotationButtonController;

.field public v:Lxd/i;

.field public w:Lcom/android/systemui/shared/rotation/FloatingRotationButton;

.field public final x:Ljava/util/LinkedHashMap;

.field public y:F

.field public z:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ln8/e;Lud/a;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v10, p2

    move-object/from16 v1, p3

    const-string v3, "context"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "honeyPotScope"

    invoke-static {v10, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "navigationModeSource"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v2, v0, Lxd/d;->e:Landroid/content/Context;

    iput-object v10, v0, Lxd/d;->h:Lkotlinx/coroutines/CoroutineScope;

    iput-object v1, v0, Lxd/d;->i:Ln8/e;

    move-object/from16 v3, p4

    iput-object v3, v0, Lxd/d;->j:Lud/a;

    move-object/from16 v3, p5

    iput-object v3, v0, Lxd/d;->k:Landroid/widget/FrameLayout;

    move-object/from16 v3, p6

    iput-object v3, v0, Lxd/d;->l:Landroid/widget/FrameLayout;

    move-object/from16 v3, p8

    iput-object v3, v0, Lxd/d;->m:Landroid/widget/FrameLayout;

    const-string v3, "NavigationBarContextualLayout"

    iput-object v3, v0, Lxd/d;->n:Ljava/lang/String;

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v3, v0, Lxd/d;->x:Ljava/util/LinkedHashMap;

    const/4 v3, 0x1

    iput-boolean v3, v0, Lxd/d;->z:Z

    iget-object v1, v1, Ln8/e;->m:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    sget-object v4, Lcom/honeyspace/sdk/NaviMode;->THREE_BUTTON:Lcom/honeyspace/sdk/NaviMode;

    if-eq v1, v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    iput-boolean v3, v0, Lxd/d;->B:Z

    new-instance v11, Lcom/android/systemui/shared/rotation/RotationButtonController;

    const v1, 0x7f06068d

    invoke-virtual {v2, v1}, Landroid/content/Context;->getColor(I)I

    move-result v3

    const v1, 0x7f06068c

    invoke-virtual {v2, v1}, Landroid/content/Context;->getColor(I)I

    move-result v4

    const v5, 0x7f08019b

    const v6, 0x7f08019c

    const v7, 0x7f08019d

    const v8, 0x7f08019e

    new-instance v9, Lz4/a;

    const/4 v1, 0x4

    invoke-direct {v9, v1, v0}, Lz4/a;-><init>(ILjava/lang/Object;)V

    move-object v1, v11

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v9}, Lcom/android/systemui/shared/rotation/RotationButtonController;-><init>(Landroid/content/Context;IIIIIILjava/util/function/Supplier;)V

    iput-object v11, v0, Lxd/d;->u:Lcom/android/systemui/shared/rotation/RotationButtonController;

    sget-object v1, Ltd/c;->i:Ltd/c;

    if-nez v1, :cond_1

    new-instance v1, Ltd/c;

    invoke-direct {v1}, Ltd/c;-><init>()V

    sput-object v1, Ltd/c;->i:Ltd/c;

    :cond_1
    move-object v12, v1

    const v13, 0x7f080191

    const v14, 0x7f140213

    const v15, 0x7f140210

    const v16, 0x7f140214

    const v17, 0x7f140211

    const v18, 0x7f140212

    const v19, 0x7f14020f

    invoke-virtual/range {v11 .. v19}, Lcom/android/systemui/shared/rotation/RotationButtonController;->setDependencies(Lcom/android/systemui/navigationbar/store/SystemBarProxy;IIIIIII)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lxd/b;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v4}, Lxd/b;-><init>(Lxd/d;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x3

    move-object/from16 p0, p2

    move-object/from16 p1, v1

    move-object/from16 p2, v2

    move-object/from16 p3, v3

    move/from16 p4, v0

    move-object/from16 p5, v4

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static d(Landroid/widget/FrameLayout;)Z
    .locals 1

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    invoke-virtual {p0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final a()V
    .locals 14

    iget-object v0, p0, Lxd/d;->x:Ljava/util/LinkedHashMap;

    const/16 v1, 0x1000

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lxd/d;->e:Landroid/content/Context;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0d0095

    iget-object v4, p0, Lxd/d;->k:Landroid/widget/FrameLayout;

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarKeyButtonView"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v0, :cond_5

    const/16 v6, 0x1000

    iget-object v1, p0, Lxd/d;->s:Ltd/b;

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    const-string v3, "pin"

    invoke-virtual {v1, v3}, Ltd/b;->a(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    iget-object v10, p0, Lxd/d;->o:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    if-eqz v10, :cond_3

    iget-object v11, p0, Lxd/d;->p:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    if-eqz v11, :cond_2

    iget-object v12, p0, Lxd/d;->q:Lcom/honeyspace/ui/common/util/VibratorUtil;

    if-eqz v12, :cond_1

    iget-object v13, p0, Lxd/d;->r:Lxd/m;

    if-eqz v13, :cond_0

    move-object v5, v0

    invoke-virtual/range {v5 .. v13}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->b(ILandroid/graphics/drawable/Drawable;IILcom/honeyspace/ui/common/tips/TaskbarTips;Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Lcom/honeyspace/ui/common/util/VibratorUtil;Lxd/m;)V

    invoke-virtual {v4, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const-string p0, "taskbarNavButtonController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    const-string p0, "vibratorUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    const-string p0, "taskbarRecentTips"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    const-string p0, "taskbarTips"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    const-string p0, "taskbarIconResourceMapper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    :goto_0
    return-void
.end method

.method public final b(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;)V
    .locals 2

    const-string v0, "button"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object p0, p0, Lxd/d;->j:Lud/a;

    iget-object p0, p0, Lud/a;->v:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lvd/d;->N()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    iput p0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    :cond_1
    return-void
.end method

.method public final c(Lxd/i;)V
    .locals 2

    iget-object p1, p1, Lxd/i;->i:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object p0, p0, Lxd/d;->j:Lud/a;

    iget-object p0, p0, Lud/a;->v:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lvd/d;->N()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    iput p0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    :cond_1
    return-void
.end method

.method public final e(Landroid/content/res/Configuration;)V
    .locals 2

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz p1, :cond_0

    iget v0, p1, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lxd/d;->u:Lcom/android/systemui/shared/rotation/RotationButtonController;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lcom/android/systemui/shared/rotation/RotationButtonController;->registerListeners(Z)V

    goto :goto_2

    :cond_2
    :goto_1
    invoke-virtual {v1}, Lcom/android/systemui/shared/rotation/RotationButtonController;->unregisterListeners()V

    return-void

    :cond_3
    :goto_2
    if-eqz p1, :cond_5

    iget-object p1, p0, Lxd/d;->x:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    invoke-virtual {p0, v0}, Lxd/d;->b(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;)V

    goto :goto_3

    :cond_4
    iget-object p1, p0, Lxd/d;->v:Lxd/i;

    if-eqz p1, :cond_5

    invoke-virtual {p0, p1}, Lxd/d;->c(Lxd/i;)V

    :cond_5
    return-void
.end method

.method public final f(F)V
    .locals 4

    iput p1, p0, Lxd/d;->y:F

    iget-object p0, p0, Lxd/d;->x:Ljava/util/LinkedHashMap;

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

.method public final g()V
    .locals 12

    sget-wide v0, Lzl/b;->h:J

    const-wide/16 v2, 0x10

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
    const-wide/16 v7, 0x8

    and-long/2addr v7, v0

    cmp-long v7, v7, v4

    if-eqz v7, :cond_1

    move v7, v3

    goto :goto_1

    :cond_1
    move v7, v6

    :goto_1
    const-wide/32 v8, 0x40000

    and-long/2addr v8, v0

    cmp-long v8, v8, v4

    if-eqz v8, :cond_2

    move v8, v3

    goto :goto_2

    :cond_2
    move v8, v6

    :goto_2
    iget-object v9, p0, Lxd/d;->v:Lxd/i;

    if-eqz v9, :cond_3

    iget-boolean v9, v9, Lxd/i;->n:Z

    goto :goto_3

    :cond_3
    move v9, v6

    :goto_3
    const-wide/32 v10, 0x100000

    and-long/2addr v0, v10

    cmp-long v0, v0, v4

    if-eqz v0, :cond_4

    move v0, v3

    goto :goto_4

    :cond_4
    move v0, v6

    :goto_4
    if-eqz v8, :cond_5

    if-nez v9, :cond_5

    if-nez v7, :cond_5

    if-eqz v0, :cond_5

    goto :goto_5

    :cond_5
    move v3, v6

    :goto_5
    iget-boolean v0, p0, Lxd/d;->B:Z

    iget-object v1, p0, Lxd/d;->x:Ljava/util/LinkedHashMap;

    const/16 v4, 0x8

    const/16 v5, 0x10

    const/4 v7, 0x4

    if-eqz v0, :cond_b

    const/16 v0, 0x40

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v0, :cond_7

    if-eqz v8, :cond_6

    iget-boolean p0, p0, Lxd/d;->z:Z

    if-eqz p0, :cond_6

    move p0, v6

    goto :goto_6

    :cond_6
    move p0, v7

    :goto_6
    invoke-virtual {v0, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_7
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz p0, :cond_9

    if-eqz v3, :cond_8

    goto :goto_7

    :cond_8
    move v6, v7

    :goto_7
    invoke-virtual {p0, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-nez p0, :cond_a

    goto :goto_b

    :cond_a
    invoke-virtual {p0, v7}, Landroid/view/View;->setVisibility(I)V

    goto :goto_b

    :cond_b
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v0, :cond_d

    if-nez v9, :cond_c

    if-eqz v2, :cond_c

    move v2, v6

    goto :goto_8

    :cond_c
    move v2, v7

    :goto_8
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_d
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v0, :cond_f

    if-eqz v3, :cond_e

    move v2, v6

    goto :goto_9

    :cond_e
    move v2, v7

    :goto_9
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_f
    const/16 v0, 0x1000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v0, :cond_12

    iget-object p0, p0, Lxd/d;->t:Lxd/x0;

    if-eqz p0, :cond_11

    invoke-virtual {p0, v6}, Lxd/x0;->c(I)Ltd/f;

    move-result-object p0

    if-nez p0, :cond_10

    goto :goto_a

    :cond_10
    move v6, v7

    :goto_a
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_b

    :cond_11
    const-string p0, "taskbarRemoteViewManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_12
    :goto_b
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lxd/d;->n:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/tips/TaskbarTips;Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Lcom/honeyspace/ui/common/util/VibratorUtil;Lxd/m;Ltd/b;Lxd/x0;)V
    .locals 1

    const-string v0, "honeyPot"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "vibratorUtil"

    invoke-static {p4, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "taskbarNavButtonController"

    invoke-static {p5, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "taskbarIconResourceMapper"

    invoke-static {p6, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "taskbarRemoteViewManager"

    invoke-static {p7, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lxd/d;->o:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    iput-object p3, p0, Lxd/d;->p:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    iput-object p4, p0, Lxd/d;->q:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iput-object p5, p0, Lxd/d;->r:Lxd/m;

    iput-object p6, p0, Lxd/d;->s:Ltd/b;

    iput-object p7, p0, Lxd/d;->t:Lxd/x0;

    return-void
.end method

.method public final i(Z)Z
    .locals 1

    iget-boolean v0, p0, Lxd/d;->B:Z

    if-eqz v0, :cond_3

    iget-object p0, p0, Lxd/d;->t:Lxd/x0;

    if-eqz p0, :cond_2

    iget-boolean p1, p0, Lxd/x0;->d:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lxd/x0;->d()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const-string p0, "taskbarRemoteViewManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_3
    if-eqz p1, :cond_4

    iget-object p0, p0, Lxd/d;->k:Landroid/widget/FrameLayout;

    invoke-static {p0}, Lxd/d;->d(Landroid/widget/FrameLayout;)Z

    move-result p0

    goto :goto_1

    :cond_4
    iget-object p0, p0, Lxd/d;->l:Landroid/widget/FrameLayout;

    invoke-static {p0}, Lxd/d;->d(Landroid/widget/FrameLayout;)Z

    move-result p0

    :goto_1
    return p0
.end method

.method public final j(Landroid/widget/FrameLayout;ILandroid/graphics/drawable/Drawable;II)V
    .locals 10

    iget-object v0, p0, Lxd/d;->x:Ljava/util/LinkedHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lxd/d;->e:Landroid/content/Context;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0d0095

    const/4 v4, 0x0

    invoke-virtual {v2, v3, p1, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarKeyButtonView"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v0, :cond_4

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v6, p0, Lxd/d;->o:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    const/4 p1, 0x0

    if-eqz v6, :cond_3

    iget-object v7, p0, Lxd/d;->p:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    if-eqz v7, :cond_2

    iget-object v8, p0, Lxd/d;->q:Lcom/honeyspace/ui/common/util/VibratorUtil;

    if-eqz v8, :cond_1

    iget-object v9, p0, Lxd/d;->r:Lxd/m;

    if-eqz v9, :cond_0

    move-object v1, v0

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v1 .. v9}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->b(ILandroid/graphics/drawable/Drawable;IILcom/honeyspace/ui/common/tips/TaskbarTips;Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Lcom/honeyspace/ui/common/util/VibratorUtil;Lxd/m;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/view/View;->setFocusable(I)V

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->setRipple(Z)V

    goto :goto_0

    :cond_0
    const-string p0, "taskbarNavButtonController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :cond_1
    const-string p0, "vibratorUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :cond_2
    const-string p0, "taskbarRecentTips"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :cond_3
    const-string p0, "taskbarTips"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :cond_4
    :goto_0
    return-void
.end method

.method public final k()V
    .locals 24

    move-object/from16 v7, p0

    iget-object v0, v7, Lxd/d;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v8, v7, Lxd/d;->l:Landroid/widget/FrameLayout;

    invoke-virtual {v8}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v1, v7, Lxd/d;->k:Landroid/widget/FrameLayout;

    const/16 v2, 0x8

    iget-object v0, v7, Lxd/d;->s:Ltd/b;

    const-string v6, "taskbarIconResourceMapper"

    const/4 v9, 0x0

    if-eqz v0, :cond_d

    const-string v3, "TYPE_IME"

    invoke-virtual {v0, v3}, Ltd/b;->a(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    const/4 v4, 0x0

    const v5, 0x7f130233

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lxd/d;->j(Landroid/widget/FrameLayout;ILandroid/graphics/drawable/Drawable;II)V

    iget-boolean v0, v7, Lxd/d;->B:Z

    if-eqz v0, :cond_1

    iget-object v1, v7, Lxd/d;->l:Landroid/widget/FrameLayout;

    const/16 v2, 0x40

    iget-object v0, v7, Lxd/d;->s:Ltd/b;

    if-eqz v0, :cond_0

    const-string v3, "TYPE_BACK_ALT"

    invoke-virtual {v0, v3}, Ltd/b;->a(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    const/4 v4, 0x4

    const v5, 0x7f130231

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lxd/d;->j(Landroid/widget/FrameLayout;ILandroid/graphics/drawable/Drawable;II)V

    goto :goto_0

    :cond_0
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_1
    :goto_0
    iget-object v1, v7, Lxd/d;->l:Landroid/widget/FrameLayout;

    const/16 v2, 0x10

    iget-object v0, v7, Lxd/d;->s:Ltd/b;

    if-eqz v0, :cond_c

    const-string v3, "TYPE_A11Y"

    invoke-virtual {v0, v3}, Ltd/b;->a(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    const/4 v4, 0x0

    const v5, 0x7f130235

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lxd/d;->j(Landroid/widget/FrameLayout;ILandroid/graphics/drawable/Drawable;II)V

    iget-object v0, v7, Lxd/d;->j:Lud/a;

    iget-object v0, v0, Lud/a;->v:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    const/4 v1, 0x0

    const/4 v10, 0x1

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->K:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ne v0, v10, :cond_2

    move v0, v10

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    iget-object v11, v7, Lxd/d;->u:Lcom/android/systemui/shared/rotation/RotationButtonController;

    if-nez v0, :cond_6

    iget-object v0, v7, Lxd/d;->v:Lxd/i;

    if-nez v0, :cond_3

    iget-object v0, v7, Lxd/d;->e:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0d0091

    invoke-virtual {v0, v2, v8, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.ImageView"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v4, v0

    check-cast v4, Landroid/widget/ImageView;

    new-instance v12, Lxd/i;

    iget-object v2, v7, Lxd/d;->e:Landroid/content/Context;

    iget-object v3, v7, Lxd/d;->u:Lcom/android/systemui/shared/rotation/RotationButtonController;

    iget-object v5, v7, Lxd/d;->l:Landroid/widget/FrameLayout;

    iget-object v6, v7, Lxd/d;->m:Landroid/widget/FrameLayout;

    move-object v0, v12

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v6}, Lxd/i;-><init>(Lxd/d;Landroid/content/Context;Lcom/android/systemui/shared/rotation/RotationButtonController;Landroid/widget/ImageView;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V

    iput-object v12, v7, Lxd/d;->v:Lxd/i;

    :cond_3
    iget-object v0, v7, Lxd/d;->v:Lxd/i;

    if-eqz v0, :cond_4

    invoke-virtual {v11, v0, v9}, Lcom/android/systemui/shared/rotation/RotationButtonController;->setRotationButton(Lcom/android/systemui/shared/rotation/RotationButton;Lcom/android/systemui/shared/rotation/RotationButton$RotationButtonUpdatesCallback;)V

    invoke-virtual {v11, v10}, Lcom/android/systemui/shared/rotation/RotationButtonController;->onNavigationBarWindowVisibilityChange(Z)V

    :cond_4
    iget-object v0, v7, Lxd/d;->v:Lxd/i;

    if-eqz v0, :cond_5

    iget-object v9, v0, Lxd/i;->i:Landroid/widget/ImageView;

    :cond_5
    invoke-virtual {v8, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_2

    :cond_6
    iget-object v0, v7, Lxd/d;->w:Lcom/android/systemui/shared/rotation/FloatingRotationButton;

    if-nez v0, :cond_7

    new-instance v0, Lcom/android/systemui/shared/rotation/FloatingRotationButton;

    iget-object v13, v7, Lxd/d;->e:Landroid/content/Context;

    const v14, 0x7f130029

    const v15, 0x7f0d0090

    const v16, 0x7f0a043f

    const v17, 0x7f0701ff

    const v18, 0x7f070692

    const v19, 0x7f070201

    const v20, 0x7f070200

    const v21, 0x7f0701fe

    const v22, 0x7f0702c2

    const v23, 0x7f050002

    move-object v12, v0

    invoke-direct/range {v12 .. v23}, Lcom/android/systemui/shared/rotation/FloatingRotationButton;-><init>(Landroid/content/Context;IIIIIIIIII)V

    iput-object v0, v7, Lxd/d;->w:Lcom/android/systemui/shared/rotation/FloatingRotationButton;

    :cond_7
    iget-object v0, v7, Lxd/d;->w:Lcom/android/systemui/shared/rotation/FloatingRotationButton;

    if-eqz v0, :cond_8

    const v1, 0x7f0706a6

    const v2, 0x7f0706a7

    const v3, 0x7f080271

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/systemui/shared/rotation/FloatingRotationButton;->setDependencies(III)V

    :cond_8
    sput-boolean v10, Lcom/android/systemui/navigationbar/BasicRuneWrapper;->NAVBAR_ENABLED:Z

    iget-object v0, v7, Lxd/d;->w:Lcom/android/systemui/shared/rotation/FloatingRotationButton;

    new-instance v1, Lxd/c;

    invoke-direct {v1}, Lxd/c;-><init>()V

    invoke-virtual {v11, v0, v1}, Lcom/android/systemui/shared/rotation/RotationButtonController;->setRotationButton(Lcom/android/systemui/shared/rotation/RotationButton;Lcom/android/systemui/shared/rotation/RotationButton$RotationButtonUpdatesCallback;)V

    :goto_2
    invoke-virtual {v11}, Lcom/android/systemui/shared/rotation/RotationButtonController;->init()V

    iget-object v0, v7, Lxd/d;->x:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    invoke-virtual {v7, v1}, Lxd/d;->b(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;)V

    goto :goto_3

    :cond_9
    iget-object v0, v7, Lxd/d;->v:Lxd/i;

    if-eqz v0, :cond_a

    invoke-virtual {v7, v0}, Lxd/d;->c(Lxd/i;)V

    :cond_a
    iget-boolean v0, v7, Lxd/d;->A:Z

    if-eqz v0, :cond_b

    iget-boolean v0, v7, Lxd/d;->B:Z

    if-nez v0, :cond_b

    invoke-virtual/range {p0 .. p0}, Lxd/d;->a()V

    :cond_b
    invoke-virtual/range {p0 .. p0}, Lxd/d;->g()V

    return-void

    :cond_c
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_d
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9
.end method
