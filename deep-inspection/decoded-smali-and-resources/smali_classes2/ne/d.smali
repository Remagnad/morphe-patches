.class public final synthetic Lne/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/dynamicanimation/animation/h;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lne/d;->e:I

    iput-object p2, p0, Lne/d;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 2

    iget p1, p0, Lne/d;->e:I

    const-string p3, "this$0"

    const/4 p4, 0x0

    iget-object p0, p0, Lne/d;->h:Ljava/lang/Object;

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    check-cast p0, Lqe/k;

    invoke-static {p0, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lqe/k;->e:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p2, :cond_3

    iget-object p2, p0, Lqe/k;->x:Landroid/view/View;

    const-string p3, "targetView"

    if-eqz p2, :cond_2

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-virtual {p2, p4}, Landroid/view/View;->setAlpha(F)V

    iget-object p2, p0, Lqe/k;->x:Landroid/view/View;

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lqe/k;->a()Z

    move-result p4

    const/4 v1, 0x0

    invoke-static {p2, p4, v1}, Luh/a;->b0(Landroid/view/View;ZF)V

    invoke-virtual {p0}, Lqe/k;->c()Loe/a;

    move-result-object p2

    invoke-interface {p2}, Loe/a;->c()Z

    move-result p2

    if-eqz p2, :cond_4

    iget-object p2, p0, Lqe/k;->x:Landroid/view/View;

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1, p2, v1}, Lqe/k;->e(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;F)V

    goto :goto_0

    :cond_0
    invoke-static {p3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static {p3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {p3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_3
    invoke-virtual {p1, p4, p4}, Landroidx/recyclerview/widget/RecyclerView;->fling(II)Z

    :cond_4
    :goto_0
    invoke-virtual {p0}, Lqe/k;->c()Loe/a;

    move-result-object p2

    invoke-interface {p2}, Loe/a;->c()Z

    move-result p2

    if-eqz p2, :cond_5

    iget p2, p0, Lqe/k;->t:I

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_5
    invoke-virtual {p0}, Lqe/k;->f()V

    return-void

    :pswitch_1
    check-cast p0, Lne/f;

    iget-object p1, p0, Lne/f;->y:Ljava/lang/Runnable;

    if-eqz p1, :cond_6

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    iput-object v0, p0, Lne/f;->y:Ljava/lang/Runnable;

    :cond_6
    iput-object v0, p0, Lne/f;->v:Landroidx/dynamicanimation/animation/q;

    if-eqz p2, :cond_7

    goto :goto_1

    :cond_7
    invoke-virtual {p0}, Lne/f;->c()V

    iput p4, p0, Lne/f;->n:I

    :goto_1
    return-void

    :goto_2
    check-cast p0, Lof/w;

    invoke-static {p0, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "Drop animation is ended"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lof/w;->h:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-nez p2, :cond_8

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_8
    iget-object p0, p0, Lof/w;->l:Lof/p0;

    if-eqz p0, :cond_9

    iget-object p1, p0, Lof/p0;->a:Landroid/view/View;

    move-object p2, p1

    check-cast p2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {p2, p4}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lof/p0;->b:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->E:Lof/w;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->i(Landroid/view/View;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)V

    :cond_9
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
