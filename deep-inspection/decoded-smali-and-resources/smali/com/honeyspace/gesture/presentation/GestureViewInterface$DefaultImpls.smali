.class public final Lcom/honeyspace/gesture/presentation/GestureViewInterface$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/presentation/GestureViewInterface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static addViewList(Lcom/honeyspace/gesture/presentation/GestureViewInterface;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/presentation/GestureViewInterface;",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;)V"
        }
    .end annotation

    const-string p0, "taskList"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static clear(Lcom/honeyspace/gesture/presentation/GestureViewInterface;)V
    .locals 0

    return-void
.end method

.method public static getTargetTaskRecyclerViewPosition(Lcom/honeyspace/gesture/presentation/GestureViewInterface;)I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static isCreatedFromHome(Lcom/honeyspace/gesture/presentation/GestureViewInterface;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public static isTaskListAppeared(Lcom/honeyspace/gesture/presentation/GestureViewInterface;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic move$default(Lcom/honeyspace/gesture/presentation/GestureViewInterface;Landroid/view/MotionEvent;Landroid/graphics/Rect;ZILjava/lang/Object;)V
    .locals 0

    if-nez p5, :cond_1

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    :cond_0
    invoke-interface {p0, p1, p2, p3}, Lcom/honeyspace/gesture/presentation/GestureViewInterface;->move(Landroid/view/MotionEvent;Landroid/graphics/Rect;Z)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: move"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static requestAppearTaskList(Lcom/honeyspace/gesture/presentation/GestureViewInterface;ZLandroid/view/MotionEvent;)V
    .locals 0

    return-void
.end method
