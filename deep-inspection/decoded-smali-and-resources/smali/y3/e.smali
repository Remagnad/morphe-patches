.class public final Ly3/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:Ly3/c;

.field public final c:Ly3/d;


# direct methods
.method public constructor <init>(Lj4/c;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lx3/b;->a()I

    move-result v0

    iput v0, p0, Ly3/e;->a:I

    new-instance v0, Ly3/c;

    invoke-direct {v0, p0, p1}, Ly3/c;-><init>(Ly3/e;Lj4/c;)V

    iput-object v0, p0, Ly3/e;->b:Ly3/c;

    new-instance p1, Ly3/d;

    invoke-direct {p1, p0}, Ly3/d;-><init>(Ly3/e;)V

    iput-object p1, p0, Ly3/e;->c:Ly3/d;

    return-void
.end method

.method public static c(Landroidx/window/extensions/embedding/SplitAttributes;)Ly3/t;
    .locals 3

    new-instance v0, Ly3/p;

    invoke-direct {v0}, Ly3/p;-><init>()V

    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitAttributes;->getSplitType()Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v1

    const-string v2, "splitAttributes.splitType"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v2, v1, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$HingeSplitType;

    if-eqz v2, :cond_0

    sget-object v1, Ly3/s;->e:Ly3/s;

    goto :goto_0

    :cond_0
    instance-of v2, v1, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$ExpandContainersSplitType;

    if-eqz v2, :cond_1

    sget-object v1, Ly3/s;->c:Ly3/s;

    goto :goto_0

    :cond_1
    instance-of v2, v1, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    if-eqz v2, :cond_7

    sget-object v2, Ly3/s;->c:Ly3/s;

    check-cast v1, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;->getRatio()F

    move-result v1

    invoke-static {v1}, Loc/a;->x(F)Ly3/s;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ly3/p;->c(Ly3/s;)V

    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitAttributes;->getLayoutDirection()I

    move-result p0

    if-eqz p0, :cond_6

    const/4 v1, 0x1

    if-eq p0, v1, :cond_5

    const/4 v1, 0x3

    if-eq p0, v1, :cond_4

    const/4 v1, 0x4

    if-eq p0, v1, :cond_3

    const/4 v1, 0x5

    if-ne p0, v1, :cond_2

    sget-object p0, Ly3/q;->f:Ly3/q;

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unknown layout direction: "

    invoke-static {v1, p0}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    sget-object p0, Ly3/q;->e:Ly3/q;

    goto :goto_1

    :cond_4
    sget-object p0, Ly3/q;->b:Ly3/q;

    goto :goto_1

    :cond_5
    sget-object p0, Ly3/q;->d:Ly3/q;

    goto :goto_1

    :cond_6
    sget-object p0, Ly3/q;->c:Ly3/q;

    :goto_1
    invoke-virtual {v0, p0}, Ly3/p;->b(Ly3/q;)V

    invoke-virtual {v0}, Ly3/p;->a()Ly3/t;

    move-result-object p0

    return-object p0

    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unknown split type: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final a(Ljava/util/List;)Ljava/util/ArrayList;
    .locals 2

    const-string v0, "splitInfoList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/SplitInfo;

    invoke-virtual {p0, v1}, Ly3/e;->b(Landroidx/window/extensions/embedding/SplitInfo;)Ly3/v;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public final b(Landroidx/window/extensions/embedding/SplitInfo;)Ly3/v;
    .locals 5

    const/4 v0, 0x1

    iget v1, p0, Ly3/e;->a:I

    if-eq v1, v0, :cond_1

    const/4 v0, 0x2

    if-eq v1, v0, :cond_0

    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitInfo;->getPrimaryActivityStack()Landroidx/window/extensions/embedding/ActivityStack;

    move-result-object p0

    const-string v0, "splitInfo.primaryActivityStack"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitInfo;->getSecondaryActivityStack()Landroidx/window/extensions/embedding/ActivityStack;

    move-result-object v0

    const-string v1, "splitInfo.secondaryActivityStack"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ly3/v;

    new-instance v2, Ly3/b;

    invoke-virtual {p0}, Landroidx/window/extensions/embedding/ActivityStack;->getActivities()Ljava/util/List;

    move-result-object v3

    const-string v4, "primaryActivityStack.activities"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/window/extensions/embedding/ActivityStack;->isEmpty()Z

    move-result p0

    invoke-direct {v2, v3, p0}, Ly3/b;-><init>(Ljava/util/List;Z)V

    new-instance p0, Ly3/b;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/ActivityStack;->getActivities()Ljava/util/List;

    move-result-object v3

    const-string v4, "secondaryActivityStack.activities"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/ActivityStack;->isEmpty()Z

    move-result v0

    invoke-direct {p0, v3, v0}, Ly3/b;-><init>(Ljava/util/List;Z)V

    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitInfo;->getSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object p1

    const-string v0, "splitInfo.splitAttributes"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Ly3/e;->c(Landroidx/window/extensions/embedding/SplitAttributes;)Ly3/t;

    move-result-object p1

    invoke-direct {v1, v2, p0, p1}, Ly3/v;-><init>(Ly3/b;Ly3/b;Ly3/t;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Ly3/e;->c:Ly3/d;

    invoke-virtual {p0, p1}, Ly3/d;->e(Landroidx/window/extensions/embedding/SplitInfo;)Ly3/v;

    move-result-object v1

    goto :goto_0

    :cond_1
    iget-object p0, p0, Ly3/e;->b:Ly3/c;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Ly3/c;->f(Landroidx/window/extensions/embedding/SplitInfo;)Ly3/v;

    move-result-object v1

    :goto_0
    return-object v1
.end method
