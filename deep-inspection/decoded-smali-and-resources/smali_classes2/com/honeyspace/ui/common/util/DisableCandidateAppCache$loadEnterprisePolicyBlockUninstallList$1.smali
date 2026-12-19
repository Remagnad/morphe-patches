.class final Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->loadEnterprisePolicyBlockUninstallList()Lkotlinx/coroutines/Job;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.ui.common.util.DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1"
    f = "DisableCandidateAppCache.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;->this$0:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;->this$0:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;-><init>(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    const-string v0, ".*"

    const-string v1, "getEnterprisePolicyEnabled : "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v2, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;->label:I

    if-nez v2, :cond_5

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;->this$0:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    const/4 v2, 0x0

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->access$setEdmBlockDisableAllList$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Z)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;->this$0:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->access$getEdmBlockDisableContainList$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    iget-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;->this$0:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->access$getEdmBlockDisablePackageList$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    :try_start_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;->this$0:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->access$getContext$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->access$getAPP_POLICY_URI$cp()Landroid/net/Uri;

    move-result-object v4

    const/4 v5, 0x0

    const-string v6, "getApplicationInstallUninstallListAsUser"

    const/4 p1, 0x2

    new-array v7, p1, [Ljava/lang/String;

    iget-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;->this$0:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    invoke-static {p1}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->access$getUserId$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v7, v2

    const-string p1, "UninstallationBlacklist"

    const/4 v9, 0x1

    aput-object p1, v7, v9

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    iget-object v3, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;->this$0:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_4

    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_3

    const-string v5, "getApplicationInstallUninstallListAsUser"

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "it.getString(it.getColum\u2026_INSTALL_UNINSTALL_LIST))"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x6

    invoke-static {v5, v0, v2, v2, v6}, Ldn/n;->q0(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v8, -0x1

    const-string v10, ", "

    if-le v7, v8, :cond_2

    :goto_1
    if-lez v7, :cond_0

    :try_start_2
    invoke-virtual {v5, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const-string v7, "this as java.lang.String\u2026ing(startIndex, endIndex)"

    invoke-static {v5, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v0, v2, v2, v6}, Ldn/n;->q0(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v7

    goto :goto_1

    :cond_0
    if-nez v7, :cond_1

    invoke-static {v3, v9}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->access$setEdmBlockDisableAllList$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Z)V

    const-string v6, "edmDisableContainList. all list"

    invoke-static {v3, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_1
    invoke-static {v3}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->access$getEdmBlockDisableContainList$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_2
    invoke-static {v3, v2}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->access$setEdmBlockDisableAllList$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Z)V

    invoke-static {v3}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->access$getEdmBlockDisablePackageList$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "edmDisableContainList.add : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "edmDisablePackageList.add : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_3

    :cond_4
    const-string v0, "getEnterprisePolicyBlockUninstallList() : Cursor is null!"

    invoke-static {v3, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_3
    const/4 v0, 0x0

    :try_start_3
    invoke-static {p1, v0}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_4

    :catchall_0
    move-exception v0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v1

    :try_start_5
    invoke-static {p1, v0}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p1

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;->this$0:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error occurs in getEnterprisePolicyBlockUninstallList. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_4
    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;->this$0:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    invoke-static {p0}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->access$getEdmBlockDisableContainList$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Ljava/util/List;

    move-result-object p0

    const-string p1, "Kr.co.rightbrain.RetailMode"

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
