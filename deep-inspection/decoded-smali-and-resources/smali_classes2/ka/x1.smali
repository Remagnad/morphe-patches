.class public final Lka/x1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Z

.field public final synthetic h:Lka/y1;


# direct methods
.method public constructor <init>(Lka/y1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lka/x1;->h:Lka/y1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lka/x1;

    iget-object p0, p0, Lka/x1;->h:Lka/y1;

    invoke-direct {v0, p0, p2}, Lka/x1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    iput-boolean p0, v0, Lka/x1;->e:Z

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lka/x1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lka/x1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lka/x1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean p1, p0, Lka/x1;->e:Z

    iget-object p0, p0, Lka/x1;->h:Lka/y1;

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->K0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move v3, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v3, v2

    :goto_1
    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L0(Z)V

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->K0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "updateWorkTabItems() showWorkTab: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", showMonetizeTab: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_c

    iget-object p1, p0, Lka/y1;->z:Ljava/lang/String;

    const-string v0, "resetSearch"

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    iget-object p1, p0, Lka/y1;->v:Lga/c;

    const/4 v0, 0x0

    const-string v3, "applistContainerBinding"

    if-eqz p1, :cond_b

    iget-object p1, p1, Lga/c;->j:Lga/e;

    iget-object p1, p1, Lga/e;->e:Lcom/google/android/material/tabs/TabLayout;

    const-string v4, "applistContainerBinding.\u2026Button.workspaceTabLayout"

    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout;->getTabCount()I

    move-result v4

    move v5, v1

    move v6, v5

    move v7, v6

    :goto_2
    const-string v8, "Personal"

    const-string v9, "Work"

    if-ge v5, v4, :cond_4

    invoke-virtual {p1, v5}, Lcom/google/android/material/tabs/TabLayout;->l(I)Lz6/g;

    move-result-object v10

    if-eqz v10, :cond_3

    iget-object v11, v10, Lz6/g;->a:Ljava/lang/Object;

    invoke-static {v11, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    move v6, v2

    :cond_2
    iget-object v8, v10, Lz6/g;->a:Ljava/lang/Object;

    invoke-static {v8, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    move v7, v2

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    iget-object v4, p0, Lka/y1;->l:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    iget-object v5, p1, Lcom/google/android/material/tabs/TabLayout;->j:Ljava/util/ArrayList;

    if-nez v6, :cond_5

    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout;->m()Lz6/g;

    move-result-object v6

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getAllAppsPersonalTab()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Lz6/g;->b(Ljava/lang/CharSequence;)V

    iput-object v8, v6, Lz6/g;->a:Ljava/lang/Object;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v11

    invoke-virtual {p1, v6, v11, v10}, Lcom/google/android/material/tabs/TabLayout;->d(Lz6/g;IZ)V

    :cond_5
    if-nez v7, :cond_6

    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout;->m()Lz6/g;

    move-result-object v6

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getAllAppsWorkTab()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lz6/g;->b(Ljava/lang/CharSequence;)V

    iput-object v9, v6, Lz6/g;->a:Ljava/lang/Object;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    invoke-virtual {p1, v6, v2, v5}, Lcom/google/android/material/tabs/TabLayout;->d(Lz6/g;IZ)V

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getAllAppsPersonalTab()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getAllAppsWorkTab()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "allAppsPersonalTab: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", allAppsWorkTab: "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lka/y1;->j()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f060029

    invoke-virtual {v4, v5, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V

    invoke-static {v4, v4}, Lcom/google/android/material/tabs/TabLayout;->j(II)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {p1, v4}, Lcom/google/android/material/tabs/TabLayout;->setTabTextColors(Landroid/content/res/ColorStateList;)V

    :cond_6
    iget-object p1, p0, Lka/y1;->v:Lga/c;

    if-eqz p1, :cond_a

    iget-object p1, p1, Lga/c;->j:Lga/e;

    iget-object v0, p1, Lga/e;->e:Lcom/google/android/material/tabs/TabLayout;

    iget-object v0, v0, Lcom/google/android/material/tabs/TabLayout;->L:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    new-instance v0, Lz6/j;

    invoke-direct {v0, v2, p0}, Lz6/j;-><init>(ILjava/lang/Object;)V

    iget-object p1, p1, Lga/e;->e:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {p1, v0}, Lcom/google/android/material/tabs/TabLayout;->c(Lz6/d;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "com.honeyspace.data.prefs"

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "work_profile_edu_shown"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    xor-int/2addr p1, v2

    invoke-virtual {p0}, Lka/y1;->k()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->U0:Z

    if-eqz v0, :cond_7

    const-string v8, "Monetize"

    goto :goto_3

    :cond_7
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->T0:Z

    if-nez v0, :cond_8

    if-eqz p1, :cond_9

    :cond_8
    move-object v8, v9

    :cond_9
    :goto_3
    invoke-virtual {p0, v8}, Lka/y1;->n(Ljava/lang/String;)V

    goto :goto_4

    :cond_a
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_b
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_c
    :goto_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
