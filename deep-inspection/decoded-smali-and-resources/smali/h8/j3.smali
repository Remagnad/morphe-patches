.class public final Lh8/j3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lkotlinx/coroutines/CoroutineScope;

.field public final h:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final i:Ljava/lang/String;

.field public j:I

.field public k:Landroid/view/Window;

.field public l:I


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 5
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "applicationScope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainDispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh8/j3;->e:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lh8/j3;->h:Lkotlinx/coroutines/CoroutineDispatcher;

    const-string p3, "ScreenOffTimeout"

    iput-object p3, p0, Lh8/j3;->i:Ljava/lang/String;

    new-instance p3, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    sget-object v0, Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;->SYSTEM:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    sget-object v1, Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;->INT:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "screen_off_timeout"

    invoke-direct {p3, v0, v4, v1, v3}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    iput v2, p0, Lh8/j3;->j:I

    iput v2, p0, Lh8/j3;->l:I

    invoke-interface {p2, p3}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    new-instance p3, Lh8/i3;

    const/4 v0, 0x0

    invoke-direct {p3, p0, v0}, Lh8/i3;-><init>(Lh8/j3;Lkotlin/coroutines/Continuation;)V

    invoke-static {p2, p3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/Window;)V
    .locals 2

    iget-object v0, p0, Lh8/j3;->k:Landroid/view/Window;

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    iput-object p1, p0, Lh8/j3;->k:Landroid/view/Window;

    iput v1, p0, Lh8/j3;->l:I

    :cond_0
    iget-object p1, p0, Lh8/j3;->k:Landroid/view/Window;

    if-nez p1, :cond_1

    return-void

    :cond_1
    iget p1, p0, Lh8/j3;->j:I

    const v0, 0x1d4c0

    if-eq p1, v0, :cond_4

    const v0, 0x493e0

    if-eq p1, v0, :cond_3

    const v0, 0x927c0

    if-eq p1, v0, :cond_2

    invoke-virtual {p0, v1}, Lh8/j3;->b(I)V

    goto :goto_0

    :cond_2
    const p1, 0x30d40

    invoke-virtual {p0, p1}, Lh8/j3;->b(I)V

    goto :goto_0

    :cond_3
    const p1, 0x186a0

    invoke-virtual {p0, p1}, Lh8/j3;->b(I)V

    goto :goto_0

    :cond_4
    const p1, 0x9c40

    invoke-virtual {p0, p1}, Lh8/j3;->b(I)V

    :goto_0
    return-void
.end method

.method public final b(I)V
    .locals 6

    iget-object v0, p0, Lh8/j3;->k:Landroid/view/Window;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget v2, p0, Lh8/j3;->l:I

    const-string v3, ", "

    if-ne v2, p1, :cond_0

    iget-object v0, p0, Lh8/j3;->k:Landroid/view/Window;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "RETURN setScreenOffDimDuration - "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    int-to-long v4, p1

    invoke-virtual {v1, v4, v5}, Landroid/view/WindowManager$LayoutParams;->semSetScreenDimDuration(J)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    iput p1, p0, Lh8/j3;->l:I

    iget-object v0, p0, Lh8/j3;->k:Landroid/view/Window;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "setScreenOffDimDuration - "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lh8/j3;->i:Ljava/lang/String;

    return-object p0
.end method
