.class public final Lcom/honeyspace/ui/common/touch/TouchController$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/touch/TouchController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static clearTouchOperation(Lcom/honeyspace/ui/common/touch/TouchController;)V
    .locals 0

    return-void
.end method

.method public static isScrollableItemTouch(Lcom/honeyspace/ui/common/touch/TouchController;Landroid/graphics/PointF;)Z
    .locals 0

    const-string p0, "pointF"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static isTouchOperation(Lcom/honeyspace/ui/common/touch/TouchController;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
