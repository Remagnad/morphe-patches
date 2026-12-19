.class public final Lcd/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcd/d;

.field public final c:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcd/b;)V
    .locals 8
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/c;->a:Landroid/content/Context;

    new-instance v0, Lhc/c;

    const/16 v1, 0xb

    invoke-direct {v0, v1, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result v1

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v5

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v4

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    if-ne p2, v0, :cond_0

    new-instance p2, Lcd/d;

    const/4 v7, 0x1

    move-object v2, p2

    move-object v3, p1

    move v6, v1

    invoke-direct/range {v2 .. v7}, Lcd/d;-><init>(Landroid/content/Context;IIZI)V

    goto :goto_0

    :cond_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_1
    new-instance p2, Lcd/d;

    const/4 v7, 0x0

    move-object v2, p2

    move-object v3, p1

    move v6, v1

    invoke-direct/range {v2 .. v7}, Lcd/d;-><init>(Landroid/content/Context;IIZI)V

    :goto_0
    iput-object p2, p0, Lcd/c;->b:Lcd/d;

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->fontScale:F

    const p2, 0x3fa66666    # 1.3f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x2

    goto :goto_1

    :cond_3
    const/4 v0, 0x3

    :goto_1
    iput v0, p0, Lcd/c;->c:I

    return-void
.end method
