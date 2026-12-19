.class public final Landroidx/recyclerview/widget/n;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# static fields
.field public static final synthetic n:I


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:I

.field public final synthetic j:Landroid/view/View;

.field public final synthetic k:I

.field public final synthetic l:Ljava/lang/Object;

.field public final synthetic m:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroidx/recyclerview/widget/y2;Landroidx/recyclerview/widget/t2;ILandroid/view/View;ILandroid/view/ViewPropertyAnimator;I)V
    .locals 0

    .line 1
    iput p7, p0, Landroidx/recyclerview/widget/n;->e:I

    iput-object p1, p0, Landroidx/recyclerview/widget/n;->m:Ljava/lang/Object;

    iput-object p2, p0, Landroidx/recyclerview/widget/n;->h:Ljava/lang/Object;

    iput p3, p0, Landroidx/recyclerview/widget/n;->i:I

    iput-object p4, p0, Landroidx/recyclerview/widget/n;->j:Landroid/view/View;

    iput p5, p0, Landroidx/recyclerview/widget/n;->k:I

    iput-object p6, p0, Landroidx/recyclerview/widget/n;->l:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/common/iconview/FolderIconView;Ljava/util/ArrayList;Lcom/honeyspace/ui/common/iconview/IconView;II)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Landroidx/recyclerview/widget/n;->e:I

    .line 2
    iput-object p1, p0, Landroidx/recyclerview/widget/n;->h:Ljava/lang/Object;

    iput-object p2, p0, Landroidx/recyclerview/widget/n;->j:Landroid/view/View;

    iput-object p3, p0, Landroidx/recyclerview/widget/n;->l:Ljava/lang/Object;

    iput-object p4, p0, Landroidx/recyclerview/widget/n;->m:Ljava/lang/Object;

    iput p5, p0, Landroidx/recyclerview/widget/n;->i:I

    iput p6, p0, Landroidx/recyclerview/widget/n;->k:I

    .line 3
    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 5

    iget v0, p0, Landroidx/recyclerview/widget/n;->e:I

    iget v1, p0, Landroidx/recyclerview/widget/n;->k:I

    iget-object v2, p0, Landroidx/recyclerview/widget/n;->j:Landroid/view/View;

    const/4 v3, 0x0

    iget v4, p0, Landroidx/recyclerview/widget/n;->i:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    return-void

    :pswitch_0
    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v4, :cond_0

    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationX(F)V

    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationY(F)V

    :cond_1
    return-void

    :pswitch_1
    if-eqz v4, :cond_2

    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationX(F)V

    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationY(F)V

    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 6

    iget v0, p0, Landroidx/recyclerview/widget/n;->e:I

    const/4 v1, -0x3

    iget-object v2, p0, Landroidx/recyclerview/widget/n;->h:Ljava/lang/Object;

    iget-object v3, p0, Landroidx/recyclerview/widget/n;->m:Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, p0, Landroidx/recyclerview/widget/n;->l:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    return-void

    :pswitch_0
    const-string p0, "animator"

    .line 1
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    check-cast v5, Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v5, v4}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 3
    check-cast v3, Lhc/s2;

    check-cast v2, Landroidx/recyclerview/widget/t2;

    .line 4
    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/t1;->d(Landroidx/recyclerview/widget/t2;)V

    .line 5
    iget-object p0, v3, Lhc/s2;->s:Ljava/util/ArrayList;

    .line 6
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 7
    invoke-virtual {v3}, Lhc/s2;->j()Z

    move-result p0

    if-nez p0, :cond_0

    .line 8
    invoke-virtual {v3}, Landroidx/recyclerview/widget/t1;->e()V

    .line 9
    :cond_0
    iget p0, v3, Lhc/s2;->v:I

    .line 10
    sget-object p1, Lhc/s2;->y:Landroid/animation/TimeInterpolator;

    and-int/lit8 p1, p0, 0x2

    if-eqz p1, :cond_1

    and-int/2addr p0, v1

    .line 11
    iput p0, v3, Lhc/s2;->v:I

    .line 12
    :cond_1
    iget p0, v3, Lhc/s2;->v:I

    and-int/lit8 p1, p0, 0x8

    if-eqz p1, :cond_2

    or-int/lit8 p0, p0, 0x10

    .line 13
    iput p0, v3, Lhc/s2;->v:I

    :cond_2
    return-void

    .line 14
    :pswitch_1
    check-cast v5, Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v5, v4}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 15
    check-cast v3, Landroidx/recyclerview/widget/r;

    check-cast v2, Landroidx/recyclerview/widget/t2;

    .line 16
    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/t1;->d(Landroidx/recyclerview/widget/t2;)V

    .line 17
    iget-object p0, v3, Landroidx/recyclerview/widget/r;->s:Ljava/util/ArrayList;

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 18
    invoke-virtual {v3}, Landroidx/recyclerview/widget/r;->r()V

    .line 19
    iget p0, v3, Landroidx/recyclerview/widget/r;->v:I

    and-int/lit8 p1, p0, 0x2

    if-eqz p1, :cond_3

    and-int/2addr p0, v1

    .line 20
    iput p0, v3, Landroidx/recyclerview/widget/r;->v:I

    .line 21
    :cond_3
    iget p0, v3, Landroidx/recyclerview/widget/r;->v:I

    and-int/lit8 p1, p0, 0x8

    if-eqz p1, :cond_4

    or-int/lit8 p0, p0, 0x10

    .line 22
    iput p0, v3, Landroidx/recyclerview/widget/r;->v:I

    :cond_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;Z)V
    .locals 7

    iget v0, p0, Landroidx/recyclerview/widget/n;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1, p2}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;Z)V

    return-void

    :pswitch_0
    const-string p2, "animation"

    .line 23
    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    iget-object p1, p0, Landroidx/recyclerview/widget/n;->h:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iget-object p2, p0, Landroidx/recyclerview/widget/n;->j:Landroid/view/View;

    check-cast p2, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dropToCreateFolder onAnimationEnd "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 25
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 26
    iget-object v0, p0, Landroidx/recyclerview/widget/n;->l:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .line 27
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 28
    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_0

    .line 29
    :cond_0
    iget-object v0, p0, Landroidx/recyclerview/widget/n;->m:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    .line 30
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v1

    iget v2, p0, Landroidx/recyclerview/widget/n;->i:I

    iget v3, p0, Landroidx/recyclerview/widget/n;->k:I

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    .line 31
    new-instance p0, Lka/s;

    const/4 p1, 0x4

    invoke-direct {p0, p2, p1}, Lka/s;-><init>(Lcom/honeyspace/ui/common/iconview/FolderIconView;I)V

    const-wide/16 v0, 0x64

    invoke-virtual {p2, p0, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 2

    iget v0, p0, Landroidx/recyclerview/widget/n;->e:I

    iget-object v1, p0, Landroidx/recyclerview/widget/n;->m:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    return-void

    :pswitch_0
    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lhc/s2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :pswitch_1
    check-cast v1, Landroidx/recyclerview/widget/r;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
