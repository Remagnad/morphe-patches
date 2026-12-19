.class public final Lcom/honeyspace/core/repository/y0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/core/repository/d1;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/core/repository/d1;I)V
    .locals 0

    iput p2, p0, Lcom/honeyspace/core/repository/y0;->e:I

    iput-object p1, p0, Lcom/honeyspace/core/repository/y0;->h:Lcom/honeyspace/core/repository/d1;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 15

    iget v0, p0, Lcom/honeyspace/core/repository/y0;->e:I

    iget-object p0, p0, Lcom/honeyspace/core/repository/y0;->h:Lcom/honeyspace/core/repository/d1;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Lcom/honeyspace/core/repository/d1;->e:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :goto_0
    iget-object v0, p0, Lcom/honeyspace/core/repository/d1;->e:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/app/ActivityManager;

    const/4 v8, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/ActivityManager;

    goto :goto_1

    :cond_0
    move-object v0, v8

    :goto_1
    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/honeyspace/core/repository/d1;->e:Landroid/content/Context;

    iget-object v3, p0, Lcom/honeyspace/core/repository/d1;->h:Lkotlinx/coroutines/CoroutineScope;

    const-string v4, "force stop by themeUpdateEvent"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    iget-object v9, p0, Lcom/honeyspace/core/repository/d1;->h:Lkotlinx/coroutines/CoroutineScope;

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lcom/honeyspace/core/repository/z0;

    invoke-direct {v12, v0, p0, v8}, Lcom/honeyspace/core/repository/z0;-><init>(Landroid/app/ActivityManager;Lcom/honeyspace/core/repository/d1;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_2

    :cond_1
    iget-object v2, p0, Lcom/honeyspace/core/repository/d1;->e:Landroid/content/Context;

    iget-object v3, p0, Lcom/honeyspace/core/repository/d1;->h:Lkotlinx/coroutines/CoroutineScope;

    const-string v4, "kill process by themeUpdateEvent"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    iget-object v9, p0, Lcom/honeyspace/core/repository/d1;->h:Lkotlinx/coroutines/CoroutineScope;

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lcom/honeyspace/core/repository/a1;

    invoke-direct {v12, v8}, Lcom/honeyspace/core/repository/a1;-><init>(Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
