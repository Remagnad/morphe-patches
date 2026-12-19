.class public final Lp8/n0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

.field public final synthetic i:Lp8/u0;

.field public final synthetic j:Lcom/honeyspace/sdk/source/PreferenceDataSource;


# direct methods
.method public constructor <init>(Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;Lp8/u0;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lp8/n0;->h:Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    iput-object p2, p0, Lp8/n0;->i:Lp8/u0;

    iput-object p3, p0, Lp8/n0;->j:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lp8/n0;

    iget-object v0, p0, Lp8/n0;->i:Lp8/u0;

    iget-object v1, p0, Lp8/n0;->j:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object p0, p0, Lp8/n0;->h:Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    invoke-direct {p1, p0, v0, v1, p2}, Lp8/n0;-><init>(Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;Lp8/u0;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lp8/n0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lp8/n0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lp8/n0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lp8/n0;->e:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    iget-object v5, p0, Lp8/n0;->h:Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-interface {v5}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->getHomeNumColumns()I

    move-result p1

    invoke-interface {v5}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->getHomeNumRows()I

    move-result v1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "X"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v5}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->isWidgetResize()Z

    move-result v1

    xor-int/2addr v1, v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "home grid change "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "  disableWidgetResize="

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lp8/n0;->i:Lp8/u0;

    invoke-static {v1, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v6, p0, Lp8/n0;->j:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const-string v7, "Workspace.CellX"

    invoke-interface {v5}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->getHomeNumColumns()I

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v11, 0x4

    const/4 v12, 0x0

    iput v4, p0, Lp8/n0;->e:I

    move-object v10, p0

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/sdk/source/PreferenceDataSource$DefaultImpls;->save$default(Lcom/honeyspace/sdk/source/PreferenceDataSource;Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_0
    iget-object v6, p0, Lp8/n0;->j:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const-string v7, "Workspace.CellY"

    invoke-interface {v5}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->getHomeNumRows()I

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v11, 0x4

    const/4 v12, 0x0

    iput v3, p0, Lp8/n0;->e:I

    move-object v10, p0

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/sdk/source/PreferenceDataSource$DefaultImpls;->save$default(Lcom/honeyspace/sdk/source/PreferenceDataSource;Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_1
    new-instance p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    new-instance v1, Landroid/graphics/Point;

    invoke-interface {v5}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->getHomeNumColumns()I

    move-result v3

    invoke-interface {v5}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->getHomeNumRows()I

    move-result v6

    invoke-direct {v1, v3, v6}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v5}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->isWidgetResize()Z

    move-result v3

    xor-int/2addr v3, v4

    invoke-direct {p1, v1, v3}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;-><init>(Landroid/graphics/Point;Z)V

    iget-object v1, p0, Lp8/n0;->j:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v1

    iput v2, p0, Lp8/n0;->e:I

    invoke-interface {v1, p1, p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->save(Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_6

    return-object v0

    :cond_6
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
