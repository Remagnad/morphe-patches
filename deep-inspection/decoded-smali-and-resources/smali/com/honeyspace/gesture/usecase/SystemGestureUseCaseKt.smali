.class public final Lcom/honeyspace/gesture/usecase/SystemGestureUseCaseKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final synthetic access$has(JJ)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCaseKt;->has(JJ)Z

    move-result p0

    return p0
.end method

.method private static final has(JJ)Z
    .locals 0

    and-long/2addr p0, p2

    const-wide/16 p2, 0x0

    cmp-long p0, p0, p2

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
