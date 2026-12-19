.class public final Lx3/c;
.super Lzn/a;
.source "SourceFile"


# instance fields
.field public final A:Lx3/d;

.field public final B:I

.field public final C:Lt5/c;

.field public final x:Ljava/lang/Object;

.field public final y:Ljava/lang/String;

.field public final z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/String;Lx3/d;I)V
    .locals 3

    const-string v0, "value"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tag"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "logger"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "verificationMode"

    invoke-static {p4, v0}, Lcom/honeyspace/ui/common/parser/a;->u(ILjava/lang/String;)V

    invoke-direct {p0}, Lzn/a;-><init>()V

    iput-object p1, p0, Lx3/c;->x:Ljava/lang/Object;

    iput-object p2, p0, Lx3/c;->y:Ljava/lang/String;

    const-string p2, "Ratio must be in range (0.0, 1.0). Use SplitType.expandContainers() instead of 0 or 1."

    iput-object p2, p0, Lx3/c;->z:Ljava/lang/String;

    iput-object p3, p0, Lx3/c;->A:Lx3/d;

    iput p4, p0, Lx3/c;->B:I

    new-instance p3, Lt5/c;

    invoke-static {p1, p2}, Lzn/a;->k(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Lt5/c;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    const-string p2, "stackTrace"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    array-length p2, p1

    add-int/lit8 p2, p2, -0x2

    const/4 p4, 0x0

    if-gez p2, :cond_0

    move p2, p4

    :cond_0
    const/4 v0, 0x1

    if-ltz p2, :cond_1

    move v1, v0

    goto :goto_0

    :cond_1
    move v1, p4

    :goto_0
    if-eqz v1, :cond_6

    if-nez p2, :cond_2

    sget-object p1, Lnm/o;->e:Lnm/o;

    goto :goto_2

    :cond_2
    array-length v1, p1

    if-lt p2, v1, :cond_3

    invoke-static {p1}, Lnm/j;->m1([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    goto :goto_2

    :cond_3
    if-ne p2, v0, :cond_4

    sub-int/2addr v1, v0

    aget-object p1, p1, v1

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    goto :goto_2

    :cond_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(I)V

    sub-int p2, v1, p2

    :goto_1
    if-ge p2, v1, :cond_5

    aget-object v2, p1, p2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_5
    move-object p1, v0

    :goto_2
    new-array p2, p4, [Ljava/lang/StackTraceElement;

    invoke-interface {p1, p2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/StackTraceElement;

    invoke-virtual {p3, p1}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    iput-object p3, p0, Lx3/c;->C:Lt5/c;

    return-void

    :cond_6
    const-string p0, "Requested element count "

    const-string p1, " is less than zero."

    invoke-static {p0, p2, p1}, Landroidx/appcompat/widget/b3;->d(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final j()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lx3/c;->B:I

    invoke-static {v0}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 p0, 0x2

    if-ne v0, p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_1
    iget-object v0, p0, Lx3/c;->x:Ljava/lang/Object;

    iget-object v1, p0, Lx3/c;->z:Ljava/lang/String;

    invoke-static {v0, v1}, Lzn/a;->k(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lx3/c;->A:Lx3/d;

    check-cast v1, Loc/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lx3/c;->y:Ljava/lang/String;

    const-string v1, "tag"

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "message"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const/4 p0, 0x0

    return-object p0

    :cond_2
    iget-object p0, p0, Lx3/c;->C:Lt5/c;

    throw p0
.end method
