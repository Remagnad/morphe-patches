.class public final Lcom/honeyspace/ui/common/entity/HoneyPotKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final screenRetainedViewModels(Lcom/honeyspace/ui/common/entity/HoneyPot;)Lmm/d;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<VM:",
            "Landroidx/lifecycle/ViewModel;",
            ">(",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            ")",
            "Lmm/d;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/ui/common/entity/HoneyPotKt$screenRetainedViewModels$factoryPromise$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/entity/HoneyPotKt$screenRetainedViewModels$factoryPromise$1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    new-instance v0, Lcom/honeyspace/ui/common/entity/HoneyPotKt$screenRetainedViewModels$storePromise$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/entity/HoneyPotKt$screenRetainedViewModels$storePromise$1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    invoke-static {}, Lgi/k;->Y()V

    const/4 p0, 0x0

    throw p0
.end method

.method public static final spaceRetainedViewModels(Lcom/honeyspace/ui/common/entity/HoneyPot;)Lmm/d;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<VM:",
            "Landroidx/lifecycle/ViewModel;",
            ">(",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            ")",
            "Lmm/d;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/ui/common/entity/HoneyPotKt$spaceRetainedViewModels$factoryPromise$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/entity/HoneyPotKt$spaceRetainedViewModels$factoryPromise$1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    new-instance v0, Lcom/honeyspace/ui/common/entity/HoneyPotKt$spaceRetainedViewModels$storePromise$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/entity/HoneyPotKt$spaceRetainedViewModels$storePromise$1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    invoke-static {}, Lgi/k;->Y()V

    const/4 p0, 0x0

    throw p0
.end method
