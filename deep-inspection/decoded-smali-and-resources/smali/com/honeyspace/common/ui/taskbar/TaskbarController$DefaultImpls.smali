.class public final Lcom/honeyspace/common/ui/taskbar/TaskbarController$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/ui/taskbar/TaskbarController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static synthetic extendTaskbarHeight$default(Lcom/honeyspace/common/ui/taskbar/TaskbarController;ZIILjava/lang/Object;)V
    .locals 0

    if-nez p4, :cond_1

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-interface {p0, p1, p2}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->extendTaskbarHeight(ZI)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: extendTaskbarHeight"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static moveHintDistance(Lcom/honeyspace/common/ui/taskbar/TaskbarController;IIII)V
    .locals 0

    return-void
.end method

.method public static onIMEWindowStatusChanged(Lcom/honeyspace/common/ui/taskbar/TaskbarController;JII)V
    .locals 0

    return-void
.end method

.method public static resetHintVI(Lcom/honeyspace/common/ui/taskbar/TaskbarController;)V
    .locals 0

    return-void
.end method

.method public static updateTaskbarAvailable(Lcom/honeyspace/common/ui/taskbar/TaskbarController;Z)V
    .locals 0

    return-void
.end method
