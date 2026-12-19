.class public final synthetic Lcom/honeyspace/ui/common/widget/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/widget/a;->e:I

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/a;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 15

    iget v0, p0, Lcom/honeyspace/ui/common/widget/a;->e:I

    const-string v1, "this$0"

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/a;->h:Ljava/lang/Object;

    const/4 v2, 0x1

    const/4 v3, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_7

    :pswitch_0
    check-cast p0, Lhk/c;

    invoke-virtual {p0}, Lhk/c;->onChange()V

    return-void

    :pswitch_1
    check-cast p0, Lsj/o;

    iget-object p0, p0, Lsj/o;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lsj/e;->a:Landroid/net/Uri;

    const-string v2, " 1 "

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    sget-boolean v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->L:Z

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->k()V

    return-void

    :pswitch_2
    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->y:Ltk/c;

    invoke-virtual {v0}, Ltk/c;->h()Z

    move-result v0

    const-string v1, "checkAppUpdate : needToCheckAppUpdate = "

    const-string v2, "Edge.EdgeScreenSettingsMainFragment"

    invoke-static {v1, v0, v2}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->y:Ltk/c;

    new-instance v1, Lr6/c;

    const/16 v2, 0x8

    invoke-direct {v1, v2, p0}, Lr6/c;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Ltk/c;->l(Ltk/b;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->y:Ltk/c;

    invoke-virtual {v0}, Ltk/c;->g()Z

    move-result v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->C:Landroidx/preference/Preference;

    if-eqz p0, :cond_2

    if-eqz v0, :cond_1

    const v0, 0x7f0d01c1

    iput v0, p0, Landroidx/preference/Preference;->N:I

    goto :goto_0

    :cond_1
    iput v5, p0, Landroidx/preference/Preference;->N:I

    :cond_2
    :goto_0
    return-void

    :pswitch_3
    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v5}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    return-void

    :pswitch_4
    check-cast p0, Lcom/samsung/app/honeyspace/edge/backup/b;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/backup/b;->a(Lcom/samsung/app/honeyspace/edge/backup/b;)V

    return-void

    :pswitch_5
    check-cast p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;->F:Lcom/honeyspace/ui/common/widget/a;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;->E:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v4, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;->F:Lcom/honeyspace/ui/common/widget/a;

    :cond_3
    return-void

    :pswitch_6
    check-cast p0, Lhj/c0;

    sget v0, Lhj/c0;->B:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-eqz v0, :cond_5

    invoke-virtual {v0, v2}, Landroid/view/View;->setWillNotDraw(Z)V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->h:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_4
    iput-object v4, v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->h:Landroid/graphics/Bitmap;

    :cond_5
    iget-object v0, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;->getIconView()Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object v0

    goto :goto_1

    :cond_6
    move-object v0, v4

    :goto_1
    if-nez v0, :cond_7

    goto :goto_2

    :cond_7
    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    iput-object v4, p0, Lhj/c0;->u:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/IconViewContainer;

    return-void

    :pswitch_7
    check-cast p0, Lzi/b;

    sget v0, Lzi/b;->p:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lzi/b;->n:Lgi/m;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "showPanelView"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lgi/m;->a(Ljava/lang/String;)V

    return-void

    :pswitch_8
    check-cast p0, Lcom/samsung/app/honeyspace/edge/CocktailBarPermissionActivity;

    sget v0, Lcom/samsung/app/honeyspace/edge/CocktailBarPermissionActivity;->j:I

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    invoke-virtual {p0, v5, v5}, Landroid/app/Activity;->overridePendingTransition(II)V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.samsung.android.app.clipboardedge.action.ACTION_CLIPBOARD_EDGE_OPEN_PANEL"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.samsung.android.app.clipboardedge"

    const-string v3, "com.samsung.android.app.clipboardedge.edgepanel.ClipboardEdgePanelProvider"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void

    :pswitch_9
    check-cast p0, Lvh/d;

    iget-object p0, p0, Lvh/d;->a:Lvh/e;

    iget-object v0, p0, Lvh/e;->e:Landroid/support/v4/media/n;

    iget-object v0, v0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, Lvh/e;->a:Landroid/net/Uri;

    invoke-static {v0, v1}, Lhi/a;->x(Landroid/content/Context;Landroid/net/Uri;)Lrh/a;

    move-result-object v0

    iget-object p0, p0, Lvh/e;->c:Ln0/f;

    iget-object p0, p0, Ln0/f;->h:Ljava/lang/Object;

    check-cast p0, Lvh/b;

    sget v1, Lvh/b;->e:I

    invoke-virtual {p0, v0}, Landroidx/lifecycle/LiveData;->postValue(Ljava/lang/Object;)V

    return-void

    :pswitch_a
    move-object v2, p0

    check-cast v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v3, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->O:I

    sget-object v4, Lmf/a;->h:Lmf/a;

    iget-object p0, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z1:Lpf/m;

    iget v5, p0, Lpf/m;->c:I

    iget-object v6, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N1:Lcom/honeyspace/sdk/HoneyState;

    iget-boolean v7, p0, Lpf/m;->e:Z

    iget-boolean v8, p0, Lpf/m;->f:Z

    invoke-static/range {v2 .. v8}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->k(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILmf/a;ILcom/honeyspace/sdk/HoneyState;ZZ)V

    return-void

    :pswitch_b
    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    sget v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->r:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x1fe

    const/4 v14, 0x0

    invoke-static/range {v2 .. v14}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    return-void

    :pswitch_c
    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    sget v0, Lq6/b;->l:I

    const-string v0, "$rv"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v5, v5}, Landroidx/recyclerview/widget/RecyclerView;->fling(II)Z

    return-void

    :pswitch_d
    check-cast p0, Lpe/d;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lpe/d;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object v1, p0, Lpe/g;->e:Landroid/content/Context;

    iget-object p0, p0, Lpe/g;->h:Lcom/android/systemui/shared/recents/model/Task;

    invoke-static {v1, p0, v0}, Lge/b;->e(Landroid/content/Context;Lcom/android/systemui/shared/recents/model/Task;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V

    return-void

    :pswitch_e
    check-cast p0, Lne/c;

    iget p0, p0, Lne/c;->m:I

    if-eqz p0, :cond_8

    sget-object p0, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    sget-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->RECENTS_SCROLLING:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/performance/JankWrapper;->end(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    :cond_8
    return-void

    :pswitch_f
    check-cast p0, Lie/q1;

    sget-object v0, Lie/q1;->F:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lie/q1;->B:Lie/f;

    const-string v1, "recentsView"

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v2

    iget v2, v2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->Y:I

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    iget-object v0, p0, Lie/q1;->h:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-virtual {v0}, Lcom/honeyspace/recents/OverviewEventHandler;->getRequestFocus()Z

    move-result v2

    if-eqz v2, :cond_b

    iget-object v2, p0, Lie/q1;->B:Lie/f;

    if-eqz v2, :cond_a

    invoke-virtual {v2}, Landroid/view/View;->isInTouchMode()Z

    move-result v2

    if-eqz v2, :cond_b

    iget-object p0, p0, Lie/q1;->B:Lie/f;

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Landroid/view/View;->requestFocusFromTouch()Z

    invoke-virtual {v0, v5}, Lcom/honeyspace/recents/OverviewEventHandler;->setRequestFocus(Z)V

    goto :goto_3

    :cond_9
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_a
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_b
    :goto_3
    return-void

    :cond_c
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :pswitch_10
    check-cast p0, Lie/j0;

    sget v0, Lie/j0;->A:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lie/f;->getRunningTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object p0

    if-eqz p0, :cond_d

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    :cond_d
    return-void

    :pswitch_11
    check-cast p0, Lie/x;

    sget v0, Lie/x;->z:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lie/f;->getRunningTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object p0

    if-eqz p0, :cond_e

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    :cond_e
    return-void

    :pswitch_12
    check-cast p0, Lie/u;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lie/u;->c()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void

    :pswitch_13
    check-cast p0, Lie/f;

    sget v0, Lie/f;->u:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lie/f;->getNextTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object p0

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_f
    return-void

    :pswitch_14
    check-cast p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    sget v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->s:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->isPressed()Z

    move-result v0

    if-eqz v0, :cond_19

    iput-boolean v2, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->k:Z

    iget v7, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->i:I

    const/4 v0, 0x2

    if-eqz v7, :cond_11

    const/16 v6, 0x80

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    const/4 v5, 0x0

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->a(IIIJ)V

    iget v1, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->h:I

    if-ne v1, v3, :cond_10

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->getTaskbarNavButtonController()Lxd/m;

    move-result-object v1

    iget-object v1, v1, Lxd/m;->b:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {v1}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->notifyOnLongPressRecentsWithMultiStar()V

    :cond_10
    invoke-virtual {p0, v0}, Landroid/view/View;->sendAccessibilityEvent(I)V

    goto/16 :goto_4

    :cond_11
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->getTaskbarNavButtonController()Lxd/m;

    move-result-object v1

    iget p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->h:I

    iget-object v6, v1, Lxd/m;->b:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    if-eq p0, v2, :cond_14

    if-eq p0, v0, :cond_13

    if-eq p0, v3, :cond_14

    const/16 v0, 0x10

    if-eq p0, v0, :cond_12

    goto :goto_4

    :cond_12
    invoke-interface {v6}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->notifyAccessibilityButtonLongClicked()V

    goto :goto_4

    :cond_13
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    const-string v0, "invocation_type"

    const/4 v1, 0x5

    invoke-virtual {p0, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-interface {v6, p0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->startAssistant(Landroid/os/Bundle;)V

    goto :goto_4

    :cond_14
    iget v0, v1, Lxd/m;->f:I

    or-int/2addr p0, v0

    iput p0, v1, Lxd/m;->f:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-boolean p0, v1, Lxd/m;->h:Z

    if-nez p0, :cond_15

    goto :goto_4

    :cond_15
    iget-wide v9, v1, Lxd/m;->g:J

    const-wide/16 v11, 0x0

    cmp-long p0, v9, v11

    if-nez p0, :cond_16

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lxd/m;->g:J

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lxd/l;

    invoke-direct {v8, v1, v4}, Lxd/l;-><init>(Lxd/m;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    iput-object p0, v1, Lxd/m;->i:Lkotlinx/coroutines/Job;

    goto :goto_4

    :cond_16
    sub-long/2addr v7, v9

    iget-wide v9, v1, Lxd/m;->c:J

    cmp-long p0, v7, v9

    if-lez p0, :cond_17

    iput v5, v1, Lxd/m;->f:I

    iput-wide v11, v1, Lxd/m;->g:J

    goto :goto_4

    :cond_17
    iget p0, v1, Lxd/m;->f:I

    iget v0, v1, Lxd/m;->e:I

    and-int/2addr p0, v0

    if-ne p0, v0, :cond_19

    invoke-interface {v6}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->stopScreenPinning()V

    iget-object p0, v1, Lxd/m;->i:Lkotlinx/coroutines/Job;

    if-eqz p0, :cond_18

    invoke-static {p0, v4, v2, v4}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_18
    iput v5, v1, Lxd/m;->f:I

    iput-wide v11, v1, Lxd/m;->g:J

    :cond_19
    :goto_4
    return-void

    :pswitch_15
    check-cast p0, Lfd/v0;

    iget-object v0, p0, Lfd/v0;->s:Lbd/e;

    if-eqz v0, :cond_1b

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "exitStackedWidgetEdit itemId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lfd/v0;->g()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->clearHoneys()V

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-virtual {p0, v0}, Lfd/v0;->i(Lcom/honeyspace/sdk/HomeScreen;)V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->v()V

    goto :goto_5

    :cond_1a
    invoke-virtual {p0}, Lfd/v0;->j()Lkotlinx/coroutines/Job;

    :cond_1b
    :goto_5
    return-void

    :pswitch_16
    check-cast p0, Lac/i;

    sget v0, Lac/i;->r:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lac/i;->j:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-virtual {p0}, Lac/i;->d()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x1fe

    const/4 v14, 0x0

    invoke-static/range {v2 .. v14}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    return-void

    :pswitch_17
    check-cast p0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;

    sget v0, Lcom/honeyspace/ui/honeypots/homescreen/droptargetbar/CancelDropTargetBar;->m:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1c

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq v0, v3, :cond_1c

    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_6

    :cond_1c
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1d

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1d

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getDescendantFocusability()I

    move-result v0

    const/high16 v1, 0x60000

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    invoke-virtual {p0, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    :cond_1d
    :goto_6
    return-void

    :pswitch_18
    check-cast p0, Lbb/g;

    const-string v0, "$it"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/IconView;->setContentDescription()V

    return-void

    :pswitch_19
    check-cast p0, Lta/c;

    sget v0, Lta/c;->n:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lta/c;->i:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-virtual {p0}, Lta/c;->d()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x1fe

    const/4 v14, 0x0

    invoke-static/range {v2 .. v14}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    return-void

    :pswitch_1a
    check-cast p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    const-string v0, "$this_run"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    return-void

    :pswitch_1b
    check-cast p0, Lka/y1;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p0

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->S1:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_0
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lma/c1;

    invoke-direct {v8, p0, v4}, Lma/c1;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :pswitch_1c
    check-cast p0, Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;

    invoke-static {p0}, Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;->a(Lcom/honeyspace/ui/common/widget/CheckLongPressHelper;)V

    return-void

    :goto_7
    check-cast p0, Landroid/os/Bundle;

    sget-object v0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->i:Landroid/net/Uri;

    const-string v0, ""

    if-nez p0, :cond_1e

    goto :goto_8

    :cond_1e
    const-string v1, "screen_state"

    invoke-virtual {p0, v1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_8
    sget-object p0, Lk9/a;->m:Lzj/a;

    if-nez p0, :cond_1f

    const-string p0, "setScreenState"

    invoke-static {p0}, Lk9/a;->u0(Ljava/lang/String;)V

    goto :goto_9

    :cond_1f
    invoke-interface {p0, v0}, Lzj/a;->setScreenState(Ljava/lang/String;)V

    :goto_9
    return-void

    nop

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
