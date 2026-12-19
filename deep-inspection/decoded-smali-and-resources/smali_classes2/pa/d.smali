.class public final Lpa/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:I

.field public final c:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public final d:Lmm/j;

.field public final e:Z

.field public final f:Lpa/c;

.field public final g:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;ILcom/honeyspace/sdk/source/DeviceStatusSource;Z)V
    .locals 9

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceType"

    invoke-static {p2, v0}, Lcom/honeyspace/ui/common/parser/a;->u(ILjava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpa/d;->a:Landroid/content/Context;

    iput p2, p0, Lpa/d;->b:I

    iput-object p3, p0, Lpa/d;->c:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    new-instance v0, Lr9/b;

    const/16 v1, 0x8

    invoke-direct {v0, v1, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lpa/d;->d:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result v1

    iput-boolean v1, p0, Lpa/d;->e:Z

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v1

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v0

    const/4 v2, 0x0

    if-eqz p2, :cond_c

    add-int/lit8 v3, p2, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v3, :cond_4

    if-eq v3, v7, :cond_3

    if-eq v3, v6, :cond_1

    if-ne v3, v5, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_1
    invoke-interface {p3, p4}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v8

    if-eqz v8, :cond_2

    new-instance v8, Lpa/b;

    invoke-direct {v8, v0, p1, v1, v7}, Lpa/b;-><init>(ILandroid/content/Context;II)V

    goto :goto_1

    :cond_2
    new-instance v8, Lpa/b;

    invoke-direct {v8, v0, p1, v1, v4}, Lpa/b;-><init>(ILandroid/content/Context;II)V

    goto :goto_1

    :cond_3
    new-instance v8, Lpa/e;

    invoke-direct {v8, p1, v0, v1}, Lpa/e;-><init>(Landroid/content/Context;II)V

    goto :goto_1

    :cond_4
    :goto_0
    new-instance v8, Lpa/b;

    invoke-direct {v8, v0, p1, v1, v7}, Lpa/b;-><init>(ILandroid/content/Context;II)V

    :goto_1
    iput-object v8, p0, Lpa/d;->f:Lpa/c;

    if-eqz p2, :cond_b

    if-eqz v3, :cond_9

    if-eq v3, v7, :cond_8

    if-eq v3, v6, :cond_6

    if-ne v3, v5, :cond_5

    new-instance p2, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_2

    :cond_5
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_6
    invoke-interface {p3, p4}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result p2

    if-eqz p2, :cond_7

    new-instance p2, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_2

    :cond_7
    new-instance p2, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_2

    :cond_8
    new-instance p2, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_2

    :cond_9
    new-instance p2, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;-><init>(Landroid/content/Context;)V

    :goto_2
    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getTextOrientation(Landroid/content/Context;)I

    move-result p1

    if-ne p1, v7, :cond_a

    move v4, v7

    :cond_a
    iput-boolean v4, p0, Lpa/d;->g:Z

    return-void

    :cond_b
    throw v2

    :cond_c
    throw v2
.end method
