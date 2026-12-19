.class public final Li1/a;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Li1/a;->e:I

    iput-object p2, p0, Li1/a;->h:Ljava/lang/Object;

    iput-object p3, p0, Li1/a;->i:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/content/Context;I)V
    .locals 0

    .line 2
    iput p3, p0, Li1/a;->e:I

    iput-object p1, p0, Li1/a;->i:Ljava/lang/Object;

    iput-object p2, p0, Li1/a;->h:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Integer;
    .locals 2

    iget v0, p0, Li1/a;->e:I

    iget-object v1, p0, Li1/a;->h:Ljava/lang/Object;

    iget-object p0, p0, Li1/a;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    check-cast p0, Lyb/h;

    .line 2
    iget-object p0, p0, Lyb/h;->t:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    .line 3
    check-cast v1, Landroid/content/Context;

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getTaskbarHeight(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 4
    :goto_0
    check-cast v1, Llf/r;

    invoke-virtual {v1}, Llf/r;->T()I

    move-result v0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    add-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x11
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Object;
    .locals 4

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Li1/a;->e:I

    iget-object v2, p0, Li1/a;->i:Ljava/lang/Object;

    iget-object v3, p0, Li1/a;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    .line 5
    :pswitch_0
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 6
    :pswitch_1
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 7
    :pswitch_2
    invoke-virtual {p0}, Li1/a;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 8
    :pswitch_3
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 9
    :pswitch_4
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 10
    :pswitch_5
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 11
    :pswitch_6
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 12
    :pswitch_7
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 13
    :pswitch_8
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 14
    :pswitch_9
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 15
    :pswitch_a
    check-cast v3, Lcom/honeyspace/ui/common/taskScene/SceneType;

    check-cast v2, Lmm/f;

    .line 16
    iget-object p0, v2, Lmm/f;->e:Ljava/lang/Object;

    .line 17
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    .line 18
    iget-object v0, v2, Lmm/f;->h:Ljava/lang/Object;

    .line 19
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-virtual {v3, p0, v0}, Lcom/honeyspace/ui/common/taskScene/SceneType;->getFullCornerRadii(FF)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 20
    :pswitch_b
    invoke-virtual {p0}, Li1/a;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 21
    :pswitch_c
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 22
    :pswitch_d
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 23
    :pswitch_e
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 24
    :pswitch_f
    check-cast v2, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;

    .line 25
    iget-object p0, v2, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->t:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    .line 26
    check-cast v3, Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 27
    :goto_0
    invoke-interface {p0, v0}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    .line 28
    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    .line 29
    invoke-interface {p0}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p0

    return-object p0

    .line 30
    :pswitch_10
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 31
    :pswitch_11
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 32
    :pswitch_12
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 33
    :pswitch_13
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 34
    :pswitch_14
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 35
    :pswitch_15
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 36
    :pswitch_16
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 37
    :pswitch_17
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 38
    :pswitch_18
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 39
    :pswitch_19
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 40
    :pswitch_1a
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 41
    :pswitch_1b
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    .line 42
    :pswitch_1c
    check-cast v3, Landroid/content/Context;

    const-string p0, "applicationContext"

    invoke-static {v3, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Li1/b;

    .line 43
    iget-object p0, v2, Li1/b;->a:Ljava/lang/String;

    const-string v0, "name"

    .line 44
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, ".preferences_pb"

    .line 45
    invoke-static {v0, p0}, Lgi/k;->U(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "fileName"

    .line 46
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "datastore/"

    invoke-static {p0, v2}, Lgi/k;->U(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0

    .line 48
    :goto_1
    invoke-virtual {p0}, Li1/a;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 15

    iget v0, p0, Li1/a;->e:I

    const/high16 v1, 0x10000000

    const/16 v2, 0xb

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget-object v6, p0, Li1/a;->i:Ljava/lang/Object;

    iget-object p0, p0, Li1/a;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_12

    .line 49
    :pswitch_1
    check-cast p0, Lof/n2;

    .line 50
    iget-object p0, p0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    .line 51
    check-cast v6, Llf/i0;

    check-cast v6, Llf/e0;

    .line 52
    iget-object v0, v6, Llf/e0;->m:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    .line 53
    invoke-static {v0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 54
    invoke-virtual {p0, v5, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->B0(Ljava/lang/String;Ljava/util/List;)V

    return-void

    .line 55
    :pswitch_2
    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->d(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)I

    move-result v0

    .line 56
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lof/j;

    invoke-direct {v10, p0, v0, v5}, Lof/j;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;ILkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 57
    check-cast v6, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v7

    const-string v8, "601"

    const-string v9, "6011"

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0x1c

    .line 58
    invoke-static/range {v7 .. v14}, Lpf/k;->e(Lpf/k;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/LinkedHashMap;I)V

    return-void

    .line 59
    :pswitch_3
    check-cast p0, Lie/u;

    invoke-virtual {p0, v4}, Lie/u;->h(I)V

    .line 60
    check-cast v6, Lie/q1;

    invoke-virtual {v6}, Lie/q1;->d()Lie/n;

    move-result-object p0

    invoke-virtual {p0}, Lie/n;->c()V

    return-void

    .line 61
    :pswitch_4
    check-cast p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    .line 62
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->e()Landroid/content/SharedPreferences;

    move-result-object p0

    .line 63
    check-cast v6, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {p0, v6}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void

    .line 64
    :pswitch_5
    check-cast p0, Lmd/k;

    .line 65
    iget-object p0, p0, Lmd/l;->e:Landroid/content/Context;

    .line 66
    check-cast v6, Lmd/h;

    const-string v0, "context"

    .line 67
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "launcherapps"

    .line 69
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.content.pm.LauncherApps"

    .line 70
    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/content/pm/LauncherApps;

    .line 71
    invoke-virtual {p0, v6}, Landroid/content/pm/LauncherApps;->unregisterCallback(Landroid/content/pm/LauncherApps$Callback;)V

    return-void

    .line 72
    :pswitch_6
    check-cast p0, Lvc/i;

    .line 73
    iget-object v0, p0, Lvc/i;->l:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    .line 74
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    check-cast v6, Lsc/j;

    iget-object v2, v6, Lsc/j;->k:Landroid/widget/FrameLayout;

    const-string v3, "recentContainer"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0, v1, v2, p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->setRecentStyleData(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V

    return-void

    .line 75
    :pswitch_7
    check-cast p0, Landroid/content/SharedPreferences;

    check-cast v6, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {p0, v6}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void

    .line 76
    :pswitch_8
    check-cast p0, Lrc/h;

    .line 77
    iget-object p0, p0, Lrc/h;->e:Landroid/content/Context;

    .line 78
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    check-cast v6, Lcom/honeyspace/core/repository/b1;

    invoke-virtual {p0, v6}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void

    .line 79
    :pswitch_9
    check-cast p0, Lhc/h0;

    .line 80
    iget-object p0, p0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    .line 81
    check-cast v6, Lfc/i;

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-static {v0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->a0(Ljava/util/List;)V

    return-void

    .line 82
    :pswitch_a
    check-cast p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;

    .line 83
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    const-string v1, "dropTarget"

    if-eqz v0, :cond_3

    .line 84
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v2, 0x8

    if-eq v0, v2, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->i:Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTarget;->getCancelVisible()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 85
    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->j:Z

    if-eqz v0, :cond_2

    .line 86
    iput-boolean v4, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->j:Z

    .line 87
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->k:Landroid/view/ViewPropertyAnimator;

    if-eqz v0, :cond_0

    .line 88
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 89
    iput-object v5, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->k:Landroid/view/ViewPropertyAnimator;

    .line 90
    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->j:Z

    int-to-float v0, v0

    .line 91
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_2

    .line 92
    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 93
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 94
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xaf

    .line 95
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 96
    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->l:Lcom/honeyspace/ui/common/widget/a;

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 97
    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->k:Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 98
    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    .line 99
    :cond_2
    :goto_0
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->a(Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;)V

    .line 100
    check-cast v6, Lum/a;

    invoke-interface {v6}, Lum/a;->invoke()Ljava/lang/Object;

    return-void

    .line 101
    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    .line 102
    :pswitch_b
    check-cast p0, Lhb/i0;

    .line 103
    iget-object v0, p0, Lhb/i0;->a0:Lum/e;

    .line 104
    iget p0, p0, Lhb/i0;->i:I

    .line 105
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    check-cast v6, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface {v0, p0, v6}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 106
    :pswitch_c
    check-cast p0, Lhb/i0;

    .line 107
    iget-object v0, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    .line 108
    check-cast v6, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    .line 109
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 110
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcb/n;

    .line 111
    invoke-virtual {v5}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getId()I

    move-result v7

    if-ne v5, v7, :cond_5

    move v5, v3

    goto :goto_2

    :cond_5
    move v5, v4

    :goto_2
    if-eqz v5, :cond_4

    .line 112
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 113
    :cond_6
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcb/n;

    .line 114
    iget-object v3, p0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    .line 115
    invoke-virtual {v3, v2}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_3

    .line 116
    :cond_7
    invoke-static {p0, v1}, Lhb/i0;->Z0(Lhb/i0;Ljava/util/List;)V

    return-void

    .line 117
    :pswitch_d
    check-cast p0, Leb/w0;

    const-string v0, "onDismiss"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 118
    check-cast v6, Leb/w2;

    .line 119
    iget-object p0, v6, Leb/w2;->o:Lum/a;

    if-eqz p0, :cond_8

    .line 120
    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_4

    :cond_8
    move-object p0, v5

    :goto_4
    if-nez p0, :cond_9

    invoke-virtual {v6}, Leb/w2;->d()V

    .line 121
    :cond_9
    iput-object v5, v6, Leb/w2;->n:Leb/w0;

    .line 122
    iput-object v5, v6, Leb/w2;->o:Lum/a;

    return-void

    .line 123
    :pswitch_e
    check-cast p0, Leb/m2;

    .line 124
    iget-object p0, p0, Leb/m2;->e:Lhb/i0;

    .line 125
    iget-boolean p0, p0, Lhb/i0;->d0:Z

    if-nez p0, :cond_a

    .line 126
    check-cast v6, Lcom/honeyspace/ui/common/iconview/IconView;

    const/high16 p0, 0x3f800000    # 1.0f

    .line 127
    invoke-virtual {v6, p0}, Landroid/view/View;->setScaleX(F)V

    .line 128
    invoke-virtual {v6, p0}, Landroid/view/View;->setScaleY(F)V

    .line 129
    invoke-virtual {v6, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_a
    return-void

    .line 130
    :pswitch_f
    check-cast p0, Leb/o0;

    check-cast v6, Lhb/i0;

    invoke-virtual {v6}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "dismiss dialog "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 131
    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->c()V

    .line 132
    invoke-virtual {p0}, Leb/o0;->g()V

    return-void

    .line 133
    :pswitch_10
    check-cast p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;->getDragGuideDragListener()Lra/i0;

    move-result-object p0

    if-eqz p0, :cond_d

    .line 134
    check-cast v6, Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    .line 135
    new-instance v8, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v8, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 136
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 137
    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    .line 138
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    .line 139
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_b
    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 140
    invoke-virtual {v6}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v3, :cond_c

    const-string v0, "1074"

    goto :goto_6

    :cond_c
    const-string v0, "1075"

    :goto_6
    move-object v11, v0

    const/4 v12, 0x6

    const/4 v13, 0x0

    .line 141
    new-instance v0, Lcom/honeyspace/sdk/source/entity/AddToHomeSharedEventData;

    move-object v7, v0

    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/sdk/source/entity/AddToHomeSharedEventData;-><init>(Ljava/util/List;ZZLjava/lang/String;ILkotlin/jvm/internal/f;)V

    .line 142
    check-cast p0, Lra/k0;

    .line 143
    iget-object p0, p0, Lra/k0;->a:Lf/o;

    iget-object p0, p0, Lf/o;->h:Ljava/lang/Object;

    .line 144
    check-cast p0, Lqa/c;

    invoke-interface {p0, v0}, Lqa/c;->b(Lcom/honeyspace/sdk/source/entity/AddToHomeSharedEventData;)V

    :cond_d
    return-void

    .line 145
    :pswitch_11
    check-cast p0, Ls9/i0;

    .line 146
    iget-object p0, p0, Ls9/i0;->i:Ls9/e;

    .line 147
    check-cast v6, Lc9/i0;

    invoke-virtual {v6}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ls9/e;->f(Ljava/lang/String;)V

    return-void

    .line 148
    :pswitch_12
    check-cast v6, Lfm/j;

    check-cast p0, Landroid/content/Context;

    .line 149
    iget-object v0, v6, Lfm/j;->u:Ljava/lang/String;

    .line 150
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 151
    sget-object v0, Lw8/h0;->e:Lw8/h0;

    .line 152
    iget-object v0, v0, Lw8/h0;->a:Ljava/lang/Object;

    .line 153
    check-cast v0, [Lw8/h0;

    invoke-static {v3}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v7

    aget-object v0, v0, v7

    .line 154
    iget-object v7, v6, Lfm/j;->u:Ljava/lang/String;

    .line 155
    invoke-virtual {v0, v7, v5}, Lw8/h0;->o(Ljava/lang/String;Lr6/c;)V

    .line 156
    :cond_e
    iget-object v0, v6, Lfm/j;->t:Ljava/lang/String;

    .line 157
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    .line 158
    :try_start_0
    invoke-virtual {v7, v0, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v3

    goto :goto_7

    :catch_0
    move v0, v4

    :goto_7
    const-string v7, "com.android.vending"

    .line 159
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    .line 160
    :try_start_1
    invoke-virtual {v8, v7, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    move v7, v3

    goto :goto_8

    :catch_1
    move v7, v4

    :goto_8
    if-nez v0, :cond_f

    goto :goto_a

    .line 161
    :cond_f
    iget-object v8, v6, Lfm/j;->v:Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_10

    move-object v11, v5

    goto :goto_9

    :cond_10
    iget-object v8, v6, Lfm/j;->v:Ljava/lang/String;

    move-object v11, v8

    :goto_9
    if-nez v11, :cond_11

    goto :goto_a

    .line 162
    :cond_11
    sget-object v8, Lw8/h0;->e:Lw8/h0;

    .line 163
    iget-object v8, v8, Lw8/h0;->b:Ljava/lang/Object;

    .line 164
    check-cast v8, Lfm/b;

    .line 165
    iget-object v8, v8, Lfm/b;->i:Loc/a;

    .line 166
    iget-object v10, v6, Lfm/j;->t:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 167
    :try_start_2
    const-class v8, Landroid/content/pm/LauncherApps;

    invoke-virtual {p0, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Landroid/content/pm/LauncherApps;

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 168
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v14

    .line 169
    invoke-virtual/range {v9 .. v14}, Landroid/content/pm/LauncherApps;->startShortcut(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Landroid/os/Bundle;Landroid/os/UserHandle;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move v8, v3

    goto :goto_b

    :catch_2
    :goto_a
    move v8, v4

    :goto_b
    if-nez v8, :cond_16

    .line 170
    :try_start_3
    iget-object v8, v6, Lfm/j;->r:Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_12

    goto :goto_c

    :cond_12
    iget-object v5, v6, Lfm/j;->r:Ljava/lang/String;

    :goto_c
    if-nez v5, :cond_13

    goto :goto_d

    .line 171
    :cond_13
    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    const-string v8, "android-app"

    .line 172
    invoke-virtual {v5}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v0, :cond_14

    if-nez v8, :cond_14

    goto :goto_d

    .line 173
    :cond_14
    new-instance v9, Landroid/content/Intent;

    const-string v10, "android.intent.action.VIEW"

    invoke-direct {v9, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 174
    invoke-virtual {v9, v5}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 175
    sget-object v5, Lw8/h0;->e:Lw8/h0;

    .line 176
    iget-object v5, v5, Lw8/h0;->b:Ljava/lang/Object;

    .line 177
    check-cast v5, Lfm/b;

    .line 178
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 179
    invoke-virtual {v9, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    if-nez v8, :cond_15

    .line 180
    iget-object v1, v6, Lfm/j;->t:Ljava/lang/String;

    invoke-virtual {v9, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 181
    :cond_15
    invoke-virtual {p0, v9}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    move v8, v3

    goto :goto_e

    :catch_3
    :goto_d
    move v8, v4

    :cond_16
    :goto_e
    if-nez v8, :cond_17

    .line 182
    invoke-virtual {v6, p0, v0, v7, v3}, Lfm/j;->a(Landroid/content/Context;ZZZ)Z

    move-result v8

    :cond_17
    if-nez v8, :cond_18

    .line 183
    invoke-virtual {v6, p0, v0, v7, v4}, Lfm/j;->a(Landroid/content/Context;ZZZ)Z

    move-result v8

    :cond_18
    if-nez v8, :cond_19

    .line 184
    iget-object v0, v6, Lfm/j;->t:Ljava/lang/String;

    invoke-static {p0, v0}, Ltm/a;->i0(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v8

    :cond_19
    if-nez v8, :cond_1a

    .line 185
    new-instance p0, Lfm/l;

    invoke-direct {p0, v2}, Lfm/l;-><init>(I)V

    :cond_1a
    return-void

    .line 186
    :pswitch_13
    check-cast v6, Lfm/a;

    check-cast p0, Landroid/content/Context;

    .line 187
    iget-object v0, v6, Lfm/a;->e:Ljava/lang/String;

    .line 188
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1b

    .line 189
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 190
    sget-object v5, Lw8/h0;->e:Lw8/h0;

    .line 191
    iget-object v5, v5, Lw8/h0;->b:Ljava/lang/Object;

    .line 192
    check-cast v5, Lfm/b;

    .line 193
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 194
    invoke-virtual {v4, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 195
    invoke-virtual {p0, v4}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_f

    .line 196
    :catch_4
    invoke-static {p0, v0}, Ltm/a;->i0(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    goto :goto_f

    :cond_1b
    move v3, v4

    :goto_f
    if-eqz v3, :cond_1c

    goto :goto_10

    .line 197
    :cond_1c
    new-instance p0, Lfm/l;

    invoke-direct {p0, v2}, Lfm/l;-><init>(I)V

    :goto_10
    return-void

    .line 198
    :pswitch_14
    check-cast p0, Lq8/k;

    .line 199
    invoke-virtual {p0}, Lq8/k;->b()Landroid/content/SharedPreferences;

    move-result-object p0

    .line 200
    check-cast v6, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {p0, v6}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void

    .line 201
    :pswitch_15
    check-cast p0, Lcom/honeyspace/core/repository/d1;

    .line 202
    iget-object p0, p0, Lcom/honeyspace/core/repository/d1;->e:Landroid/content/Context;

    .line 203
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    check-cast v6, Lcom/honeyspace/core/repository/b1;

    invoke-virtual {p0, v6}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void

    .line 204
    :pswitch_16
    check-cast p0, Landroid/content/pm/LauncherApps;

    check-cast v6, Lcom/honeyspace/core/repository/u0;

    invoke-virtual {p0, v6}, Landroid/content/pm/LauncherApps;->unregisterPackageInstallerSessionCallback(Landroid/content/pm/PackageInstaller$SessionCallback;)V

    return-void

    .line 205
    :pswitch_17
    check-cast p0, Lcom/honeyspace/core/repository/g0;

    .line 206
    iget-object p0, p0, Lcom/honeyspace/core/repository/g0;->i:Landroid/content/ContentResolver;

    .line 207
    check-cast v6, Lcom/honeyspace/core/repository/b0;

    invoke-virtual {p0, v6}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void

    .line 208
    :pswitch_18
    :try_start_5
    move-object v0, p0

    check-cast v0, Lcom/honeyspace/core/repository/c;

    .line 209
    iget-object v0, v0, Lcom/honeyspace/core/repository/c;->e:Landroid/content/Context;

    .line 210
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    check-cast v6, Lcom/honeyspace/core/repository/a;

    invoke-virtual {v0, v6}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_5
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_11

    :catch_5
    move-exception v0

    .line 211
    check-cast p0, Lcom/honeyspace/core/repository/c;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fail to unregisterContentObserver: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_11
    return-void

    .line 212
    :goto_12
    check-cast p0, Lum/f;

    .line 213
    check-cast v6, Llf/i0;

    invoke-virtual {v6}, Llf/i0;->c()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 214
    check-cast v6, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getAppWidgetId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-wide/16 v2, 0x0

    .line 215
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 216
    invoke-interface {p0, v0, v1, v2}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_0
        :pswitch_0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
