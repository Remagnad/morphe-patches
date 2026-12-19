.class public final Lhc/c;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lhc/c;->e:I

    iput-object p2, p0, Lhc/c;->h:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/content/SharedPreferences;
    .locals 2

    iget v0, p0, Lhc/c;->e:I

    const/4 v1, 0x0

    iget-object p0, p0, Lhc/c;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 93
    :pswitch_0
    check-cast p0, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;

    .line 94
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;->e:Landroid/content/Context;

    const-string v0, "com.honeyspace.recents.data.prefs"

    .line 95
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0

    .line 96
    :goto_0
    check-cast p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    .line 97
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->e:Landroid/content/Context;

    const-string v0, "com.sec.android.app.launcher.prefs"

    .line 98
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0xd
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Lcom/honeyspace/common/log/SALogging;
    .locals 2

    iget v0, p0, Lhc/c;->e:I

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    iget-object p0, p0, Lhc/c;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 85
    :pswitch_0
    check-cast p0, Lhc/i2;

    .line 86
    iget-object p0, p0, Lhc/i2;->e:Lhc/m2;

    .line 87
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 88
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getSALoggingHelper()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 89
    :goto_0
    check-cast p0, Lhc/v2;

    .line 90
    iget-object p0, p0, Lhc/v2;->i:Lhc/k3;

    .line 91
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 92
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getSALoggingHelper()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 2

    iget v0, p0, Lhc/c;->e:I

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    iget-object p0, p0, Lhc/c;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 1
    :pswitch_1
    check-cast p0, Lcd/c;

    .line 2
    iget-object v0, p0, Lcd/c;->a:Landroid/content/Context;

    .line 3
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 4
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    .line 5
    iget-object p0, p0, Lcd/c;->a:Landroid/content/Context;

    .line 6
    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 7
    :pswitch_2
    check-cast p0, Loc/u;

    .line 8
    iget-object v0, p0, Loc/u;->a:Landroid/content/Context;

    .line 9
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 10
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    .line 11
    iget-object p0, p0, Loc/u;->a:Landroid/content/Context;

    .line 12
    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 13
    :pswitch_3
    check-cast p0, Loc/g;

    .line 14
    iget-object v0, p0, Loc/g;->a:Landroid/content/Context;

    .line 15
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 16
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    .line 17
    iget-object p0, p0, Loc/g;->a:Landroid/content/Context;

    .line 18
    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 19
    :pswitch_4
    check-cast p0, Landroidx/recyclerview/widget/t;

    .line 20
    iget-object v0, p0, Landroidx/recyclerview/widget/t;->d:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    .line 21
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 22
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    .line 23
    iget-object p0, p0, Landroidx/recyclerview/widget/t;->d:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    .line 24
    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 25
    :goto_0
    check-cast p0, Lvd/e;

    .line 26
    iget-object v0, p0, Lvd/e;->a:Landroid/content/Context;

    .line 27
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 28
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    iget-object p0, p0, Lvd/e;->a:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final invoke()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
    .locals 2

    iget v0, p0, Lhc/c;->e:I

    const-class v1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;

    iget-object p0, p0, Lhc/c;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 99
    :pswitch_1
    check-cast p0, Lie/u0;

    .line 100
    iget-object p0, p0, Lie/u0;->j:Landroidx/lifecycle/LifecycleOwner;

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot"

    .line 101
    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 102
    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;

    .line 103
    invoke-interface {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;->getRecentStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    .line 104
    :pswitch_2
    check-cast p0, Lie/u;

    .line 105
    iget-object p0, p0, Lie/u;->i:Landroid/content/Context;

    .line 106
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 107
    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;

    .line 108
    invoke-interface {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;->getRecentStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    .line 109
    :pswitch_3
    check-cast p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 110
    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;

    .line 111
    invoke-interface {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;->getRecentStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    .line 112
    :goto_0
    check-cast p0, Lle/c;

    .line 113
    iget-object p0, p0, Lle/c;->j:Landroidx/recyclerview/widget/RecyclerView;

    .line 114
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "rv.context"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 115
    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;

    .line 116
    invoke-interface {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;->getRecentStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x12
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Integer;
    .locals 2

    iget v0, p0, Lhc/c;->e:I

    iget-object p0, p0, Lhc/c;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 117
    :pswitch_0
    check-cast p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    .line 118
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->v:Lud/a;

    if-eqz p0, :cond_1

    .line 119
    iget-object p0, p0, Lud/a;->v:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    if-eqz p0, :cond_0

    .line 120
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->M:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, "dataBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 121
    :goto_1
    check-cast p0, Lff/b;

    .line 122
    iget v0, p0, Lff/b;->c:I

    const v1, 0x7f0900f4

    .line 123
    invoke-virtual {p0, v1, v0}, Lff/b;->a(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0xf
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Object;
    .locals 6

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lhc/c;->e:I

    iget-object v2, p0, Lhc/c;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_0

    .line 29
    :pswitch_0
    new-instance p0, Laf/g;

    check-cast v2, Laf/j;

    .line 30
    iget-object v0, v2, Laf/j;->h:Landroidx/lifecycle/ViewModelLazy;

    .line 31
    invoke-interface {v0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;

    .line 32
    invoke-direct {p0, v0}, Laf/g;-><init>(Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;)V

    return-object p0

    .line 33
    :pswitch_1
    check-cast v2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    .line 34
    iget-object p0, v2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->e:Landroid/content/Context;

    .line 35
    const-class v0, Lcom/honeyspace/ui/common/taskScene/AppLockRepositoryEntryPoint;

    .line 36
    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskScene/AppLockRepositoryEntryPoint;

    .line 37
    invoke-interface {p0}, Lcom/honeyspace/ui/common/taskScene/AppLockRepositoryEntryPoint;->getAppLockRepository()Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;

    move-result-object p0

    return-object p0

    .line 38
    :pswitch_2
    invoke-virtual {p0}, Lhc/c;->invoke()V

    return-object v0

    .line 39
    :pswitch_3
    invoke-virtual {p0}, Lhc/c;->invoke()V

    return-object v0

    .line 40
    :pswitch_4
    invoke-virtual {p0}, Lhc/c;->invoke()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    .line 41
    :pswitch_5
    new-instance p0, Lpe/f;

    check-cast v2, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lpe/f;-><init>(Landroid/content/Context;)V

    return-object p0

    .line 42
    :pswitch_6
    invoke-virtual {p0}, Lhc/c;->invoke()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    .line 43
    :pswitch_7
    invoke-virtual {p0}, Lhc/c;->invoke()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    .line 44
    :pswitch_8
    invoke-virtual {p0}, Lhc/c;->invoke()V

    return-object v0

    .line 45
    :pswitch_9
    invoke-virtual {p0}, Lhc/c;->invoke()V

    return-object v0

    .line 46
    :pswitch_a
    invoke-virtual {p0}, Lhc/c;->invoke()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    .line 47
    :pswitch_b
    invoke-virtual {p0}, Lhc/c;->invoke()Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0

    .line 48
    :pswitch_c
    invoke-virtual {p0}, Lhc/c;->invoke()V

    return-object v0

    .line 49
    :pswitch_d
    invoke-virtual {p0}, Lhc/c;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 50
    :pswitch_e
    invoke-virtual {p0}, Lhc/c;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 51
    :pswitch_f
    invoke-virtual {p0}, Lhc/c;->invoke()Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0

    .line 52
    :pswitch_10
    new-instance p0, Lmd/a0;

    check-cast v2, Lkd/d;

    .line 53
    iget-object v0, v2, Lkd/d;->e:Landroid/content/Context;

    .line 54
    iget-object v1, v2, Lkd/d;->i:Lmd/v;

    .line 55
    iget-object v2, v2, Lkd/d;->h:Lkotlinx/coroutines/CoroutineScope;

    .line 56
    invoke-direct {p0, v0, v1, v2}, Lmd/a0;-><init>(Landroid/content/Context;Lmd/v;Lkotlinx/coroutines/CoroutineScope;)V

    return-object p0

    .line 57
    :pswitch_11
    invoke-virtual {p0}, Lhc/c;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 58
    :pswitch_12
    invoke-virtual {p0}, Lhc/c;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 59
    :pswitch_13
    invoke-virtual {p0}, Lhc/c;->invoke()V

    return-object v0

    .line 60
    :pswitch_14
    invoke-virtual {p0}, Lhc/c;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 61
    :pswitch_15
    invoke-virtual {p0}, Lhc/c;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 62
    :pswitch_16
    new-instance p0, Lhc/v2;

    .line 63
    move-object v3, v2

    check-cast v3, Lhc/k3;

    .line 64
    invoke-virtual {v3}, Lhc/k3;->d()Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    move-result-object v1

    .line 65
    iget-object v2, v3, Lhc/k3;->l:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    .line 66
    iget-object v4, v3, Lhc/k3;->o:Lcom/honeyspace/ui/common/util/VibratorUtil;

    .line 67
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v5

    move-object v0, p0

    .line 68
    invoke-direct/range {v0 .. v5}, Lhc/v2;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lhc/k3;Lcom/honeyspace/ui/common/util/VibratorUtil;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    return-object p0

    .line 69
    :pswitch_17
    invoke-virtual {p0}, Lhc/c;->invoke()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 70
    :pswitch_18
    invoke-virtual {p0}, Lhc/c;->invoke()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 71
    :pswitch_19
    new-instance p0, Lhc/u1;

    .line 72
    move-object v3, v2

    check-cast v3, Lhc/x1;

    .line 73
    iget-object v0, v3, Lhc/x1;->j:Landroidx/lifecycle/ViewModelLazy;

    .line 74
    invoke-interface {v0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    .line 75
    iget-object v2, v3, Lhc/x1;->e:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    .line 76
    iget-object v4, v3, Lhc/x1;->h:Lcom/honeyspace/sdk/HoneySharedData;

    .line 77
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v5

    move-object v0, p0

    .line 78
    invoke-direct/range {v0 .. v5}, Lhc/u1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lhc/x1;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    return-object p0

    .line 79
    :pswitch_1a
    invoke-virtual {p0}, Lhc/c;->invoke()V

    return-object v0

    .line 80
    :pswitch_1b
    invoke-virtual {p0}, Lhc/c;->invoke()V

    return-object v0

    .line 81
    :pswitch_1c
    check-cast v2, Lhc/e;

    .line 82
    iget-object p0, v2, Lhc/e;->e:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v0, "LauncherShowing"

    .line 83
    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    return-object p0

    .line 84
    :goto_0
    invoke-virtual {p0}, Lhc/c;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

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
    .locals 1

    iget v0, p0, Lhc/c;->e:I

    iget-object p0, p0, Lhc/c;->h:Ljava/lang/Object;

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 124
    :sswitch_0
    check-cast p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    .line 125
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->U:Lue/v0;

    .line 126
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->F:Ljava/util/ArrayList;

    .line 127
    invoke-interface {v0, p0}, Lue/v0;->b(Ljava/util/ArrayList;)V

    return-void

    .line 128
    :sswitch_1
    check-cast p0, Lse/r;

    invoke-virtual {p0}, Lse/r;->x()V

    return-void

    .line 129
    :sswitch_2
    check-cast p0, Lie/n;

    invoke-virtual {p0}, Lie/n;->c()V

    return-void

    .line 130
    :sswitch_3
    check-cast p0, Lxd/r0;

    .line 131
    iget-object p0, p0, Lxd/r0;->w:Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

    const/4 v0, 0x0

    .line 132
    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;->setConfigChanging(Z)V

    return-void

    .line 133
    :sswitch_4
    check-cast p0, Loc/s;

    .line 134
    invoke-virtual {p0}, Loc/s;->c()V

    return-void

    .line 135
    :sswitch_5
    check-cast p0, Lhc/q1;

    invoke-static {p0}, Lhc/q1;->i(Lhc/q1;)V

    return-void

    .line 136
    :sswitch_6
    check-cast p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    const/4 v0, 0x1

    .line 137
    iput-boolean v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->q:Z

    return-void

    .line 138
    :goto_0
    invoke-static {}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->getInstance()Lcom/android/systemui/shared/system/TaskStackChangeListeners;

    move-result-object v0

    check-cast p0, Lue/r0;

    invoke-virtual {v0, p0}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->unregisterTaskStackListener(Lcom/android/systemui/shared/system/TaskStackChangeListener;)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_6
        0x2 -> :sswitch_5
        0x9 -> :sswitch_4
        0x10 -> :sswitch_3
        0x13 -> :sswitch_2
        0x14 -> :sswitch_1
        0x19 -> :sswitch_0
    .end sparse-switch
.end method
