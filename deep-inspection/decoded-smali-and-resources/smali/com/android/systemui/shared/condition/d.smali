.class public final synthetic Lcom/android/systemui/shared/condition/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/shared/condition/d;->a:I

    iput-object p2, p0, Lcom/android/systemui/shared/condition/d;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 9

    iget v0, p0, Lcom/android/systemui/shared/condition/d;->a:I

    const-string v1, "this$0"

    const/4 v2, 0x0

    iget-object p0, p0, Lcom/android/systemui/shared/condition/d;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    check-cast p0, Ljava/lang/String;

    check-cast p1, Lwh/d;

    iget-object v0, p1, Lwh/d;->f:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    iget-object v0, p1, Lwh/d;->c:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setSelected(Z)V

    invoke-virtual {v0, v2, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    iget-object p1, p1, Lwh/d;->b:Landroid/widget/RadioButton;

    invoke-virtual {p1, p0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return-void

    :pswitch_1
    check-cast p0, Landroid/view/ViewGroup;

    check-cast p1, Lwh/d;

    iget-object p1, p1, Lwh/d;->a:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :pswitch_2
    check-cast p0, Ly1/a;

    check-cast p1, Lvh/c;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_0

    iget-object p1, p1, Lvh/c;->b:Landroidx/lifecycle/LiveData;

    if-eqz p1, :cond_0

    iget-object p0, p0, Ly1/a;->c:Ljava/lang/Object;

    check-cast p0, Landroidx/lifecycle/LifecycleOwner;

    invoke-virtual {p1, p0}, Landroidx/lifecycle/LiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    :cond_0
    return-void

    :pswitch_3
    check-cast p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    check-cast p1, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->f(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;)V

    return-void

    :pswitch_4
    check-cast p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->c(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Ljava/lang/Boolean;)V

    return-void

    :pswitch_5
    check-cast p0, Lp8/c;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ExpandableAppsGrid  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v0, "enable"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lp8/y;->i:Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lp8/x;

    if-eqz p1, :cond_5

    iget-object v1, p1, Lp8/x;->b:Lcom/sec/android/app/launcher/plugins/Plugin;

    instance-of v3, v1, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;

    if-eqz v3, :cond_1

    check-cast v1, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    if-eqz v1, :cond_5

    invoke-interface {v1}, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;->getAppsNumColumns()I

    move-result v3

    invoke-interface {v1}, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;->getAppsNumRows()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "appsNumColumns="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " appsNumRows="

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lp8/y;->c()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v3

    iget-boolean v4, p1, Lp8/x;->a:Z

    if-eqz v4, :cond_4

    invoke-interface {v1}, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;->getAppsNumColumns()I

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;->getAppsNumRows()I

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-interface {v1}, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;->getAppsNumColumns()I

    move-result v0

    if-ne p1, v0, :cond_3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-interface {v1}, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;->getAppsNumRows()I

    move-result v0

    if-ne p1, v0, :cond_3

    const-string p1, "apps grid is same"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v0, :cond_5

    const/4 p0, 0x0

    const/4 p1, 0x0

    new-instance v4, Lp8/a;

    invoke-direct {v4, v3, v1, v2}, Lp8/a;-><init>(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, v4

    move v4, v5

    move-object v5, v6

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_2

    :cond_4
    :goto_1
    iput-boolean v0, p1, Lp8/x;->a:Z

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-interface {v1, p0, p1}, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;->setCurrentAppsGrid(II)V

    :cond_5
    :goto_2
    return-void

    :pswitch_6
    check-cast p0, Lo8/b;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lo8/b;->i:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Home Up pluginConnected="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " enable="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, p0, Lo8/b;->coroutineScope:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v3, :cond_6

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lo8/a;

    invoke-direct {v6, p0, p1, v2}, Lo8/a;-><init>(Lo8/b;Ljava/lang/Boolean;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_6
    const-string p0, "coroutineScope"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :pswitch_7
    check-cast p0, Lcom/android/systemui/shared/rotation/RotationButtonController;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {p0, p1}, Lcom/android/systemui/shared/rotation/RotationButtonController;->e(Lcom/android/systemui/shared/rotation/RotationButtonController;Ljava/lang/Boolean;)V

    return-void

    :pswitch_8
    check-cast p0, Lcom/android/systemui/shared/condition/Monitor;

    check-cast p1, Lcom/android/systemui/shared/condition/Monitor$Subscription$Token;

    invoke-static {p0, p1}, Lcom/android/systemui/shared/condition/Monitor;->e(Lcom/android/systemui/shared/condition/Monitor;Lcom/android/systemui/shared/condition/Monitor$Subscription$Token;)V

    return-void

    :goto_3
    check-cast p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;

    check-cast p1, Ljava/lang/Boolean;

    const-string v0, "isDefaultHome"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    sget v0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->q:I

    iget-object v0, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->roleComponentObserverProvider:Ljavax/inject/Provider;

    if-eqz v0, :cond_8

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    const-string v1, "accessibility"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.accessibility.AccessibilityManager"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/accessibility/AccessibilityManager;

    new-instance v2, Landroid/content/Intent;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->getHomeIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    const-string v0, "android.intent.action.ALL_APPS"

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v2, "Intent(observer.getHomeI\u2026n(Intent.ACTION_ALL_APPS)"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroid/app/RemoteAction;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f080166

    invoke-static {v3, v4}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v3

    const v4, 0x7f130042

    invoke-virtual {p0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const/high16 v6, 0xc000000

    const/16 v7, 0xe

    invoke-static {p0, v7, v0, v6}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-direct {v2, v3, v5, v4, p0}, Landroid/app/RemoteAction;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    if-nez p1, :cond_7

    new-instance p0, Lcom/android/systemui/shared/launcher/AccessibilityManagerCompat;

    invoke-direct {p0, v1}, Lcom/android/systemui/shared/launcher/AccessibilityManagerCompat;-><init>(Landroid/view/accessibility/AccessibilityManager;)V

    invoke-virtual {p0, v7}, Lcom/android/systemui/shared/launcher/AccessibilityManagerCompat;->unregisterSystemAction(I)V

    goto :goto_4

    :cond_7
    new-instance p0, Lcom/android/systemui/shared/launcher/AccessibilityManagerCompat;

    invoke-direct {p0, v1}, Lcom/android/systemui/shared/launcher/AccessibilityManagerCompat;-><init>(Landroid/view/accessibility/AccessibilityManager;)V

    invoke-virtual {p0, v2, v7}, Lcom/android/systemui/shared/launcher/AccessibilityManagerCompat;->registerSystemAction(Landroid/app/RemoteAction;I)V

    :goto_4
    return-void

    :cond_8
    const-string p0, "roleComponentObserverProvider"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    nop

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
