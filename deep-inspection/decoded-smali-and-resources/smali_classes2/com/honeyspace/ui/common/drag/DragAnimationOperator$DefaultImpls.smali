.class public final Lcom/honeyspace/ui/common/drag/DragAnimationOperator$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/drag/DragAnimationOperator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static isDragAnimRunning(Lcom/honeyspace/ui/common/drag/DragAnimationOperator;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic startDrag$default(Lcom/honeyspace/ui/common/drag/DragAnimationOperator;Ljava/util/ArrayList;FLum/a;ILjava/lang/Object;)V
    .locals 0

    if-nez p5, :cond_1

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-interface {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->startDrag(Ljava/util/ArrayList;FLum/a;)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: startDrag"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
