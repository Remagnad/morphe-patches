.class public final Lka/l0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lka/y1;


# direct methods
.method public constructor <init>(Lka/y1;)V
    .locals 0

    iput-object p1, p0, Lka/l0;->e:Lka/y1;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    iget-object p0, p0, Lka/l0;->e:Lka/y1;

    iget-object v0, p0, Lka/y1;->v:Lga/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    iget-object v0, v0, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->release()V

    :cond_0
    invoke-virtual {p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget-boolean v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->T0:Z

    iput-boolean v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->h:Z

    invoke-virtual {p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget-boolean v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->U0:Z

    iput-boolean v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->i:Z

    invoke-virtual {p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->V0:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "<set-?>"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->j:Ljava/lang/String;

    invoke-virtual {p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->W1:I

    iput v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->s:I

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v2, Lcom/honeyspace/sdk/AppScreen$OpenPopupFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenPopupFolder;

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    move v2, v4

    goto :goto_0

    :cond_1
    sget-object v2, Lcom/honeyspace/sdk/AppScreen$AddWidgetPopupFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$AddWidgetPopupFolder;

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    :goto_0
    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    sget-object v2, Lcom/honeyspace/sdk/AppScreen$PopupFolderSelect;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$PopupFolderSelect;

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    :goto_1
    if-eqz v4, :cond_3

    invoke-virtual {p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->k:Lcom/honeyspace/sdk/HoneyState;

    goto/16 :goto_2

    :cond_3
    sget-object v2, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v0

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    if-eqz v2, :cond_5

    invoke-virtual {p0}, Lka/y1;->j()Z

    move-result v4

    invoke-interface {v2, v4}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isMainState(Z)Z

    move-result v2

    iget-boolean v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->r:Z

    if-ne v2, v4, :cond_4

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    iput v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->m:I

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    iput v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->n:I

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->clear()V

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->o:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->p:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->E:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->q:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->y0:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->k:Lcom/honeyspace/sdk/HoneyState;

    goto :goto_2

    :cond_4
    sget-object v2, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->k:Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    goto :goto_2

    :cond_5
    const-string p0, "deviceStatusSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    invoke-virtual {p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->k:Lcom/honeyspace/sdk/HoneyState;

    :goto_2
    invoke-virtual {p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v0

    iget-object v2, p0, Lka/y1;->k:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-virtual {p0}, Lka/y1;->j()Z

    move-result v3

    invoke-interface {v2, v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isMainState(Z)Z

    move-result v2

    iput-boolean v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->r:Z

    invoke-virtual {p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->f1:I

    iput v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->l:I

    iget-object v0, p0, Lka/y1;->y:Lcom/honeyspace/ui/common/tips/TipPopup;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/tips/TipPopup;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_7

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/tips/TipPopup;->dismiss(Z)V

    :cond_7
    invoke-virtual {p0}, Lka/y1;->j()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h:Lia/a;

    check-cast v0, Lfa/q;

    iget-object v2, v0, Lfa/q;->z:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    iget-object v0, v0, Lfa/q;->A:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    :cond_8
    const-string v0, "unregisterMonetize()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lka/y1;->k()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lka/y1;->p:Lja/d;

    iget-object v0, v0, Lja/d;->hPluginManager:Lcom/honeyspace/common/plugin/HPluginManager;

    if-eqz v0, :cond_9

    const-class v1, Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    invoke-interface {v0, v1}, Lcom/honeyspace/common/plugin/HPluginManager;->removePluginListener(Ljava/lang/Class;)V

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "unregister DiscoverValueChangeObserver"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->T1:Ld1/a;

    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    goto :goto_3

    :cond_9
    const-string p0, "hPluginManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_a
    :goto_3
    invoke-static {p0}, Lka/y1;->c(Lka/y1;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_b
    const-string p0, "applistContainerBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
