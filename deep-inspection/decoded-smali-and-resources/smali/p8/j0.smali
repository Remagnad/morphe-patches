.class public final synthetic Lp8/j0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lp8/u0;


# direct methods
.method public synthetic constructor <init>(Lp8/u0;I)V
    .locals 0

    iput p2, p0, Lp8/j0;->a:I

    iput-object p1, p0, Lp8/j0;->b:Lp8/u0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 12

    iget v0, p0, Lp8/j0;->a:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, "enable"

    iget-object p0, p0, Lp8/j0;->b:Lp8/u0;

    const-string v5, "this$0"

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-static {p0, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "ExpandableHomeGrid  "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lp8/u0;->p:Ljava/util/function/Consumer;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lp8/y;->i:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lp8/x;

    if-eqz p1, :cond_6

    iget-object v0, p1, Lp8/x;->b:Lcom/sec/android/app/launcher/plugins/Plugin;

    instance-of v2, v0, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    if-eqz v2, :cond_1

    check-cast v0, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    goto :goto_0

    :cond_1
    move-object v0, v3

    :goto_0
    if-eqz v0, :cond_6

    invoke-interface {v0}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->getHomeNumColumns()I

    move-result v2

    invoke-interface {v0}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->getHomeNumRows()I

    move-result v4

    invoke-interface {v0}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->isWidgetResize()Z

    move-result v5

    xor-int/2addr v5, v1

    const-string v6, "homeNumColumns="

    const-string v7, " homeNumRows="

    const-string v8, " disableWidgetResize="

    invoke-static {v6, v2, v7, v4, v8}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lp8/y;->c()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v2

    iget-boolean v4, p1, Lp8/x;->a:Z

    if-eqz v4, :cond_4

    invoke-interface {v0}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->getHomeNumColumns()I

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v0}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->getHomeNumRows()I

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-interface {v0}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->getHomeNumColumns()I

    move-result v4

    if-ne p1, v4, :cond_3

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-interface {v0}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->getHomeNumRows()I

    move-result v4

    if-ne p1, v4, :cond_3

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getWorkspaceGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->getDisableWidgetResize()Z

    move-result p1

    invoke-interface {v0}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->isWidgetResize()Z

    move-result v4

    xor-int/2addr v1, v4

    if-ne p1, v1, :cond_3

    const-string p1, "home grid is same"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_3
    iget-object p1, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    if-eqz p1, :cond_6

    const/4 v1, 0x0

    const/4 v4, 0x0

    new-instance v5, Lp8/n0;

    invoke-direct {v5, v0, p0, v2, v3}, Lp8/n0;-><init>(Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;Lp8/u0;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x3

    const/4 v6, 0x0

    move-object v0, p1

    move-object v2, v4

    move-object v3, v5

    move v4, p0

    move-object v5, v6

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_2

    :cond_4
    :goto_1
    iput-boolean v1, p1, Lp8/x;->a:Z

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-interface {v0, p0, p1}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->setCurrentHomeGrid(II)V

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getWorkspaceGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->getDisableWidgetResize()Z

    move-result p0

    xor-int/2addr p0, v1

    invoke-interface {v0, p0}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->setCurrentWidgetResize(Z)V

    goto :goto_2

    :cond_5
    invoke-virtual {p0}, Lp8/y;->c()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getWorkspaceGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->getDisableWidgetResize()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lp8/y;->a()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lp8/o0;

    invoke-direct {v7, p0, p1, v3}, Lp8/o0;-><init>(Lp8/u0;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_6
    :goto_2
    return-void

    :goto_3
    check-cast p1, Ljava/lang/Boolean;

    invoke-static {p0, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "ExpandableHotseat  "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string v0, "first restore is running"

    iget-object v4, p0, Lp8/u0;->k:Landroid/content/Context;

    if-eqz p1, :cond_b

    iget-object p1, p0, Lp8/y;->i:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lp8/x;

    if-eqz p1, :cond_d

    iget-object p1, p1, Lp8/x;->b:Lcom/sec/android/app/launcher/plugins/Plugin;

    instance-of v5, p1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;

    if-eqz v5, :cond_7

    check-cast p1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;

    goto :goto_4

    :cond_7
    move-object p1, v3

    :goto_4
    if-eqz p1, :cond_d

    invoke-virtual {p0}, Lp8/y;->c()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v6, v4}, Lcom/honeyspace/common/utils/BnrUtils;->isFirstRestore(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_8
    invoke-interface {p1}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;->getHotseastCount()I

    move-result v0

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getDeviceDefaultHotseatCount()I

    move-result v4

    if-lt v0, v4, :cond_9

    goto :goto_5

    :cond_9
    move v1, v2

    :goto_5
    if-eqz v1, :cond_a

    invoke-interface {p1}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;->getHotseastCount()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "init valid hotseatCount="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v6, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v6, :cond_d

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lp8/p0;

    invoke-direct {v9, v5, p1, v3}, Lp8/p0;-><init>(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_6

    :cond_a
    invoke-interface {v5}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getDeviceDefaultHotseatCount()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "init invalid hotseatCount="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getDeviceDefaultHotseatCount()I

    move-result v0

    invoke-interface {p1, v0}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;->setCurrentHotseatCount(I)V

    iget-object v6, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v6, :cond_d

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lp8/q0;

    invoke-direct {v9, v5, v3}, Lp8/q0;-><init>(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_6

    :cond_b
    invoke-virtual {p0}, Lp8/y;->c()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object p1

    sget-object v1, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v1, v4}, Lcom/honeyspace/common/utils/BnrUtils;->isFirstRestore(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_6

    :cond_c
    invoke-virtual {p0}, Lp8/y;->a()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lp8/r0;

    invoke-direct {v7, p0, p1, v3}, Lp8/r0;-><init>(Lp8/u0;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_d
    :goto_6
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
