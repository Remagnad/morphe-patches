.class public final Lq4/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lq4/e;->e:I

    iput-object p2, p0, Lq4/e;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lq4/e;->e:I

    iget-object p0, p0, Lq4/e;->h:Ljava/lang/Object;

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    check-cast p0, Lie/u;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "collect leashRunningTaskId : "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput p1, p0, Lie/u;->o:I

    return-object v0

    :sswitch_1
    check-cast p0, Lg9/g3;

    iget-object p1, p0, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget v1, p0, Lg9/g3;->l:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lg9/g3;->l:I

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    move-object v0, p0

    :cond_0
    return-object v0

    :goto_0
    check-cast p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->N:Landroidx/lifecycle/MutableLiveData;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0xa -> :sswitch_1
        0x16 -> :sswitch_0
    .end sparse-switch
.end method

.method public final b(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lq4/e;->e:I

    const-string v2, "package changed"

    iget-object p0, p0, Lq4/e;->h:Ljava/lang/Object;

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    instance-of v3, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    :goto_0
    if-eqz v3, :cond_1

    check-cast p0, Lg9/n0;

    iget-object p1, p0, Lg9/n0;->l:Ljava/lang/String;

    invoke-static {p1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget p1, p0, Lg9/n0;->D:I

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lg9/n0;->D:I

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1

    move-object v0, p0

    :cond_1
    return-object v0

    :goto_1
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    if-eqz v1, :cond_2

    move v1, v3

    goto :goto_2

    :cond_2
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    :goto_2
    if-eqz v1, :cond_3

    goto :goto_3

    :cond_3
    instance-of v3, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    :goto_3
    if-eqz v3, :cond_4

    check-cast p0, Lg9/t2;

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget v1, p0, Lg9/t2;->m:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lg9/t2;->m:I

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_4

    move-object v0, p0

    :cond_4
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method

.method public final c(Ljava/lang/Boolean;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    sget-object p2, Lmm/n;->a:Lmm/n;

    iget v0, p0, Lq4/e;->e:I

    const-string v1, "foldFlow : finish"

    const-string v2, "isFold"

    iget-object p0, p0, Lq4/e;->h:Ljava/lang/Object;

    sparse-switch v0, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    check-cast p0, Lcom/honeyspace/search/ui/setting/SearchLocationSettingActivity;

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-object p2

    :sswitch_1
    check-cast p0, Lf9/f;

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    iget p1, p0, Lf9/f;->h:I

    :goto_0
    iput p1, p0, Lf9/f;->k:I

    invoke-virtual {p0}, Lf9/f;->a()V

    return-object p2

    :goto_1
    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2

    check-cast p0, Lcom/honeyspace/search/ui/setting/SearchMainSettingActivity;

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_2
    return-object p2

    :sswitch_data_0
    .sparse-switch
        0x5 -> :sswitch_1
        0xc -> :sswitch_0
    .end sparse-switch
.end method

.method public final d(Ljava/lang/Integer;)Ljava/lang/Object;
    .locals 8

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lq4/e;->e:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-object p0, p0, Lq4/e;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    check-cast p0, Landroidx/preference/Preference;

    const-string v1, "null cannot be cast to non-null type androidx.preference.SwitchPreferenceCompat"

    invoke-static {p0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroidx/preference/SwitchPreferenceCompat;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez p1, :cond_1

    move v2, v3

    :cond_1
    :goto_0
    invoke-virtual {p0, v2}, Landroidx/preference/TwoStatePreference;->X(Z)V

    return-object v0

    :pswitch_1
    check-cast p0, Lq4/i;

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v3, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result p1

    if-nez p1, :cond_3

    const/4 p1, 0x5

    goto :goto_2

    :cond_3
    :goto_1
    const/4 p1, -0x1

    :goto_2
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    return-object v0

    :goto_3
    check-cast p0, Lcom/android/quickstep/RecentsActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "minimalBatteryUse: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-nez p1, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v3, :cond_5

    move p1, v3

    goto :goto_5

    :cond_5
    :goto_4
    move p1, v2

    :goto_5
    const/4 v1, 0x0

    const/high16 v4, 0x100000

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/Window;->clearFlags(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/high16 v4, -0x1000000

    invoke-virtual {v2, v4}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f060280

    invoke-virtual {v5, v6, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v5

    invoke-direct {v4, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_6

    :cond_6
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v5, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v4, v5}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_6
    if-nez p1, :cond_a

    iget-object p1, p0, Lcom/android/quickstep/RecentsActivity;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    const-string v2, "backgroundManager"

    if-eqz p1, :cond_9

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroidx/activity/i;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v6

    const-string v7, "lifecycle"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, p0, v4, v6}, Lcom/honeyspace/sdk/BackgroundManager;->addWallpaperView(Landroid/content/Context;Landroid/view/ViewGroup;Landroidx/lifecycle/Lifecycle;)V

    iget-object p1, p0, Lcom/android/quickstep/RecentsActivity;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    if-eqz p1, :cond_8

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v4

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroidx/activity/i;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v5

    invoke-static {v5, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, p0, v4, v5}, Lcom/honeyspace/sdk/BackgroundManager;->addViews(Landroid/content/Context;Landroid/view/ViewGroup;Landroidx/lifecycle/Lifecycle;)V

    iget-object p1, p0, Lcom/android/quickstep/RecentsActivity;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    sget-object v2, Lcom/honeyspace/sdk/RecentScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/RecentScreen$Normal;

    invoke-interface {p1, v1, p0, v2, v3}, Lcom/honeyspace/sdk/BackgroundManager;->checkAndUpdateBackgroundEffect(Landroid/content/res/Resources;ILcom/honeyspace/sdk/HoneyBackground;Z)V

    goto :goto_7

    :cond_7
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_8
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_9
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_a
    :goto_7
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final e(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    sget-object p2, Lmm/n;->a:Lmm/n;

    iget v0, p0, Lq4/e;->e:I

    iget-object p0, p0, Lq4/e;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    check-cast p0, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "loadItems() collected : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;->o:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;->o:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;->q:Landroidx/lifecycle/MutableLiveData;

    const/4 v0, 0x1

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;->p:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lod/a;

    iget-object v2, v2, Lod/a;->a:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "packageDetails.toString()"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "context"

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;->e:Landroid/content/Context;

    invoke-static {v1, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Ltf/d;

    invoke-direct {p1, v1}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance v1, Ltf/a;

    invoke-direct {v1}, Ltf/a;-><init>()V

    const-string v2, "Suggested apps"

    iput-object v2, v1, Ltf/a;->a:Ljava/lang/String;

    iput-object v0, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {p1, v1}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;->B:Lkotlinx/coroutines/Job;

    return-object p2

    :goto_1
    check-cast p0, Laf/j;

    invoke-virtual {p0}, Laf/j;->a()Laf/g;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "itemList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Laf/g;->i:Ljava/util/List;

    iget-object p0, p0, Laf/g;->j:Landroidx/recyclerview/widget/g;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/g;->b(Ljava/util/List;)V

    return-object p2

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_0
    .end packed-switch
.end method

.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lq4/e;->e:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget-object v5, p0, Lq4/e;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_d

    :pswitch_0
    check-cast p1, Lef/k;

    check-cast v5, Lgf/f;

    iget-object p0, v5, Lgf/f;->d:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p2

    iget v1, v5, Lgf/f;->a:I

    if-lt p2, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_0
    return-object v0

    :pswitch_1
    check-cast p1, Lye/g;

    instance-of p0, p1, Lye/b;

    if-eqz p0, :cond_7

    check-cast v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;

    iget-object p0, v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->i:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Lye/a;

    iget v1, v1, Lye/a;->a:I

    invoke-virtual {p1}, Lye/g;->a()Lye/a;

    move-result-object v6

    iget v6, v6, Lye/a;->a:I

    if-ne v1, v6, :cond_2

    move v1, v2

    goto :goto_1

    :cond_2
    move v1, v3

    :goto_1
    if-eqz v1, :cond_1

    goto :goto_2

    :cond_3
    move-object p2, v4

    :goto_2
    check-cast p2, Lye/a;

    iget-object p0, v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->i:Ljava/util/ArrayList;

    iget-object v1, v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->k:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz p2, :cond_6

    iget-object v2, p2, Lye/a;->c:Landroid/content/ComponentName;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_4
    move-object v2, v4

    :goto_3
    invoke-virtual {p1}, Lye/g;->a()Lye/a;

    move-result-object v6

    iget-object v6, v6, Lye/a;->c:Landroid/content/ComponentName;

    if-eqz v6, :cond_5

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    :cond_5
    invoke-static {v2, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Lye/g;->a()Lye/a;

    move-result-object p1

    invoke-virtual {v5, p1, v3}, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->a(Lye/a;I)Lmm/n;

    invoke-static {p0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v1, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_6
    invoke-virtual {p1}, Lye/g;->a()Lye/a;

    move-result-object p1

    invoke-virtual {v5, p1, v3}, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->a(Lye/a;I)Lmm/n;

    invoke-static {p0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v1, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_7
    instance-of p0, p1, Lye/f;

    if-eqz p0, :cond_8

    check-cast v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;

    iget-object p0, v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->i:Ljava/util/ArrayList;

    new-instance p2, Ljc/q1;

    const/4 v1, 0x7

    invoke-direct {p2, v1, p1}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    new-instance p1, Lbf/c;

    invoke-direct {p1, v3, p2}, Lbf/c;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    iget-object p0, v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->i:Ljava/util/ArrayList;

    invoke-static {p0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    iget-object p1, v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->k:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_8
    instance-of p0, p1, Lye/d;

    if-nez p0, :cond_11

    instance-of p0, p1, Lye/e;

    if-eqz p0, :cond_c

    check-cast v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;

    iget-object p0, v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->i:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Lye/a;

    iget v1, v1, Lye/a;->a:I

    invoke-virtual {p1}, Lye/g;->a()Lye/a;

    move-result-object v6

    iget v6, v6, Lye/a;->a:I

    if-ne v1, v6, :cond_a

    move v1, v2

    goto :goto_4

    :cond_a
    move v1, v3

    :goto_4
    if-eqz v1, :cond_9

    move-object v4, p2

    :cond_b
    check-cast v4, Lye/a;

    if-eqz v4, :cond_11

    iget-object p0, v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->i:Ljava/util/ArrayList;

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Lye/g;->a()Lye/a;

    move-result-object p0

    invoke-virtual {v5, p0, v3}, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->a(Lye/a;I)Lmm/n;

    goto :goto_6

    :cond_c
    instance-of p0, p1, Lye/c;

    if-eqz p0, :cond_11

    check-cast v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;

    iget-object p0, v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->i:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Lye/a;

    iget v1, v1, Lye/a;->a:I

    invoke-virtual {p1}, Lye/g;->a()Lye/a;

    move-result-object v6

    iget v6, v6, Lye/a;->a:I

    if-ne v1, v6, :cond_e

    move v1, v2

    goto :goto_5

    :cond_e
    move v1, v3

    :goto_5
    if-eqz v1, :cond_d

    move-object v4, p2

    :cond_f
    check-cast v4, Lye/a;

    if-eqz v4, :cond_10

    invoke-virtual {p1}, Lye/g;->a()Lye/a;

    move-result-object p0

    iget p0, p0, Lye/a;->g:I

    iput p0, v4, Lye/a;->g:I

    :cond_10
    iget-object p0, v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->i:Ljava/util/ArrayList;

    invoke-static {p0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    iget-object p1, v5, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;->k:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_11
    :goto_6
    return-object v0

    :pswitch_2
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, Lq4/e;->e(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    return-object v0

    :pswitch_3
    check-cast p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;

    check-cast v5, Ljava/util/List;

    invoke-interface {v5, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    :pswitch_4
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lq4/e;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_5
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lq4/e;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_6
    check-cast p1, Landroid/view/MotionEvent;

    check-cast v5, Lde/k;

    iget-object p0, v5, Lde/k;->i:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->a(Landroid/view/MotionEvent;)V

    return-object v0

    :pswitch_7
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1, p2}, Lq4/e;->f(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_8
    check-cast p1, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    check-cast v5, Lie/n;

    invoke-virtual {v5}, Lie/n;->a()Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySpaceManager;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p0

    const-string v1, "TaskPositionEvent"

    invoke-static {p0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p0

    if-eqz p0, :cond_12

    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_12

    move-object v0, p0

    :cond_12
    return-object v0

    :pswitch_9
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1, p2}, Lq4/e;->f(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_a
    check-cast p1, Lcom/honeyspace/sdk/NaviMode;

    check-cast v5, Lxd/d;

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onNavigationModeUpdate: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, v5, Lxd/d;->u:Lcom/android/systemui/shared/rotation/RotationButtonController;

    sget-object p2, Lxd/a;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, p2, p1

    if-eq p1, v2, :cond_14

    const/4 p2, 0x2

    if-eq p1, p2, :cond_13

    const/4 p2, 0x3

    if-eq p1, p2, :cond_13

    goto :goto_7

    :cond_13
    move v3, p2

    :cond_14
    :goto_7
    invoke-virtual {p0, v3}, Lcom/android/systemui/shared/rotation/RotationButtonController;->onNavigationModeChanged(I)V

    return-object v0

    :pswitch_b
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, Lq4/e;->e(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    return-object v0

    :pswitch_c
    check-cast p1, Lyc/f;

    instance-of p0, p1, Lyc/a;

    if-eqz p0, :cond_15

    check-cast v5, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object p0

    invoke-static {v5, p0, p2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->a(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lyc/g;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1c

    :goto_8
    move-object v0, p0

    goto/16 :goto_9

    :cond_15
    instance-of p0, p1, Lyc/e;

    if-eqz p0, :cond_17

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object p0

    iget-object p0, p0, Lyc/g;->i:Landroid/content/ComponentName;

    if-eqz p0, :cond_16

    invoke-static {p0}, Lcom/honeyspace/ui/common/dex/ExclusiveTasksKt;->checkExclusiveTask(Landroid/content/ComponentName;)Z

    move-result p0

    if-nez p0, :cond_1c

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object p0

    iget-boolean p0, p0, Lyc/g;->p:Z

    if-eqz p0, :cond_16

    goto/16 :goto_9

    :cond_16
    check-cast v5, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object p0

    iget p0, p0, Lyc/g;->e:I

    invoke-static {v5, p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->b(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;I)V

    goto/16 :goto_9

    :cond_17
    instance-of p0, p1, Lyc/c;

    if-nez p0, :cond_1c

    instance-of p0, p1, Lyc/d;

    if-eqz p0, :cond_18

    check-cast v5, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object p0

    invoke-static {v5, p0, p2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->a(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lyc/g;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1c

    goto :goto_8

    :cond_18
    instance-of p0, p1, Lyc/b;

    if-eqz p0, :cond_1c

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object p0

    iget-object p0, p0, Lyc/g;->i:Landroid/content/ComponentName;

    if-eqz p0, :cond_19

    invoke-static {p0}, Lcom/honeyspace/ui/common/dex/ExclusiveTasksKt;->checkExclusiveTask(Landroid/content/ComponentName;)Z

    move-result p0

    if-nez p0, :cond_1c

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object p0

    iget-boolean p0, p0, Lyc/g;->p:Z

    if-eqz p0, :cond_19

    goto :goto_9

    :cond_19
    check-cast v5, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iget-object p0, v5, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->t:Lcom/honeyspace/common/reflection/UserManagerReflection;

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object v1

    iget v1, v1, Lyc/g;->h:I

    invoke-virtual {p0, v1}, Lcom/honeyspace/common/reflection/UserManagerReflection;->isSecondaryorGuestUser(I)Z

    move-result p0

    if-eqz p0, :cond_1a

    goto :goto_9

    :cond_1a
    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object p0

    iget p0, p0, Lyc/g;->m:I

    iget-object v1, v5, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->o:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->getPrimaryDisplayId()I

    move-result v1

    if-eq p0, v1, :cond_1b

    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object p0

    iget p0, p0, Lyc/g;->e:I

    invoke-static {v5, p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->b(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;I)V

    goto :goto_9

    :cond_1b
    invoke-virtual {p1}, Lyc/f;->a()Lyc/g;

    move-result-object p0

    invoke-static {v5, p0, p2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->a(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lyc/g;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1c

    goto/16 :goto_8

    :cond_1c
    :goto_9
    return-object v0

    :pswitch_d
    check-cast p1, Landroid/graphics/Point;

    check-cast v5, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget p0, p1, Landroid/graphics/Point;->x:I

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0

    :pswitch_e
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1, p2}, Lq4/e;->c(Ljava/lang/Boolean;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    return-object v0

    :pswitch_f
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1, p2}, Lq4/e;->c(Ljava/lang/Boolean;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    return-object v0

    :pswitch_10
    check-cast p1, Lmm/k;

    iget-object p0, p1, Lmm/k;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    check-cast v5, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    iget-object p1, p1, Lmm/k;->e:Ljava/lang/Object;

    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "searchKeyword: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "+"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_1d

    goto :goto_a

    :cond_1d
    move v2, v3

    :goto_a
    if-eqz v2, :cond_1e

    goto :goto_b

    :cond_1e
    if-eqz p0, :cond_1f

    move-object v4, p2

    :cond_1f
    iput-object v4, v5, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->q:Ljava/lang/String;

    iget-object v1, v5, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz p0, :cond_20

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_20

    invoke-virtual {v5}, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->c()V

    goto :goto_b

    :cond_20
    iget-object p0, v5, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->h:Lo9/n;

    invoke-virtual {p0, p2}, Lo9/n;->a(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "startSearchWith: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_b
    return-object v0

    :pswitch_11
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lq4/e;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_12
    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    invoke-virtual {p0, p1, p2}, Lq4/e;->b(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_13
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1, p2}, Lq4/e;->f(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_14
    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    invoke-virtual {p0, p1, p2}, Lq4/e;->b(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_15
    check-cast p1, Ljava/util/Locale;

    check-cast v5, Lf9/p1;

    invoke-virtual {v5}, Lf9/p1;->getTAG()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "locale update: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v5}, Lf9/p1;->getCandidateSearchableList()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_21

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lf9/c1;

    iput-object v4, p1, Lf9/c1;->g:Ljava/lang/String;

    iget p2, p1, Lf9/c1;->b:I

    iput p2, p1, Lf9/c1;->l:I

    goto :goto_c

    :cond_21
    return-object v0

    :pswitch_16
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1, p2}, Lq4/e;->c(Ljava/lang/Boolean;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    return-object v0

    :pswitch_17
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    check-cast v5, Lcom/honeyspace/core/repository/l2;

    iget-object p0, v5, Lcom/honeyspace/core/repository/l2;->k:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v5}, Lcom/honeyspace/core/repository/l2;->a(Lcom/honeyspace/core/repository/l2;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_22

    move-object v0, p0

    :cond_22
    return-object v0

    :pswitch_18
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lq4/e;->d(Ljava/lang/Integer;)Ljava/lang/Object;

    return-object v0

    :pswitch_19
    check-cast p1, Lq8/l;

    check-cast v5, Lcom/android/launcher3/SearchIndexProvider;

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "space changed : "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_23

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    if-eqz p0, :cond_23

    sget-object p1, Lcom/android/launcher3/SearchIndexProvider;->s:Landroid/net/Uri;

    invoke-virtual {p0, p1, v4}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    :cond_23
    invoke-virtual {v5}, Lcom/android/launcher3/SearchIndexProvider;->n()V

    return-object v0

    :pswitch_1a
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lq4/e;->d(Ljava/lang/Integer;)Ljava/lang/Object;

    return-object v0

    :pswitch_1b
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lq4/e;->d(Ljava/lang/Integer;)Ljava/lang/Object;

    return-object v0

    :goto_d
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1, p2}, Lq4/e;->f(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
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

.method public final f(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lq4/e;->e:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-object p0, p0, Lq4/e;->h:Ljava/lang/Object;

    sparse-switch v1, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    check-cast p0, Lie/q1;

    sget-object p1, Lie/q1;->F:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->t()V

    return-object v0

    :sswitch_1
    if-eqz p1, :cond_0

    move-object p1, p0

    check-cast p1, Lxd/r0;

    invoke-virtual {p1}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p2

    iget-object p2, p2, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->K:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    if-ne p2, v3, :cond_0

    invoke-virtual {p1}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Z:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    check-cast p0, Lxd/r0;

    iget-object p1, p0, Lxd/r0;->o:Lxd/f1;

    iget-object p2, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz p2, :cond_1

    new-instance v1, Lxd/i0;

    invoke-direct {v1, v3, v2, p0}, Lxd/i0;-><init>(ZILjava/lang/Object;)V

    invoke-virtual {p1, p2, v3, v1}, Lxd/f1;->a(Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;ZLjava/lang/Runnable;)V

    return-object v0

    :cond_1
    const-string p0, "taskbarContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :sswitch_2
    check-cast p0, Lg9/b2;

    iget-object v1, p0, Lg9/b2;->n:Ljava/lang/String;

    const-string v2, "Pref changed: Directory "

    invoke-static {v2, p1, v1}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    iget p1, p0, Lg9/b2;->u:I

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lg9/b2;->u:I

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_2

    move-object v0, p0

    :cond_2
    return-object v0

    :goto_1
    check-cast p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "initInputMonitor: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget p2, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->q:I

    const-string p2, "naviMode changed"

    invoke-virtual {p0, p2}, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->a(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    const-string p1, "initInputMonitor, reason : naviMode changed"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :try_start_0
    new-instance p1, Lcom/android/systemui/shared/system/InputMonitorCompat;

    const-string p2, "swipe-up"

    invoke-direct {p1, p2, v2}, Lcom/android/systemui/shared/system/InputMonitorCompat;-><init>(Ljava/lang/String;I)V

    iput-object p1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->k:Lcom/android/systemui/shared/system/InputMonitorCompat;
    :try_end_0
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v1

    new-instance v2, Lll/u;

    invoke-direct {v2, p0}, Lll/u;-><init>(Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;)V

    invoke-virtual {p1, p2, v1, v2}, Lcom/android/systemui/shared/system/InputMonitorCompat;->getInputReceiver(Landroid/os/Looper;Landroid/view/Choreographer;Lcom/android/systemui/shared/system/InputChannelCompat$InputEventListener;)Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->l:Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->b()Lcom/honeyspace/gesture/GestureInputHandler;

    move-result-object p1

    iget-object p2, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->k:Lcom/android/systemui/shared/system/InputMonitorCompat;

    iget-object v1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->l:Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;

    invoke-virtual {p1, p2, v1}, Lcom/honeyspace/gesture/GestureInputHandler;->setMonitor(Lcom/android/systemui/shared/system/InputMonitorCompat;Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;)V

    goto :goto_2

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    :goto_2
    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_EXTRA_DISPLAY()Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_3

    :cond_4
    const-string p1, "initExtraInputMonitor, reason : naviMode changed"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :try_start_1
    new-instance p1, Lcom/android/systemui/shared/system/InputMonitorCompat;

    const-string p2, "extra-swipe-up"

    invoke-direct {p1, p2, v3}, Lcom/android/systemui/shared/system/InputMonitorCompat;-><init>(Ljava/lang/String;I)V

    iput-object p1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->n:Lcom/android/systemui/shared/system/InputMonitorCompat;
    :try_end_1
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_1 .. :try_end_1} :catch_1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v1

    new-instance v2, Lll/b;

    invoke-direct {v2, p0}, Lll/b;-><init>(Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;)V

    invoke-virtual {p1, p2, v1, v2}, Lcom/android/systemui/shared/system/InputMonitorCompat;->getInputReceiver(Landroid/os/Looper;Landroid/view/Choreographer;Lcom/android/systemui/shared/system/InputChannelCompat$InputEventListener;)Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->o:Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->b()Lcom/honeyspace/gesture/GestureInputHandler;

    move-result-object p1

    iget-object p2, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->n:Lcom/android/systemui/shared/system/InputMonitorCompat;

    iget-object p0, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->o:Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;

    invoke-virtual {p1, p2, p0}, Lcom/honeyspace/gesture/GestureInputHandler;->setExtraMonitor(Lcom/android/systemui/shared/system/InputMonitorCompat;Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;)V

    goto :goto_3

    :catch_1
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "initExtraInputMonitor, "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_3
    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x8 -> :sswitch_2
        0x12 -> :sswitch_1
        0x14 -> :sswitch_0
    .end sparse-switch
.end method
