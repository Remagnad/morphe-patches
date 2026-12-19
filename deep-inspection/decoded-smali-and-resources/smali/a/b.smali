.class public final La/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final h:I

.field public final i:Ljava/lang/Object;

.field public final j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/emoji2/text/h;I)V
    .locals 2

    const/4 v0, 0x5

    iput v0, p0, La/b;->e:I

    const/4 v0, 0x1

    new-array v0, v0, [Landroidx/emoji2/text/h;

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 3
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, La/b;-><init>(Ljava/util/List;ILjava/lang/Throwable;)V

    return-void

    .line 4
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "initCallback cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, La/b;->e:I

    iput-object p1, p0, La/b;->j:Ljava/lang/Object;

    iput p2, p0, La/b;->h:I

    iput-object p3, p0, La/b;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    .line 2
    iput p4, p0, La/b;->e:I

    iput-object p1, p0, La/b;->j:Ljava/lang/Object;

    iput-object p2, p0, La/b;->i:Ljava/lang/Object;

    iput p3, p0, La/b;->h:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;I)V
    .locals 1

    const/4 v0, 0x5

    iput v0, p0, La/b;->e:I

    const/4 v0, 0x0

    .line 5
    invoke-direct {p0, p1, p2, v0}, La/b;-><init>(Ljava/util/List;ILjava/lang/Throwable;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;ILjava/lang/Throwable;)V
    .locals 1

    const/4 v0, 0x5

    iput v0, p0, La/b;->e:I

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, La/b;->i:Ljava/lang/Object;

    .line 8
    iput p2, p0, La/b;->h:I

    .line 9
    iput-object p3, p0, La/b;->j:Ljava/lang/Object;

    return-void

    .line 10
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "initCallbacks cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final run()V
    .locals 11

    iget v0, p0, La/b;->e:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object v3, p0, La/b;->j:Ljava/lang/Object;

    iget v4, p0, La/b;->h:I

    iget-object v5, p0, La/b;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_8

    :pswitch_0
    check-cast v3, Landroidx/recyclerview/widget/n0;

    iget-object v0, v3, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v6, v3, Landroidx/recyclerview/widget/n0;->m:Landroidx/recyclerview/widget/l0;

    const-string v7, "ItemTouchHelper"

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_4

    move-object v0, v5

    check-cast v0, Landroidx/recyclerview/widget/k0;

    iget-boolean v8, v0, Landroidx/recyclerview/widget/k0;->q:Z

    if-nez v8, :cond_4

    iget-object v8, v0, Landroidx/recyclerview/widget/k0;->k:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v8}, Landroidx/recyclerview/widget/t2;->getAbsoluteAdapterPosition()I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "postDispatchSwipe$run: mRecyclerView = "

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v3, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, ", isAttachedToWindow = "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v3, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/RecyclerView;->isAttachedToWindow()Z

    move-result v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, ", !anim.mOverridden = "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, v0, Landroidx/recyclerview/widget/k0;->q:Z

    xor-int/2addr v0, v2

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", anim.mViewHolder.getAdapterPosition() = "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Landroidx/recyclerview/widget/t2;->getAdapterPosition()I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, v3, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getItemAnimator()Landroidx/recyclerview/widget/t1;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/t1;->j()Z

    move-result v0

    if-nez v0, :cond_3

    :cond_0
    iget-object v0, v3, Landroidx/recyclerview/widget/n0;->p:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    move v9, v1

    :goto_0
    if-ge v9, v5, :cond_2

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroidx/recyclerview/widget/k0;

    iget-boolean v10, v10, Landroidx/recyclerview/widget/k0;->r:Z

    if-nez v10, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_2
    move v2, v1

    :goto_1
    if-nez v2, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "postDispatchSwipe$run: mCallback.onSwiped anim.mViewHolder = "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", anim.mViewHolder.itemView = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v8, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " swipeDir="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v6, v8}, Landroidx/recyclerview/widget/l0;->k(Landroidx/recyclerview/widget/t2;)V

    invoke-virtual {v3, v8, v1}, Landroidx/recyclerview/widget/n0;->n(Landroidx/recyclerview/widget/t2;Z)V

    goto :goto_2

    :cond_3
    iget-object v0, v3, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Failed to call mCallback.onSwiped()!, call seslOnSwipeFailed, flag = 0x"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast v5, Landroidx/recyclerview/widget/k0;

    iget-object v0, v5, Landroidx/recyclerview/widget/k0;->k:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/t2;->getFlags()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, v5, Landroidx/recyclerview/widget/k0;->k:Landroidx/recyclerview/widget/t2;

    invoke-virtual {v3, p0, v1}, Landroidx/recyclerview/widget/n0;->n(Landroidx/recyclerview/widget/t2;Z)V

    :goto_2
    return-void

    :pswitch_1
    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result p0

    if-eq v4, v2, :cond_5

    :goto_3
    if-ge v1, p0, :cond_6

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/emoji2/text/h;

    invoke-virtual {v0}, Landroidx/emoji2/text/h;->a()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_5
    :goto_4
    if-ge v1, p0, :cond_6

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/emoji2/text/h;

    invoke-virtual {v0}, Landroidx/emoji2/text/h;->b()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_6
    return-void

    :pswitch_2
    check-cast v5, Lf/u0;

    iget-object p0, v5, Lf/u0;->h:Ljava/lang/Object;

    check-cast p0, Lgi/k;

    if-eqz p0, :cond_7

    invoke-virtual {p0, v4}, Lgi/k;->J(I)V

    :cond_7
    return-void

    :pswitch_3
    check-cast v5, [Ljava/lang/String;

    array-length p0, v5

    new-array p0, p0, [I

    check-cast v3, Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    array-length v6, v5

    :goto_5
    if-ge v1, v6, :cond_8

    aget-object v7, v5, v1

    invoke-virtual {v0, v7, v2}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    aput v7, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_8
    check-cast v3, Ln0/d;

    invoke-interface {v3, v4, v5, p0}, Ln0/d;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    return-void

    :pswitch_4
    check-cast v3, Landroidx/activity/f;

    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    const-string v0, "androidx.activity.result.contract.action.INTENT_SENDER_REQUEST"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    check-cast v5, Landroid/content/IntentSender$SendIntentException;

    const-string v0, "androidx.activity.result.contract.extra.SEND_INTENT_EXCEPTION"

    invoke-virtual {p0, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {v3, v4, v1, p0}, Landroidx/activity/result/h;->a(IILandroid/content/Intent;)Z

    return-void

    :pswitch_5
    check-cast v3, Landroidx/activity/f;

    check-cast v5, Lj4/c;

    iget-object p0, v5, Lj4/c;->h:Ljava/lang/Object;

    iget-object v0, v3, Landroidx/activity/result/h;->b:Ljava/util/HashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_9

    goto :goto_7

    :cond_9
    iget-object v1, v3, Landroidx/activity/result/h;->f:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/activity/result/f;

    if-eqz v1, :cond_b

    iget-object v1, v1, Landroidx/activity/result/f;->a:Landroidx/activity/result/b;

    if-nez v1, :cond_a

    goto :goto_6

    :cond_a
    iget-object v2, v3, Landroidx/activity/result/h;->e:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {v1, p0}, Landroidx/activity/result/b;->b(Ljava/lang/Object;)V

    goto :goto_7

    :cond_b
    :goto_6
    iget-object v1, v3, Landroidx/activity/result/h;->h:Landroid/os/Bundle;

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    iget-object v1, v3, Landroidx/activity/result/h;->g:Ljava/util/HashMap;

    invoke-virtual {v1, v0, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    :goto_7
    return-void

    :pswitch_6
    check-cast v3, La/c;

    check-cast v5, Landroid/os/Bundle;

    invoke-virtual {v3, v4, v5}, La/c;->a(ILandroid/os/Bundle;)V

    return-void

    :goto_8
    check-cast v3, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    check-cast v5, Landroid/view/View;

    invoke-virtual {v3, v5, v4, v1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->G(Landroid/view/View;IZ)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
