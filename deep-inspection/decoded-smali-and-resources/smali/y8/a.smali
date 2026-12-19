.class public final Ly8/a;
.super Ly8/c;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;Lcom/honeyspace/common/utils/DisplayHelper;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;",
            "Lcom/honeyspace/common/utils/DisplayHelper;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "generatedComponentManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayHelper"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/DisplayHelper;->requireClassicDexDisplayId()I

    move-result p2

    invoke-direct {p0, p1, p2}, Ly8/c;-><init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;I)V

    return-void
.end method
