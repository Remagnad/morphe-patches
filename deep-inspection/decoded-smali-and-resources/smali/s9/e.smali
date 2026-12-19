.class public final Ls9/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lo9/n;

.field public final h:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final i:Lcom/honeyspace/sdk/HoneySystemController;

.field public final j:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public final k:Lo9/h;

.field public final l:Lo9/m;

.field public final m:Ly9/b;

.field public final n:Lo9/c;

.field public final o:Lf9/k2;

.field public final p:Lf9/p1;

.field public final q:Lf9/u0;

.field public final r:Lf9/f0;

.field public s:I

.field public t:Ls9/z0;


# direct methods
.method public constructor <init>(Lo9/n;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lo9/h;Lo9/m;Ly9/b;Lo9/c;Lf9/k2;Lf9/p1;Lf9/u0;Lf9/f0;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "modelDataManagerImpl"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemController"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "quickOptionUtil"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyPotManager"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keywordSource"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sipController"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "alertDialogManager"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tipCardDataManager"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "searchableManager"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "runestoneManager"

    invoke-static {p11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "invalidateManager"

    invoke-static {p12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls9/e;->e:Lo9/n;

    iput-object p2, p0, Ls9/e;->h:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object p3, p0, Ls9/e;->i:Lcom/honeyspace/sdk/HoneySystemController;

    iput-object p4, p0, Ls9/e;->j:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object p5, p0, Ls9/e;->k:Lo9/h;

    iput-object p6, p0, Ls9/e;->l:Lo9/m;

    iput-object p7, p0, Ls9/e;->m:Ly9/b;

    iput-object p8, p0, Ls9/e;->n:Lo9/c;

    iput-object p9, p0, Ls9/e;->o:Lf9/k2;

    iput-object p10, p0, Ls9/e;->p:Lf9/p1;

    iput-object p11, p0, Ls9/e;->q:Lf9/u0;

    iput-object p12, p0, Ls9/e;->r:Lf9/f0;

    const/4 p1, 0x2

    iput p1, p0, Ls9/e;->s:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .locals 1

    const-string v0, "searchKeyword"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ls9/e;->e:Lo9/n;

    invoke-virtual {p0, p1}, Lo9/n;->a(Ljava/lang/String;)V

    return-void
.end method

.method public final b()V
    .locals 1

    const/4 v0, 0x1

    iget-object p0, p0, Ls9/e;->m:Ly9/b;

    invoke-virtual {p0, v0}, Ly9/b;->a(Z)V

    return-void
.end method

.method public final c(Landroid/content/Context;)Z
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "desktopmode"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "null cannot be cast to non-null type com.samsung.android.desktopmode.SemDesktopModeManager"

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/samsung/android/desktopmode/SemDesktopModeManager;

    invoke-virtual {p1}, Lcom/samsung/android/desktopmode/SemDesktopModeManager;->getDesktopModeState()Lcom/samsung/android/desktopmode/SemDesktopModeState;

    move-result-object p1

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/samsung/android/desktopmode/SemDesktopModeState;->getDisplayType()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 p1, 0x66

    if-ne p0, p1, :cond_0

    move p0, v1

    goto :goto_0

    :cond_0
    move p0, v0

    :goto_0
    if-eqz p0, :cond_1

    return v1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isDualMode : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    return v0
.end method

.method public final d()Z
    .locals 1

    iget p0, p0, Ls9/e;->s:I

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final e(Landroid/content/res/Resources;)Landroid/app/ActivityOptions;
    .locals 8

    const/4 p0, 0x2

    new-array v0, p0, [I

    const v1, 0x7f0b00d9

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v2, 0x1

    aput v1, v0, v2

    const/4 v3, 0x0

    aput v1, v0, v3

    new-array v1, p0, [I

    const v4, 0x7f0b00d6

    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v4

    aput v4, v1, v2

    aput v4, v1, v3

    new-array v4, p0, [Landroid/graphics/Point;

    new-instance v5, Landroid/graphics/Point;

    const v6, 0x7f0b00d7

    invoke-virtual {p1, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v6

    const v7, 0x7f0b00d8

    invoke-virtual {p1, v7}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    invoke-direct {v5, v6, p1}, Landroid/graphics/Point;-><init>(II)V

    aput-object v5, v4, v2

    aput-object v5, v4, v3

    new-array p0, p0, [I

    fill-array-data p0, :array_0

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object p1

    invoke-virtual {p1, v0, v1, v4, p0}, Landroid/app/ActivityOptions;->semSetPopOverOptions([I[I[Landroid/graphics/Point;[I)Landroid/app/ActivityOptions;

    move-result-object p0

    const-string p1, "makeBasic().semSetPopOve\u2026height, margin, position)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    nop

    :array_0
    .array-data 4
        0x21
        0x21
    .end array-data
.end method

.method public final f(Ljava/lang/String;)V
    .locals 8

    const-string v0, "searchKeyword"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ls9/e;->e:Lo9/n;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Lo9/n;->h:Lf9/y;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lf9/x;

    const/4 v1, 0x0

    invoke-direct {v5, v0, p1, v1}, Lf9/x;-><init>(Lf9/y;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Ls9/e;->b()V

    return-void
.end method

.method public final g(Ljava/lang/String;)V
    .locals 1

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ls9/e;->b()V

    iget-object v0, p0, Ls9/e;->m:Ly9/b;

    invoke-virtual {v0}, Ly9/b;->b()V

    iget-object p0, p0, Ls9/e;->l:Lo9/m;

    invoke-virtual {p0, p1}, Lo9/m;->a(Ljava/lang/String;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "CardActionContext"

    return-object p0
.end method
