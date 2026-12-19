.class public final Lyi/l;
.super Lqh/a;
.source "SourceFile"


# instance fields
.field public final m:Landroid/content/Context;

.field public final n:Landroid/view/View;

.field public final o:Z

.field public final p:Lmm/j;

.field public final q:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Z)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lqh/a;-><init>()V

    iput-object p1, p0, Lyi/l;->m:Landroid/content/Context;

    iput-object p2, p0, Lyi/l;->n:Landroid/view/View;

    iput-boolean p3, p0, Lyi/l;->o:Z

    new-instance p1, Lyi/k;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lyi/k;-><init>(Lyi/l;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lyi/l;->p:Lmm/j;

    new-instance p1, Lyi/k;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lyi/k;-><init>(Lyi/l;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lyi/l;->q:Lmm/j;

    return-void
.end method


# virtual methods
.method public final t(ZLeb/c4;ZZ)Leb/b4;
    .locals 1

    iget-object p1, p0, Lyi/l;->n:Landroid/view/View;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const-string p2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    iget p2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget p1, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget-object p3, p0, Lyi/l;->q:Lmm/j;

    invoke-virtual {p3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {p4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result p4

    sub-int/2addr p4, p2

    sget-object v0, Lgi/n;->a:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    sub-int/2addr p4, v0

    div-int/lit8 p4, p4, 0x2

    iget-boolean v0, p0, Lyi/l;->o:Z

    if-eqz v0, :cond_2

    iget-object p0, p0, Lyi/l;->p:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v0, Lki/a;->a:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    invoke-virtual {p3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p0

    sub-int/2addr p0, p1

    sget-object p3, Lgi/n;->a:Landroid/graphics/Point;

    iget p3, p3, Landroid/graphics/Point;->x:I

    sub-int/2addr p0, p3

    :goto_2
    new-instance p3, Leb/b4;

    int-to-float p4, p4

    int-to-float p0, p0

    invoke-direct {p3, p4, p2, p1, p0}, Leb/b4;-><init>(FIIF)V

    return-object p3
.end method
