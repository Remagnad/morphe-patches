.class public final Lcb/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcb/g;

.field public final i:Lcom/honeyspace/ui/common/model/FolderType;

.field public final j:I

.field public final k:I

.field public final l:Ljava/lang/String;

.field public final m:Lmm/j;

.field public final n:Z

.field public final o:Z

.field public final p:I

.field public final q:I

.field public final r:Z

.field public final s:I

.field public final t:Lcb/i;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILcb/g;Lcom/honeyspace/ui/common/model/FolderType;II)V
    .locals 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceType"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "folderType"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcb/h;->e:Landroid/content/Context;

    iput-object p3, p0, Lcb/h;->h:Lcb/g;

    iput-object p4, p0, Lcb/h;->i:Lcom/honeyspace/ui/common/model/FolderType;

    iput p5, p0, Lcb/h;->j:I

    iput p6, p0, Lcb/h;->k:I

    const-string v0, "FolderLayoutStyle"

    iput-object v0, p0, Lcb/h;->l:Ljava/lang/String;

    new-instance v0, Lha/z;

    const/4 v1, 0x2

    invoke-direct {v0, p2, v1, p0}, Lha/z;-><init>(IILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcb/h;->m:Lmm/j;

    invoke-virtual {p0}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result v0

    iput-boolean v0, p0, Lcb/h;->n:Z

    invoke-static {p1}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iput-boolean v0, p0, Lcb/h;->o:Z

    invoke-virtual {p0}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v0

    iput v0, p0, Lcb/h;->p:I

    invoke-virtual {p0}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v4

    iput v4, p0, Lcb/h;->q:I

    const/4 v4, 0x3

    const/4 v5, 0x4

    if-eq p2, v4, :cond_1

    if-eq p2, v5, :cond_1

    const/4 v6, 0x5

    if-eq p2, v6, :cond_1

    const/4 v6, 0x6

    if-eq p2, v6, :cond_1

    invoke-virtual {p0}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->y:I

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    invoke-virtual {v6, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout(Landroid/content/Context;)Landroid/graphics/Insets;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr v0, v6

    :goto_1
    invoke-virtual {p0}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Point;->x:I

    sget-object v7, Lcom/honeyspace/ui/common/model/FolderType$PopupType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    invoke-static {p4, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    iput-boolean v7, p0, Lcb/h;->r:Z

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Configuration;->hashCode()I

    move-result v7

    iput v7, p0, Lcb/h;->s:I

    new-instance v7, Landroid/graphics/Point;

    invoke-direct {v7, p5, p6}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result p3

    if-eqz p3, :cond_15

    if-eq p3, v3, :cond_14

    if-eq p3, v1, :cond_c

    if-eq p3, v4, :cond_6

    if-ne p3, v5, :cond_5

    if-eqz p2, :cond_2

    if-ne p2, v1, :cond_3

    :cond_2
    move v2, v3

    :cond_3
    if-eqz v2, :cond_4

    new-instance p2, Lcb/s;

    invoke-direct {p2, p1, v6, v0}, Lcb/s;-><init>(Landroid/content/Context;II)V

    goto/16 :goto_3

    :cond_4
    new-instance p2, Lcb/d;

    const/16 p3, 0x320

    const/16 p4, 0x4b0

    invoke-direct {p2, p4, p1, p3, v3}, Lcb/d;-><init>(ILandroid/content/Context;II)V

    goto/16 :goto_3

    :cond_5
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_6
    instance-of p2, p4, Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    if-eqz p2, :cond_a

    invoke-static {v5, v7}, Lt5/f;->v(ILandroid/graphics/Point;)Z

    move-result p2

    if-eqz p2, :cond_7

    new-instance p2, Lcb/p;

    invoke-direct {p2, p1, v6, v0}, Lcb/p;-><init>(Landroid/content/Context;II)V

    goto/16 :goto_3

    :cond_7
    iget p2, v7, Landroid/graphics/Point;->x:I

    if-ne p2, v4, :cond_8

    iget p2, v7, Landroid/graphics/Point;->y:I

    if-ne p2, v4, :cond_8

    move v2, v3

    :cond_8
    if-eqz v2, :cond_9

    new-instance p2, Lcb/r;

    invoke-direct {p2, p1, v6, v0}, Lcb/r;-><init>(Landroid/content/Context;II)V

    goto/16 :goto_3

    :cond_9
    new-instance p2, Lcb/p;

    invoke-direct {p2, p1, v6, v0}, Lcb/p;-><init>(Landroid/content/Context;II)V

    goto/16 :goto_3

    :cond_a
    invoke-static {v5, v7}, Lt5/f;->v(ILandroid/graphics/Point;)Z

    move-result p2

    if-eqz p2, :cond_b

    new-instance p2, Lcb/o;

    invoke-direct {p2, p1, v6, v0}, Lcb/o;-><init>(Landroid/content/Context;II)V

    goto/16 :goto_3

    :cond_b
    new-instance p2, Lcb/a;

    invoke-direct {p2, p1, v6, v0}, Lcb/a;-><init>(Landroid/content/Context;II)V

    goto/16 :goto_3

    :cond_c
    instance-of p2, p4, Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    if-eqz p2, :cond_10

    invoke-static {v5, v7}, Lt5/f;->v(ILandroid/graphics/Point;)Z

    move-result p2

    if-eqz p2, :cond_d

    new-instance p2, Lcb/c;

    invoke-direct {p2, p1, v6, v0}, Lcb/c;-><init>(Landroid/content/Context;II)V

    goto/16 :goto_3

    :cond_d
    iget p2, v7, Landroid/graphics/Point;->x:I

    if-ne p2, v4, :cond_e

    iget p2, v7, Landroid/graphics/Point;->y:I

    if-ne p2, v4, :cond_e

    move v2, v3

    :cond_e
    if-eqz v2, :cond_f

    new-instance p2, Lcb/f;

    invoke-direct {p2, p1, v6, v0}, Lcb/f;-><init>(Landroid/content/Context;II)V

    goto/16 :goto_3

    :cond_f
    new-instance p2, Lcb/e;

    invoke-direct {p2, p1, v6, v0}, Lcb/e;-><init>(Landroid/content/Context;II)V

    goto :goto_3

    :cond_10
    invoke-static {v5, v7}, Lt5/f;->v(ILandroid/graphics/Point;)Z

    move-result p2

    if-nez p2, :cond_12

    iget p2, v7, Landroid/graphics/Point;->x:I

    if-le p2, v5, :cond_11

    goto :goto_2

    :cond_11
    new-instance p2, Lcb/d;

    invoke-direct {p2, v6, p1, v0, v2}, Lcb/d;-><init>(ILandroid/content/Context;II)V

    goto :goto_3

    :cond_12
    :goto_2
    new-instance p2, Lcb/b;

    iget p3, v7, Landroid/graphics/Point;->x:I

    if-le p3, v5, :cond_13

    move v2, v3

    :cond_13
    invoke-direct {p2, p1, v6, v0, v2}, Lcb/b;-><init>(Landroid/content/Context;IIZ)V

    goto :goto_3

    :cond_14
    new-instance p2, Lcb/s;

    invoke-direct {p2, p1, v6, v0}, Lcb/s;-><init>(Landroid/content/Context;II)V

    goto :goto_3

    :cond_15
    instance-of p2, p4, Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    if-eqz p2, :cond_19

    invoke-static {v4, v7}, Lt5/f;->v(ILandroid/graphics/Point;)Z

    move-result p2

    if-eqz p2, :cond_16

    new-instance p2, Lcb/q;

    invoke-direct {p2, p1, v6, v0}, Lcb/q;-><init>(Landroid/content/Context;II)V

    goto :goto_3

    :cond_16
    iget p2, v7, Landroid/graphics/Point;->x:I

    if-ne p2, v4, :cond_17

    iget p2, v7, Landroid/graphics/Point;->y:I

    if-ne p2, v4, :cond_17

    move v2, v3

    :cond_17
    if-eqz v2, :cond_18

    new-instance p2, Lcb/r;

    invoke-direct {p2, p1, v6, v0}, Lcb/r;-><init>(Landroid/content/Context;II)V

    goto :goto_3

    :cond_18
    new-instance p2, Lcb/p;

    invoke-direct {p2, p1, v6, v0}, Lcb/p;-><init>(Landroid/content/Context;II)V

    goto :goto_3

    :cond_19
    invoke-static {v4, v7}, Lt5/f;->v(ILandroid/graphics/Point;)Z

    move-result p2

    if-eqz p2, :cond_1a

    new-instance p2, Lcb/d;

    invoke-direct {p2, v6, p1, v0, v3}, Lcb/d;-><init>(ILandroid/content/Context;II)V

    goto :goto_3

    :cond_1a
    new-instance p2, Lcb/o;

    invoke-direct {p2, p1, v6, v0}, Lcb/o;-><init>(Landroid/content/Context;II)V

    :goto_3
    iput-object p2, p0, Lcb/h;->t:Lcb/i;

    return-void
.end method


# virtual methods
.method public final a()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcb/h;->m:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method public final b(Landroid/content/Context;IILcom/honeyspace/ui/common/model/FolderType;Lcb/g;)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "folderType"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceType"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Configuration;->hashCode()I

    move-result p1

    iget v0, p0, Lcb/h;->s:I

    if-ne v0, p1, :cond_1

    iget p1, p0, Lcb/h;->j:I

    if-ne p1, p2, :cond_1

    iget p1, p0, Lcb/h;->k:I

    if-ne p1, p3, :cond_1

    iget-object p1, p0, Lcb/h;->i:Lcom/honeyspace/ui/common/model/FolderType;

    invoke-static {p1, p4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p0, p0, Lcb/h;->h:Lcb/g;

    if-eq p0, p5, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcb/h;->l:Ljava/lang/String;

    return-object p0
.end method
