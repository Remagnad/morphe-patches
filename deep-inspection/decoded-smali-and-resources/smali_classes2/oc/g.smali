.class public final Loc/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Loc/f;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/honeyspace/sdk/BackgroundUtils;

.field public final c:Llc/a;

.field public final d:I

.field public final e:Z

.field public final f:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/BackgroundUtils;Llc/a;IZ)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backgroundUtils"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loc/g;->a:Landroid/content/Context;

    iput-object p2, p0, Loc/g;->b:Lcom/honeyspace/sdk/BackgroundUtils;

    iput-object p3, p0, Loc/g;->c:Llc/a;

    iput p4, p0, Loc/g;->d:I

    iput-boolean p5, p0, Loc/g;->e:Z

    new-instance p1, Lhc/c;

    const/16 p2, 0x8

    invoke-direct {p1, p2, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Loc/g;->f:Lmm/j;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 11

    iget-boolean v0, p0, Loc/g;->e:Z

    if-nez v0, :cond_0

    iget v3, p0, Loc/g;->d:I

    iget-object v1, p0, Loc/g;->b:Lcom/honeyspace/sdk/BackgroundUtils;

    const-string v0, "window"

    iget-object v2, p0, Loc/g;->a:Landroid/content/Context;

    invoke-virtual {v2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    const/4 v4, 0x1

    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    iget-object v0, p0, Loc/g;->f:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    invoke-interface/range {v1 .. v10}, Lcom/honeyspace/sdk/BackgroundUtils;->takeScreenshot(IIZLandroid/graphics/Rect;IIZIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Landroid/view/SemBlurInfo$Builder;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/view/SemBlurInfo$Builder;-><init>(I)V

    invoke-virtual {v1, v0}, Landroid/view/SemBlurInfo$Builder;->setBitmap(Landroid/graphics/Bitmap;)Landroid/view/SemBlurInfo$Builder;

    iget-object p0, p0, Loc/g;->c:Llc/a;

    iget-object p0, p0, Llc/a;->e:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/SemBlurInfo$Builder;->build()Landroid/view/SemBlurInfo;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V

    :cond_0
    return-void
.end method

.method public final b()V
    .locals 3

    iget-boolean v0, p0, Loc/g;->e:Z

    const/16 v1, 0x8

    iget-object p0, p0, Loc/g;->c:Llc/a;

    if-eqz v0, :cond_0

    iget-object p0, p0, Llc/a;->i:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Llc/a;->e:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V

    iget-object v0, p0, Llc/a;->e:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Llc/a;->i:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public final c()V
    .locals 4

    iget-boolean v0, p0, Loc/g;->e:Z

    const/4 v1, 0x0

    iget-object v2, p0, Loc/g;->c:Llc/a;

    if-eqz v0, :cond_0

    iget-object p0, v2, Llc/a;->i:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object v0, v2, Llc/a;->e:Landroid/view/View;

    iget-object p0, p0, Loc/g;->a:Landroid/content/Context;

    const v3, 0x106000d

    invoke-virtual {p0, v3}, Landroid/content/Context;->getColor(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object p0, v2, Llc/a;->e:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, v2, Llc/a;->i:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method
