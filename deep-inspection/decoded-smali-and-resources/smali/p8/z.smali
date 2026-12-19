.class public final synthetic Lp8/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lp8/i0;


# direct methods
.method public synthetic constructor <init>(Lp8/i0;I)V
    .locals 0

    iput p2, p0, Lp8/z;->a:I

    iput-object p1, p0, Lp8/z;->b:Lp8/i0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 13

    iget v0, p0, Lp8/z;->a:I

    const/4 v1, 0x1

    const-string v2, " "

    const/4 v3, 0x0

    iget-object p0, p0, Lp8/z;->b:Lp8/i0;

    const-string v4, "this$0"

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_6

    :pswitch_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Popup Folder : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lp8/y;->i:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp8/x;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lp8/x;->b:Lcom/sec/android/app/launcher/plugins/Plugin;

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    instance-of v1, v0, Lcom/sec/android/app/launcher/plugins/folder/FolderLayoutInfo;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/sec/android/app/launcher/plugins/folder/FolderLayoutInfo;

    goto :goto_1

    :cond_1
    move-object v0, v3

    :goto_1
    if-eqz v0, :cond_3

    iget-object v4, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v4, :cond_2

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lp8/g0;

    invoke-direct {v7, p1, p0, v3}, Lp8/g0;-><init>(Ljava/lang/Boolean;Lp8/i0;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    goto :goto_2

    :cond_2
    move-object v0, v3

    :goto_2
    if-nez v0, :cond_4

    :cond_3
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lp8/y;->a()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lp8/h0;

    invoke-direct {v7, p1, p0, v3}, Lp8/h0;-><init>(Ljava/lang/Boolean;Lp8/i0;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_4
    return-void

    :pswitch_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lp8/y;->i:Ljava/util/HashMap;

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "ExpandableFolderGrid  "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp8/x;

    if-nez v0, :cond_5

    goto/16 :goto_5

    :cond_5
    iget-object v2, v0, Lp8/x;->b:Lcom/sec/android/app/launcher/plugins/Plugin;

    instance-of v4, v2, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;

    if-eqz v4, :cond_6

    check-cast v2, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;

    goto :goto_3

    :cond_6
    move-object v2, v3

    :goto_3
    if-nez v2, :cond_7

    goto/16 :goto_5

    :cond_7
    invoke-interface {v2}, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;->getFolderIconXSize()I

    move-result v4

    invoke-interface {v2}, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;->getFolderContainerXSize()I

    move-result v5

    invoke-interface {v2}, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;->getFolderContainerYSize()I

    move-result v6

    const-string v7, "container: $"

    const-string v8, "x"

    const-string v9, " icon:"

    invoke-static {v7, v5, v8, v6, v9}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v7, "enable"

    invoke-static {p1, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Lp8/y;->c()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object p1

    iget-boolean v7, v0, Lp8/x;->a:Z

    if-nez v7, :cond_8

    iput-boolean v1, v0, Lp8/x;->a:Z

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getFolderGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getFolderGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-interface {v2, v0, v1}, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;->setCurrentFolderGrid(II)V

    goto :goto_4

    :cond_8
    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getFolderGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    if-ne v0, v5, :cond_9

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getFolderGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    if-eq v0, v6, :cond_a

    :cond_9
    iget-object v7, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v7, :cond_a

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lp8/b0;

    invoke-direct {v10, p1, v5, v6, v3}, Lp8/b0;-><init>(Lcom/honeyspace/sdk/source/PreferenceDataSource;IILkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_a
    :goto_4
    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getFolderIconGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;->getGridX()I

    move-result p1

    if-eq p1, v4, :cond_c

    invoke-virtual {p0, v4}, Lp8/i0;->f(I)V

    goto :goto_5

    :cond_b
    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Lp8/i0;->f(I)V

    :cond_c
    :goto_5
    return-void

    :goto_6
    check-cast p1, Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin$FolderBgSetting;

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin$FolderBgSetting;->bgColorEnabled()Z

    move-result v0

    invoke-interface {p1}, Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin$FolderBgSetting;->bgBlurEnabled()Z

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Folder setting : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lp8/y;->i:Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp8/x;

    if-eqz v0, :cond_d

    iget-object v0, v0, Lp8/x;->b:Lcom/sec/android/app/launcher/plugins/Plugin;

    goto :goto_7

    :cond_d
    move-object v0, v3

    :goto_7
    instance-of v1, v0, Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin;

    if-eqz v1, :cond_e

    check-cast v0, Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin;

    goto :goto_8

    :cond_e
    move-object v0, v3

    :goto_8
    if-eqz v0, :cond_f

    iget-object v4, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v4, :cond_f

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lp8/a0;

    invoke-direct {v7, p1, p0, v3}, Lp8/a0;-><init>(Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin$FolderBgSetting;Lp8/i0;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_f
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
