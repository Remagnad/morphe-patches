.class public final Lcom/honeyspace/core/repository/w0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/InstallSessionSource;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lkotlinx/coroutines/CoroutineScope;

.field public final h:Landroid/content/Context;

.field public final i:Ljava/lang/String;

.field public final j:Landroid/content/pm/PackageInstaller;

.field public final k:Landroid/util/SparseArray;

.field public final l:Lkotlinx/coroutines/flow/SharedFlow;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V
    .locals 2
    .param p2    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "applicationScope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/core/repository/w0;->e:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/core/repository/w0;->h:Landroid/content/Context;

    const-string v0, "InstallSessionSourceImpl"

    iput-object v0, p0, Lcom/honeyspace/core/repository/w0;->i:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/core/repository/w0;->j:Landroid/content/pm/PackageInstaller;

    new-instance p2, Landroid/util/SparseArray;

    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/core/repository/w0;->k:Landroid/util/SparseArray;

    new-instance p2, Lcom/honeyspace/core/repository/v0;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/honeyspace/core/repository/v0;-><init>(Lcom/honeyspace/core/repository/w0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p2}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    sget-object v0, Lkotlinx/coroutines/flow/SharingStarted;->Companion:Lkotlinx/coroutines/flow/SharingStarted$Companion;

    invoke-virtual {v0}, Lkotlinx/coroutines/flow/SharingStarted$Companion;->getEagerly()Lkotlinx/coroutines/flow/SharingStarted;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p2, p1, v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->shareIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/SharingStarted;I)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/core/repository/w0;->l:Lkotlinx/coroutines/flow/SharedFlow;

    return-void
.end method

.method public static final synthetic a(Lcom/honeyspace/core/repository/w0;)Landroid/util/SparseArray;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/w0;->k:Landroid/util/SparseArray;

    return-object p0
.end method

.method public static final synthetic b(Lcom/honeyspace/core/repository/w0;I)Landroid/content/pm/PackageInstaller$SessionInfo;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/w0;->c(I)Landroid/content/pm/PackageInstaller$SessionInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final c(I)Landroid/content/pm/PackageInstaller$SessionInfo;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/core/repository/w0;->j:Landroid/content/pm/PackageInstaller;

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageInstaller;->getSessionInfo(I)Landroid/content/pm/PackageInstaller$SessionInfo;

    move-result-object p0

    if-eqz p0, :cond_4

    iget-object p1, p0, Landroid/content/pm/PackageInstaller$SessionInfo;->installerPackageName:Ljava/lang/String;

    if-eqz p1, :cond_4

    iget-object p1, p0, Landroid/content/pm/PackageInstaller$SessionInfo;->appPackageName:Ljava/lang/String;

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v0

    goto :goto_1

    :cond_1
    :goto_0
    move p1, v1

    :goto_1
    if-nez p1, :cond_4

    invoke-virtual {p0}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppIcon()Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Landroid/content/pm/PackageInstaller$SessionInfo;->appLabel:Ljava/lang/CharSequence;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_3

    :cond_2
    move v0, v1

    :cond_3
    if-eqz v0, :cond_5

    :cond_4
    const/4 p0, 0x0

    :cond_5
    return-object p0
.end method

.method public final getPackageInstallerSessionEvent()Lkotlinx/coroutines/flow/Flow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/w0;->l:Lkotlinx/coroutines/flow/SharedFlow;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/w0;->i:Ljava/lang/String;

    return-object p0
.end method
