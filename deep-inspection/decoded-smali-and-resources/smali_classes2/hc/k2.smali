.class public final Lhc/k2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lhc/m2;


# direct methods
.method public synthetic constructor <init>(Lhc/m2;I)V
    .locals 0

    iput p2, p0, Lhc/k2;->e:I

    iput-object p1, p0, Lhc/k2;->h:Lhc/m2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    iget p2, p0, Lhc/k2;->e:I

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string p2, "view"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object p0, p0, Lhc/k2;->h:Lhc/m2;

    invoke-static {p0}, Lhc/m2;->a(Lhc/m2;)V

    return-void

    :goto_0
    const-string p2, "view"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lhc/k2;->h:Lhc/m2;

    iget-object p2, p1, Lhc/m2;->o:Lec/i;

    const/4 p3, 0x0

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p2

    const-string p4, "binding.root"

    invoke-static {p2, p4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p4, p1, Lhc/m2;->p:Ljava/lang/Object;

    monitor-enter p4

    const/4 p5, 0x2

    :try_start_0
    new-array p5, p5, [I

    invoke-virtual {p2, p5}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 p6, 0x0

    aget p6, p5, p6

    const/4 p7, 0x1

    aget p8, p5, p7

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p9

    add-int/2addr p9, p6

    aget p5, p5, p7

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    add-int/2addr p5, p2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p7, 0x7f0705f5

    invoke-virtual {p2, p7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    add-int/2addr p5, p2

    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2, p6, p8, p9, p5}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p2, p1, Lhc/m2;->n:Landroid/graphics/Rect;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p4

    iget-object p1, p0, Lhc/k2;->h:Lhc/m2;

    iget-object p1, p1, Lhc/m2;->o:Lec/i;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void

    :cond_0
    const-string p0, "binding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p3

    :catchall_0
    move-exception p0

    monitor-exit p4

    throw p0

    :cond_1
    const-string p0, "binding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
