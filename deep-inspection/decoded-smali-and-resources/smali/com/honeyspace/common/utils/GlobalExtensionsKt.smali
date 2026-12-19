.class public final Lcom/honeyspace/common/utils/GlobalExtensionsKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final requireSystemService(Landroid/content/Context;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            ")TT;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lgi/k;->Y()V

    const/4 p0, 0x0

    throw p0
.end method

.method public static final unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static final viewModels(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;Lum/a;Lum/a;)Lmm/d;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<VM:",
            "Landroidx/lifecycle/ViewModel;",
            "T::",
            "Landroidx/lifecycle/HasDefaultViewModelProviderFactory;",
            ":",
            "Landroidx/lifecycle/ViewModelStoreOwner;",
            ">(TT;",
            "Lum/a;",
            "Lum/a;",
            ")",
            "Lmm/d;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p1, :cond_0

    new-instance p1, Lcom/honeyspace/common/utils/GlobalExtensionsKt$viewModels$factoryPromise$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/common/utils/GlobalExtensionsKt$viewModels$factoryPromise$1;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    :cond_0
    if-nez p2, :cond_1

    new-instance p1, Lcom/honeyspace/common/utils/GlobalExtensionsKt$viewModels$storePromise$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/common/utils/GlobalExtensionsKt$viewModels$storePromise$1;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    :cond_1
    invoke-static {}, Lgi/k;->Y()V

    const/4 p0, 0x0

    throw p0
.end method

.method public static viewModels$default(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;Lum/a;Lum/a;ILjava/lang/Object;)Lmm/d;
    .locals 1

    and-int/lit8 p4, p3, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    move-object p1, v0

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    move-object p2, v0

    :cond_1
    const-string p3, "<this>"

    invoke-static {p0, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p1, :cond_2

    new-instance p1, Lcom/honeyspace/common/utils/GlobalExtensionsKt$viewModels$factoryPromise$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/common/utils/GlobalExtensionsKt$viewModels$factoryPromise$1;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    :cond_2
    if-nez p2, :cond_3

    new-instance p1, Lcom/honeyspace/common/utils/GlobalExtensionsKt$viewModels$storePromise$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/common/utils/GlobalExtensionsKt$viewModels$storePromise$1;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    :cond_3
    invoke-static {}, Lgi/k;->Y()V

    throw v0
.end method
