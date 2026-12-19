.class public final Lp9/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public b:I

.field public c:I

.field public d:Lp9/c;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILcom/honeyspace/sdk/source/DeviceStatusSource;)V
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceType"

    invoke-static {p2, v0}, Lcom/honeyspace/ui/common/parser/a;->u(ILjava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp9/d;->a:Landroid/content/Context;

    new-instance v0, Lg1/y;

    const/16 v1, 0x1d

    invoke-direct {v0, v1, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v1

    iput v1, p0, Lp9/d;->b:I

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    iput v1, p0, Lp9/d;->c:I

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    const/4 v0, 0x0

    if-eqz p2, :cond_7

    add-int/lit8 v1, p2, -0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eqz v1, :cond_4

    const/4 v4, 0x1

    if-eq v1, v4, :cond_3

    if-eq v1, v2, :cond_1

    const/4 p3, 0x3

    if-eq v1, p3, :cond_4

    const/4 p3, 0x4

    if-ne v1, p3, :cond_0

    new-instance p3, Lp9/a;

    iget v0, p0, Lp9/d;->c:I

    iget v1, p0, Lp9/d;->b:I

    invoke-direct {p3, v0, p1, v1, v3}, Lp9/a;-><init>(ILandroid/content/Context;II)V

    goto :goto_0

    :cond_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_1
    invoke-static {p3, v3, v4, v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    new-instance p3, Lp9/e;

    iget v0, p0, Lp9/d;->c:I

    iget v1, p0, Lp9/d;->b:I

    invoke-direct {p3, p1, v0, v1}, Lp9/e;-><init>(Landroid/content/Context;II)V

    goto :goto_0

    :cond_2
    new-instance p3, Lp9/b;

    iget v0, p0, Lp9/d;->c:I

    iget v1, p0, Lp9/d;->b:I

    invoke-direct {p3, p1, v0, v1}, Lp9/b;-><init>(Landroid/content/Context;II)V

    goto :goto_0

    :cond_3
    new-instance p3, Lp9/a;

    iget v0, p0, Lp9/d;->c:I

    iget v1, p0, Lp9/d;->b:I

    invoke-direct {p3, v0, p1, v1, v4}, Lp9/a;-><init>(ILandroid/content/Context;II)V

    goto :goto_0

    :cond_4
    new-instance p3, Lp9/e;

    iget v0, p0, Lp9/d;->c:I

    iget v1, p0, Lp9/d;->b:I

    invoke-direct {p3, p1, v0, v1}, Lp9/e;-><init>(Landroid/content/Context;II)V

    :goto_0
    iput-object p3, p0, Lp9/d;->d:Lp9/c;

    const/4 p3, 0x5

    if-ne p2, p3, :cond_6

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f07018d

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    iput p2, p0, Lp9/d;->c:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f070189

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    iput p2, p0, Lp9/d;->b:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f07018a

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    iget p3, p0, Lp9/d;->b:I

    mul-int/2addr p2, v2

    sub-int p2, p3, p2

    if-ge p2, p3, :cond_5

    iput p2, p0, Lp9/d;->b:I

    :cond_5
    new-instance p2, Lp9/a;

    iget p3, p0, Lp9/d;->c:I

    iget v0, p0, Lp9/d;->b:I

    invoke-direct {p2, p3, p1, v0, v3}, Lp9/a;-><init>(ILandroid/content/Context;II)V

    iput-object p2, p0, Lp9/d;->d:Lp9/c;

    :cond_6
    return-void

    :cond_7
    throw v0
.end method
