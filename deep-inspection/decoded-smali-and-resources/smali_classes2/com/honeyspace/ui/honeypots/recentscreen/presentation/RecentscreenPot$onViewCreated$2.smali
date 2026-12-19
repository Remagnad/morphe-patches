.class public final Lcom/honeyspace/ui/honeypots/recentscreen/presentation/RecentscreenPot$onViewCreated$2;
.super Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lvc/i;


# direct methods
.method public constructor <init>(Lvc/i;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/recentscreen/presentation/RecentscreenPot$onViewCreated$2;->e:Lvc/i;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPause(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 2

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/recentscreen/presentation/RecentscreenPot$onViewCreated$2;->e:Lvc/i;

    const-string p1, "onPause() called"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lvc/i;->o:Landroidx/appcompat/widget/f2;

    const/4 v0, 0x0

    const-string v1, "popupMenu"

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroidx/appcompat/widget/f2;->b()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lvc/i;->o:Landroidx/appcompat/widget/f2;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroidx/appcompat/widget/f2;->a()V

    goto :goto_0

    :cond_0
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->z:Landroidx/lifecycle/MutableLiveData;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object p0, p0, Lvc/i;->j:Lcom/honeyspace/sdk/HoneySharedData;

    const-string p1, "RecentShowing"

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_1
    return-void

    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final onResume(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 4

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "onResume() called"

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/recentscreen/presentation/RecentscreenPot$onViewCreated$2;->e:Lvc/i;

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object p1

    iget-object v0, p1, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->V:Landroidx/lifecycle/MutableLiveData;

    sget-object v1, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getMINIMAL_BATTERY_USE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->l:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {p1, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v2, :cond_1

    move p1, v2

    goto :goto_1

    :cond_1
    :goto_0
    move p1, v1

    :goto_1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object p1

    iget-object v0, p1, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->z:Landroidx/lifecycle/MutableLiveData;

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->B:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ltc/a;

    const/4 v3, 0x0

    if-eqz p1, :cond_2

    iget-object p1, p1, Ltc/a;->c:Landroid/content/Intent;

    goto :goto_2

    :cond_2
    move-object p1, v3

    :goto_2
    if-eqz p1, :cond_3

    move p1, v2

    goto :goto_3

    :cond_3
    move p1, v1

    :goto_3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object p1, p0, Lvc/i;->payHandler:Lcom/honeyspace/ui/common/SPayHandler;

    if-eqz p1, :cond_5

    invoke-virtual {p1, v1, v2}, Lcom/honeyspace/ui/common/SPayHandler;->updateSpayHandler(ZZ)V

    iget-object p0, p0, Lvc/i;->j:Lcom/honeyspace/sdk/HoneySharedData;

    const-string p1, "RecentShowing"

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    if-nez p0, :cond_4

    goto :goto_4

    :cond_4
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_4
    return-void

    :cond_5
    const-string p0, "payHandler"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method
