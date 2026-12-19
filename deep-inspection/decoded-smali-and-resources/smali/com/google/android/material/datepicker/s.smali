.class public final Lcom/google/android/material/datepicker/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final h:I

.field public final i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;)V
    .locals 0

    iput p2, p0, Lcom/google/android/material/datepicker/s;->e:I

    iput-object p3, p0, Lcom/google/android/material/datepicker/s;->i:Ljava/lang/Object;

    iput p1, p0, Lcom/google/android/material/datepicker/s;->h:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    iget v1, v0, Lcom/google/android/material/datepicker/s;->e:I

    const/4 v3, 0x2

    const-string v4, "view"

    const/4 v5, 0x0

    const/4 v6, 0x1

    iget v7, v0, Lcom/google/android/material/datepicker/s;->h:I

    iget-object v0, v0, Lcom/google/android/material/datepicker/s;->i:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    check-cast v0, Lgj/a;

    check-cast v0, Lej/b;

    if-eq v7, v6, :cond_2

    if-eq v7, v3, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lej/a;->s:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    if-eqz v0, :cond_1

    move v5, v6

    :cond_1
    if-eqz v5, :cond_4

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->t()V

    goto :goto_0

    :cond_2
    iget-object v0, v0, Lej/a;->s:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    if-eqz v0, :cond_3

    move v5, v6

    :cond_3
    if-eqz v5, :cond_4

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->k:Lgi/m;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "closeCocktailPanel"

    invoke-static {v1, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Lgi/m;->a(Ljava/lang/String;)V

    new-array v1, v3, [I

    invoke-virtual {v2, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v3, Lp8/t;

    const/16 v4, 0xf

    invoke-direct {v3, v0, v2, v4, v1}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object v3, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->V:Lum/a;

    :cond_4
    :goto_0
    return-void

    :pswitch_1
    check-cast v0, Lnf/a;

    invoke-interface {v0, v7, v2}, Lnf/a;->_internalCallbackOnClick(ILandroid/view/View;)V

    return-void

    :pswitch_2
    check-cast v0, Lhe/a;

    check-cast v0, Lde/n;

    iget-object v1, v0, Lde/m;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object v0, v0, Lde/m;->h:Lee/b;

    if-eqz v1, :cond_5

    move v5, v6

    :cond_5
    if-eqz v5, :cond_6

    invoke-virtual {v1, v0, v6}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->c(Lee/b;Z)V

    :cond_6
    return-void

    :pswitch_3
    check-cast v0, Lwd/a;

    check-cast v0, Lud/b;

    iget-object v0, v0, Lud/a;->v:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    if-eqz v0, :cond_7

    move v5, v6

    :cond_7
    if-eqz v5, :cond_9

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->f()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lzd/r;

    const/4 v6, 0x0

    invoke-direct {v5, v0, v2, v6}, Lzd/r;-><init>(Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    move-object v2, v1

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_1

    :cond_8
    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->l:Lcom/honeyspace/common/log/SALogging;

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->e:Landroid/content/Context;

    const-string v10, "910"

    const-string v11, "D084"

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x38

    const/16 v17, 0x0

    invoke-static/range {v8 .. v17}, Lcom/honeyspace/common/log/SALogging;->insertEventLogDeX$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->k:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    invoke-interface {v1}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->taskbarPerformed()V

    sget-object v1, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->e:Landroid/content/Context;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x14

    const/4 v8, 0x0

    move-object v0, v1

    move-object v1, v3

    move-object/from16 v2, p1

    move-object v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move-object v7, v8

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->show$default(Lcom/honeyspace/common/utils/OverlayAppsHelper;Landroid/content/Context;Landroid/view/View;[IIIILjava/lang/Object;)V

    :cond_9
    :goto_1
    return-void

    :pswitch_4
    check-cast v0, Led/c;

    invoke-interface {v0, v7, v2}, Led/c;->_internalCallbackOnClick(ILandroid/view/View;)V

    return-void

    :pswitch_5
    check-cast v0, Lnc/a;

    check-cast v0, Llc/d;

    iget-object v0, v0, Llc/c;->k:Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;

    if-eqz v0, :cond_a

    move v5, v6

    :cond_a
    if-eqz v5, :cond_b

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    xor-int/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_b
    return-void

    :pswitch_6
    check-cast v0, Lub/a;

    invoke-interface {v0, v7, v2}, Lub/a;->_internalCallbackOnClick(ILandroid/view/View;)V

    return-void

    :pswitch_7
    check-cast v0, Lqa/a;

    invoke-interface {v0, v7, v2}, Lqa/a;->_internalCallbackOnClick(ILandroid/view/View;)V

    return-void

    :pswitch_8
    check-cast v0, Lcom/google/android/material/datepicker/u;

    iget-object v1, v0, Lcom/google/android/material/datepicker/u;->e:Lcom/google/android/material/datepicker/MaterialCalendar;

    iget-object v1, v1, Lcom/google/android/material/datepicker/MaterialCalendar;->j:Lcom/google/android/material/datepicker/l;

    iget v1, v1, Lcom/google/android/material/datepicker/l;->h:I

    invoke-static {v7, v1}, Lcom/google/android/material/datepicker/l;->a(II)Lcom/google/android/material/datepicker/l;

    move-result-object v1

    iget-object v0, v0, Lcom/google/android/material/datepicker/u;->e:Lcom/google/android/material/datepicker/MaterialCalendar;

    iget-object v2, v0, Lcom/google/android/material/datepicker/MaterialCalendar;->i:Lcom/google/android/material/datepicker/c;

    iget-object v3, v2, Lcom/google/android/material/datepicker/c;->e:Lcom/google/android/material/datepicker/l;

    iget-object v4, v3, Lcom/google/android/material/datepicker/l;->e:Ljava/util/Calendar;

    iget-object v5, v1, Lcom/google/android/material/datepicker/l;->e:Ljava/util/Calendar;

    invoke-virtual {v5, v4}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v4

    if-gez v4, :cond_c

    move-object v1, v3

    goto :goto_2

    :cond_c
    iget-object v2, v2, Lcom/google/android/material/datepicker/c;->h:Lcom/google/android/material/datepicker/l;

    iget-object v3, v2, Lcom/google/android/material/datepicker/l;->e:Ljava/util/Calendar;

    invoke-virtual {v5, v3}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v3

    if-lez v3, :cond_d

    move-object v1, v2

    :cond_d
    :goto_2
    invoke-virtual {v0, v1}, Lcom/google/android/material/datepicker/MaterialCalendar;->k(Lcom/google/android/material/datepicker/l;)V

    invoke-virtual {v0, v6}, Lcom/google/android/material/datepicker/MaterialCalendar;->l(I)V

    return-void

    :goto_3
    check-cast v0, Lpk/a;

    check-cast v0, Lok/b;

    if-eq v7, v6, :cond_10

    if-eq v7, v3, :cond_e

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_4

    :cond_e
    iget-object v0, v0, Lok/a;->o:Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;

    if-eqz v0, :cond_f

    move v5, v6

    :cond_f
    if-eqz v5, :cond_12

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->v:Landroidx/lifecycle/MutableLiveData;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    sget-object v2, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    const-string v3, "EG_206"

    const-string v4, "EG_2091"

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v10, 0x0

    invoke-static/range {v2 .. v10}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent$default(Lcom/honeyspace/common/log/SALoggingUtils;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;ILjava/lang/Object;)V

    goto :goto_4

    :cond_10
    iget-object v0, v0, Lok/a;->o:Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;

    if-eqz v0, :cond_11

    move v5, v6

    :cond_11
    if-eqz v5, :cond_12

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "showAllApps"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v1, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    iget-object v3, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->e:Landroid/content/Context;

    const/4 v4, 0x0

    const/4 v5, 0x2

    iget v6, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->I:I

    const/4 v7, 0x4

    const/4 v8, 0x0

    move-object v0, v1

    move-object v1, v3

    move-object/from16 v2, p1

    move-object v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move-object v7, v8

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->show$default(Lcom/honeyspace/common/utils/OverlayAppsHelper;Landroid/content/Context;Landroid/view/View;[IIIILjava/lang/Object;)V

    :cond_12
    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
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
