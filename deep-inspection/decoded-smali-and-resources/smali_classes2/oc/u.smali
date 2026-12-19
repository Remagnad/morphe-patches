.class public final Loc/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Loc/f;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Llc/a;

.field public final c:Z

.field public final d:Lmm/j;

.field public e:Landroid/view/SemBlurInfo;


# direct methods
.method public constructor <init>(Landroid/content/Context;Llc/a;Z)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loc/u;->a:Landroid/content/Context;

    iput-object p2, p0, Loc/u;->b:Llc/a;

    iput-boolean p3, p0, Loc/u;->c:Z

    new-instance p1, Lhc/c;

    const/16 p2, 0xa

    invoke-direct {p1, p2, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Loc/u;->d:Lmm/j;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-boolean v0, p0, Loc/u;->c:Z

    if-nez v0, :cond_0

    new-instance v0, Landroid/view/SemBlurInfo$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/SemBlurInfo$Builder;-><init>(I)V

    iget-object v1, p0, Loc/u;->a:Landroid/content/Context;

    const v2, 0x7f060021

    invoke-virtual {v1, v2}, Landroid/content/Context;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/SemBlurInfo$Builder;->setBackgroundColor(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/SemBlurInfo$Builder;->build()Landroid/view/SemBlurInfo;

    move-result-object v0

    iput-object v0, p0, Loc/u;->e:Landroid/view/SemBlurInfo;

    :cond_0
    return-void
.end method

.method public final b()V
    .locals 2

    iget-boolean v0, p0, Loc/u;->c:Z

    const/16 v1, 0x8

    iget-object p0, p0, Loc/u;->b:Llc/a;

    if-eqz v0, :cond_0

    iget-object p0, p0, Llc/a;->i:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Llc/a;->e:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public final c()V
    .locals 5

    iget-boolean v0, p0, Loc/u;->c:Z

    const/4 v1, 0x0

    iget-object v2, p0, Loc/u;->b:Llc/a;

    if-eqz v0, :cond_0

    iget-object p0, v2, Llc/a;->i:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object v0, v2, Llc/a;->e:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget-object v3, p0, Loc/u;->d:Lmm/j;

    invoke-virtual {v3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v4

    iput v4, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {v3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v3}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x106000d

    invoke-virtual {v2, v3}, Landroid/content/Context;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object p0, p0, Loc/u;->e:Landroid/view/SemBlurInfo;

    invoke-virtual {v0, p0}, Landroid/view/View;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method
