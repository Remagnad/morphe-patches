.class public final synthetic Lhc/o2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/util/ArrayList;

.field public final synthetic i:Lhc/s2;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;Lhc/s2;I)V
    .locals 0

    iput p3, p0, Lhc/o2;->e:I

    iput-object p1, p0, Lhc/o2;->h:Ljava/util/ArrayList;

    iput-object p2, p0, Lhc/o2;->i:Lhc/s2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 17

    move-object/from16 v0, p0

    iget v2, v0, Lhc/o2;->e:I

    const-wide/16 v3, 0x190

    const/4 v5, 0x0

    iget-object v14, v0, Lhc/o2;->i:Lhc/s2;

    const-string v6, "this$0"

    iget-object v0, v0, Lhc/o2;->h:Ljava/util/ArrayList;

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_6

    :pswitch_0
    const-string v2, "$changes"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v14, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    const-string v7, "changes"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v12, v6

    check-cast v12, Lhc/p2;

    iget-object v6, v12, Lhc/p2;->a:Landroidx/recyclerview/widget/t2;

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    iget-object v6, v6, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    move-object v10, v6

    goto :goto_1

    :cond_0
    move-object v10, v7

    :goto_1
    iget-object v6, v12, Lhc/p2;->b:Landroidx/recyclerview/widget/t2;

    if-eqz v6, :cond_1

    iget-object v6, v6, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    move-object v13, v6

    goto :goto_2

    :cond_1
    move-object v13, v7

    :goto_2
    sget-object v15, Lhc/s2;->z:Landroid/view/animation/PathInterpolator;

    iget-object v11, v14, Lhc/s2;->u:Ljava/util/ArrayList;

    if-eqz v10, :cond_2

    invoke-virtual {v10}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v9

    const-string v6, "view.animate().setDurati\u2026ngeDuration\n            )"

    invoke-static {v9, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, v12, Lhc/p2;->a:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v6, v12, Lhc/p2;->e:I

    iget v7, v12, Lhc/p2;->c:I

    sub-int/2addr v6, v7

    int-to-float v6, v6

    invoke-virtual {v9, v6}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    iget v6, v12, Lhc/p2;->f:I

    iget v7, v12, Lhc/p2;->d:I

    sub-int/2addr v6, v7

    int-to-float v6, v6

    invoke-virtual {v9, v6}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v9, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v15}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v8

    new-instance v7, Lhc/r2;

    const/16 v16, 0x0

    move-object v6, v7

    move-object v1, v7

    move-object v7, v14

    move-object v3, v8

    move-object v8, v12

    move-object v4, v11

    move/from16 v11, v16

    invoke-direct/range {v6 .. v11}, Lhc/r2;-><init>(Lhc/s2;Lhc/p2;Landroid/view/ViewPropertyAnimator;Landroid/view/View;I)V

    invoke-virtual {v3, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_3

    :cond_2
    move-object v4, v11

    :goto_3
    if-eqz v13, :cond_3

    invoke-virtual {v13}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v9

    iget-object v1, v12, Lhc/p2;->b:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v9, v5}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v3, 0x190

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v1, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v15}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v15, Lhc/r2;

    const/4 v11, 0x1

    move-object v6, v15

    move-object v7, v14

    move-object v8, v12

    move-object v10, v13

    invoke-direct/range {v6 .. v11}, Lhc/r2;-><init>(Lhc/s2;Lhc/p2;Landroid/view/ViewPropertyAnimator;Landroid/view/View;I)V

    invoke-virtual {v1, v15}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto/16 :goto_0

    :cond_3
    const-wide/16 v3, 0x190

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v1, v14, Lhc/s2;->q:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void

    :pswitch_1
    const-string v1, "$moves"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v14, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const-string v6, "moves"

    invoke-static {v2, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lhc/q2;

    const-string v6, "holder"

    iget-object v8, v2, Lhc/q2;->a:Landroidx/recyclerview/widget/t2;

    invoke-static {v8, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v10, v8, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v6, "holder.itemView"

    invoke-static {v10, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v6, v2, Lhc/q2;->d:I

    iget v7, v2, Lhc/q2;->b:I

    sub-int v9, v6, v7

    iget v6, v2, Lhc/q2;->e:I

    iget v2, v2, Lhc/q2;->c:I

    sub-int v11, v6, v2

    if-eqz v9, :cond_5

    invoke-virtual {v10}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    :cond_5
    if-eqz v11, :cond_6

    invoke-virtual {v10}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    :cond_6
    invoke-virtual {v10}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v12

    sget-object v2, Lhc/s2;->z:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v12, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    iget-object v2, v14, Lhc/s2;->s:Ljava/util/ArrayList;

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-boolean v2, v14, Lhc/s2;->x:Z

    if-nez v2, :cond_7

    const-wide/16 v6, 0x64

    goto :goto_5

    :cond_7
    move-wide v6, v3

    :goto_5
    invoke-virtual {v12, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v15, Landroidx/recyclerview/widget/n;

    const/4 v13, 0x1

    move-object v6, v15

    move-object v7, v14

    invoke-direct/range {v6 .. v13}, Landroidx/recyclerview/widget/n;-><init>(Landroidx/recyclerview/widget/y2;Landroidx/recyclerview/widget/t2;ILandroid/view/View;ILandroid/view/ViewPropertyAnimator;I)V

    invoke-virtual {v2, v15}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_4

    :cond_8
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v1, v14, Lhc/s2;->p:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void

    :goto_6
    const-string v1, "$additions"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v14, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "additions"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroidx/recyclerview/widget/t2;

    iget-object v3, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    sget-object v4, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v6, 0x2

    new-array v7, v6, [F

    fill-array-data v7, :array_0

    invoke-static {v3, v4, v7}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    iget-object v4, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v4, v5}, Landroid/view/View;->setScaleX(F)V

    iget-object v4, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v4, v5}, Landroid/view/View;->setScaleY(F)V

    iget-object v4, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    sget-object v7, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    const/4 v8, 0x1

    new-array v9, v8, [F

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    aput v11, v9, v10

    invoke-static {v4, v7, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    iget-object v7, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    sget-object v9, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    new-array v12, v8, [F

    aput v11, v12, v10

    invoke-static {v7, v9, v12}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v7

    new-instance v9, Landroid/animation/AnimatorSet;

    invoke-direct {v9}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v12, 0x3

    new-array v12, v12, [Landroid/animation/Animator;

    aput-object v3, v12, v10

    aput-object v4, v12, v8

    aput-object v7, v12, v6

    invoke-virtual {v9, v12}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v9, v3}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v3, 0x1f4

    invoke-virtual {v9, v3, v4}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    const-wide/16 v3, 0x14

    invoke-virtual {v9, v3, v4}, Landroid/animation/AnimatorSet;->setStartDelay(J)V

    new-instance v3, Lr3/o;

    invoke-direct {v3, v14, v2, v6}, Lr3/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v9, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v9}, Landroid/animation/AnimatorSet;->start()V

    goto :goto_7

    :cond_9
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v1, v14, Lhc/s2;->o:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
