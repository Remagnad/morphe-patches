.class public final Lcom/honeyspace/sdk/Honey$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/Honey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static announceForShow(Lcom/honeyspace/sdk/Honey;)V
    .locals 0

    return-void
.end method

.method public static changeState(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/HoneyState;F)V
    .locals 0

    const-string p0, "honeyState"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static clear(Lcom/honeyspace/sdk/Honey;)V
    .locals 0

    return-void
.end method

.method public static doOnStateChangeEnd(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/HoneyState;)V
    .locals 0

    const-string p0, "honeyState"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static doOnStateChangeStart(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/HoneyState;JZ)V
    .locals 0

    const-string p0, "honeyState"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic doOnStateChangeStart$default(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/HoneyState;JZILjava/lang/Object;)V
    .locals 0

    if-nez p6, :cond_1

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    :cond_0
    invoke-interface {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/Honey;->doOnStateChangeStart(Lcom/honeyspace/sdk/HoneyState;JZ)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: doOnStateChangeStart"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static findCloseTarget(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/transition/CloseTarget$Key;Z)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1, p2}, Lcom/honeyspace/sdk/transition/CloseTarget$DefaultImpls;->findCloseTarget(Lcom/honeyspace/sdk/transition/CloseTarget;Lcom/honeyspace/sdk/transition/CloseTarget$Key;Z)Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    move-result-object p0

    return-object p0
.end method

.method public static getData(Lcom/honeyspace/sdk/Honey;)Lcom/honeyspace/sdk/HoneyData;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getDrawingFinishingState(Lcom/honeyspace/sdk/Honey;)Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/Honey;",
            ")",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getRoot(Lcom/honeyspace/sdk/Honey;)Lcom/honeyspace/sdk/Honey;
    .locals 1

    invoke-interface {p0}, Lcom/honeyspace/sdk/Honey;->getParent()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v0

    :cond_1
    :goto_0
    return-object p0
.end method

.method public static getTargetItemSupplier(Lcom/honeyspace/sdk/Honey;Ljava/util/List;Lcom/honeyspace/sdk/transition/CloseTarget$Key;Ljava/util/List;)Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/Honey;",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;",
            ">;",
            "Lcom/honeyspace/sdk/transition/CloseTarget$Key;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;)",
            "Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/sdk/transition/CloseTarget$DefaultImpls;->getTargetItemSupplier(Lcom/honeyspace/sdk/transition/CloseTarget;Ljava/util/List;Lcom/honeyspace/sdk/transition/CloseTarget$Key;Ljava/util/List;)Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;

    move-result-object p0

    return-object p0
.end method

.method public static isRunningDrawingMonitor(Lcom/honeyspace/sdk/Honey;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static notifyOnShown(Lcom/honeyspace/sdk/Honey;)V
    .locals 0

    return-void
.end method

.method public static onCreate(Lcom/honeyspace/sdk/Honey;)V
    .locals 0

    return-void
.end method

.method public static onDataChanged(Lcom/honeyspace/sdk/Honey;Lum/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/Honey;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    return-void
.end method

.method public static onDestroy(Lcom/honeyspace/sdk/Honey;)V
    .locals 0

    return-void
.end method

.method public static onUiModeUpdated(Lcom/honeyspace/sdk/Honey;)V
    .locals 0

    return-void
.end method

.method public static onUpdateWindowBounds(Lcom/honeyspace/sdk/Honey;)V
    .locals 0

    return-void
.end method

.method public static reapplyIconUI(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/source/entity/IconStyle;)V
    .locals 0

    const-string p0, "iconStyle"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static reapplyUI(Lcom/honeyspace/sdk/Honey;)V
    .locals 0

    return-void
.end method

.method public static setEnableDrawingMonitor(Lcom/honeyspace/sdk/Honey;)V
    .locals 0

    return-void
.end method

.method public static setStandAlone(Lcom/honeyspace/sdk/Honey;)V
    .locals 0

    return-void
.end method
