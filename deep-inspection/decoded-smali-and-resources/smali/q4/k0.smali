.class public final Lq4/k0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lkotlinx/coroutines/CoroutineScope;

.field public final c:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

.field public final d:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final e:Lcom/honeyspace/common/log/SALogging;

.field public final f:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

.field public final g:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            "Lcom/honeyspace/common/log/SALogging;",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commonSettingsDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "saLogging"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "generatedComponentManager"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/k0;->a:Landroid/content/Context;

    iput-object p2, p0, Lq4/k0;->b:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lq4/k0;->c:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object p4, p0, Lq4/k0;->d:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p5, p0, Lq4/k0;->e:Lcom/honeyspace/common/log/SALogging;

    iput-object p6, p0, Lq4/k0;->f:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    new-instance p1, Lq4/j0;

    invoke-direct {p1, p0}, Lq4/j0;-><init>(Lq4/k0;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lq4/k0;->g:Lmm/j;

    invoke-virtual {p5}, Lcom/honeyspace/common/log/SALogging;->getStatusLoggingEvent()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance p3, Lq4/i0;

    const/4 p4, 0x0

    invoke-direct {p3, p0, p4}, Lq4/i0;-><init>(Lq4/k0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static a(Landroid/graphics/Point;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x4

    const/4 v1, 0x5

    invoke-static {v0, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string p0, "1"

    goto :goto_0

    :cond_0
    const/4 v2, 0x6

    invoke-static {v0, v2, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "2"

    goto :goto_0

    :cond_1
    invoke-static {v1, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "3"

    goto :goto_0

    :cond_2
    invoke-static {v1, v2, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "4"

    goto :goto_0

    :cond_3
    invoke-static {v2, v2, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "5"

    goto :goto_0

    :cond_4
    invoke-static {v2, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "6"

    goto :goto_0

    :cond_5
    const/4 v0, 0x3

    invoke-static {v0, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "7"

    goto :goto_0

    :cond_6
    const/16 v0, 0x8

    invoke-static {v0, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p0, "8"

    goto :goto_0

    :cond_7
    const/16 v0, 0xa

    invoke-static {v0, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result p0

    if-eqz p0, :cond_8

    const-string p0, "9"

    goto :goto_0

    :cond_8
    const-string p0, "Empty"

    :goto_0
    return-object p0
.end method

.method public static b(Landroid/graphics/Point;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x3

    const/4 v1, 0x4

    invoke-static {v0, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "1"

    goto :goto_0

    :cond_0
    invoke-static {v1, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "2"

    goto :goto_0

    :cond_1
    const-string p0, "Empty"

    :goto_0
    return-object p0
.end method

.method public static c(Landroid/graphics/Point;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x4

    const/4 v1, 0x5

    invoke-static {v0, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string p0, "1"

    goto :goto_0

    :cond_0
    const/4 v2, 0x6

    invoke-static {v0, v2, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string p0, "2"

    goto :goto_0

    :cond_1
    invoke-static {v1, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string p0, "3"

    goto :goto_0

    :cond_2
    invoke-static {v1, v2, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string p0, "4"

    goto :goto_0

    :cond_3
    invoke-static {v0, v0, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "5"

    goto :goto_0

    :cond_4
    invoke-static {v2, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "6"

    goto :goto_0

    :cond_5
    const/4 v0, 0x3

    invoke-static {v0, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "7"

    goto :goto_0

    :cond_6
    const/16 v0, 0x8

    invoke-static {v0, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p0, "8"

    goto :goto_0

    :cond_7
    const/16 v0, 0xa

    invoke-static {v0, v1, p0}, Li4/e;->w(IILandroid/graphics/Point;)Z

    move-result p0

    if-eqz p0, :cond_8

    const-string p0, "9"

    goto :goto_0

    :cond_8
    const-string p0, "Empty"

    :goto_0
    return-object p0
.end method


# virtual methods
.method public final d()Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 0

    iget-object p0, p0, Lq4/k0;->g:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    return-object p0
.end method

.method public final e()Lcom/honeyspace/common/di/HoneySpaceInfo;
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object p0, p0, Lq4/k0;->f:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/honeyspace/ui/common/dump/HoneySpaceInfoEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/dump/HoneySpaceInfoEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/ui/common/dump/HoneySpaceInfoEntryPoint;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object p0

    return-object p0
.end method
