.class public final Landroid/support/v4/media/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final h:Ljava/lang/Object;

.field public final i:Ljava/lang/Object;

.field public final j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p3, p0, Landroid/support/v4/media/i;->e:I

    iput-object p1, p0, Landroid/support/v4/media/i;->j:Ljava/lang/Object;

    iput-object p2, p0, Landroid/support/v4/media/i;->h:Ljava/lang/Object;

    iput-object p4, p0, Landroid/support/v4/media/i;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget v0, p0, Landroid/support/v4/media/i;->e:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    iget-object v3, p0, Landroid/support/v4/media/i;->j:Ljava/lang/Object;

    iget-object v4, p0, Landroid/support/v4/media/i;->h:Ljava/lang/Object;

    iget-object v5, p0, Landroid/support/v4/media/i;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    check-cast v5, Landroid/view/View;

    if-eqz v5, :cond_1

    check-cast v3, Lf6/g;

    iget-object v0, v3, Lf6/g;->d:Landroid/widget/OverScroller;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast v4, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iget-object v0, v3, Lf6/g;->d:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v0

    invoke-virtual {v3, v4, v5, v0}, Lf6/g;->y(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V

    invoke-static {v5, p0}, Ly0/k0;->m(Landroid/view/View;Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    check-cast v3, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;

    check-cast v5, Lcom/google/android/material/appbar/AppBarLayout;

    iget-object p0, v3, Lf6/g;->d:Landroid/widget/OverScroller;

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/OverScroller;->forceFinished(Z)V

    :cond_1
    :goto_0
    return-void

    :pswitch_1
    check-cast v4, Landroidx/fragment/app/l;

    invoke-virtual {v4}, Landroidx/fragment/app/k;->a()V

    invoke-static {v1}, Landroidx/fragment/app/x0;->I(I)Z

    move-result p0

    if-eqz p0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Transition for operation "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast v5, Landroidx/fragment/app/u1;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "has completed"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "FragmentManager"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void

    :pswitch_2
    check-cast v4, Ljava/util/List;

    check-cast v5, Landroidx/fragment/app/u1;

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-interface {v4, v5}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    check-cast v3, Landroidx/fragment/app/m;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5}, Landroidx/fragment/app/m;->j(Landroidx/fragment/app/u1;)V

    :cond_3
    return-void

    :pswitch_3
    :try_start_0
    check-cast v4, Ljava/util/concurrent/Callable;

    invoke-interface {v4}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    check-cast v5, Lx0/a;

    check-cast v3, Landroid/os/Handler;

    new-instance v0, Landroid/support/v4/media/i;

    invoke-direct {v0, p0, v5, v1, v2}, Landroid/support/v4/media/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :pswitch_4
    check-cast v4, Lx0/a;

    invoke-interface {v4, v5}, Lx0/a;->accept(Ljava/lang/Object;)V

    return-void

    :pswitch_5
    check-cast v4, Lf/u0;

    check-cast v5, Landroid/graphics/Typeface;

    iget-object p0, v4, Lf/u0;->h:Ljava/lang/Object;

    check-cast p0, Lgi/k;

    if-eqz p0, :cond_4

    invoke-virtual {p0, v5}, Lgi/k;->K(Landroid/graphics/Typeface;)V

    :cond_4
    return-void

    :pswitch_6
    sget-boolean p0, Landroid/support/v4/media/r;->b:Z

    if-nez p0, :cond_5

    check-cast v3, Landroid/support/v4/media/k;

    const-string p0, "onServiceConnected"

    invoke-virtual {v3, p0}, Landroid/support/v4/media/k;->a(Ljava/lang/String;)Z

    throw v2

    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "MediaServiceConnection.onServiceConnected name="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast v4, Landroid/content/ComponentName;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " binder="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    check-cast v5, Landroid/os/IBinder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "MediaBrowserCompat"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    check-cast v3, Landroid/support/v4/media/k;

    iget-object p0, v3, Landroid/support/v4/media/k;->b:Ljava/lang/Object;

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v2

    :goto_1
    check-cast v3, Lg6/a;

    check-cast v4, Landroid/view/View;

    check-cast v5, Landroid/widget/FrameLayout;

    invoke-virtual {v3, v4, v5}, Lg6/a;->f(Landroid/view/View;Landroid/widget/FrameLayout;)V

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
