.class public final Lj8/k0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Ljava/lang/String;

.field public final i:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj8/k0;->e:Landroid/content/Context;

    const-string p1, "SCloudBnrManager"

    iput-object p1, p0, Lj8/k0;->h:Ljava/lang/String;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    iput-object p1, p0, Lj8/k0;->i:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Lj8/i;Lcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 8

    const-string v0, "dirPath"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listener"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayType"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lj8/k0;->e:Landroid/content/Context;

    iget-object v3, p0, Lj8/k0;->i:Lkotlinx/coroutines/CoroutineScope;

    const-string v4, "Backup called"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    new-instance v0, Lj8/h;

    iget-object p0, p0, Lj8/k0;->e:Landroid/content/Context;

    const-string v1, "SCLOUD"

    invoke-direct {v0, p0, p1, v1}, Lj8/h;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lt/f;->y:Lt/f;

    invoke-virtual {v0, p3, p0}, Lj8/h;->b(Lcom/honeyspace/sdk/database/field/DisplayType;Lum/c;)Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    move-result-object p0

    const/4 p1, 0x0

    invoke-interface {p2, p0, p1}, Lj8/i;->a(Lcom/honeyspace/common/utils/BnrUtils$BnrResult;Z)V

    return-void
.end method

.method public final b(Ljava/lang/String;Lj8/i;Lcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 17

    move-object/from16 v7, p0

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    const-string v0, "listener"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayType"

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v7, Lj8/k0;->e:Landroid/content/Context;

    iget-object v2, v7, Lj8/k0;->i:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Restore called with "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    new-instance v10, Lj8/i0;

    iget-object v0, v7, Lj8/k0;->e:Landroid/content/Context;

    invoke-direct {v10, v0}, Lj8/i0;-><init>(Landroid/content/Context;)V

    sget-object v11, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v9, v11, :cond_0

    const-string v13, "SCLOUD"

    const/4 v14, 0x0

    sget-object v15, Lt/f;->z:Lt/f;

    const/16 v16, 0x8

    move-object/from16 v12, p1

    invoke-static/range {v10 .. v16}, Lj8/i0;->a(Lj8/i0;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/lang/String;Ljava/lang/String;ZLum/c;I)Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    move-result-object v0

    goto :goto_0

    :cond_0
    sget-object v11, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    const-string v13, "SCLOUD"

    const/4 v14, 0x0

    sget-object v15, Lj8/j0;->h:Lj8/j0;

    const/16 v16, 0x8

    move-object/from16 v12, p1

    invoke-static/range {v10 .. v16}, Lj8/i0;->a(Lj8/i0;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/lang/String;Ljava/lang/String;ZLum/c;I)Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    move-result-object v0

    :goto_0
    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v9, v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-interface {v8, v0, v1}, Lj8/i;->a(Lcom/honeyspace/common/utils/BnrUtils$BnrResult;Z)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lj8/k0;->h:Ljava/lang/String;

    return-object p0
.end method
