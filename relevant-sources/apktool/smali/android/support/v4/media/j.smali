.class public final Landroid/support/v4/media/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final h:Ljava/lang/Object;

.field public final i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Landroid/support/v4/media/j;->e:I

    iput-object p2, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    iput-object p3, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p3, p0, Landroid/support/v4/media/j;->e:I

    iput-object p1, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    iput-object p2, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    iget v0, p0, Landroid/support/v4/media/j;->e:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_9

    :pswitch_1
    iget-object v0, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    check-cast v0, Lfm/e;

    iget v1, v0, Lfm/e;->b:I

    iget-object p0, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    if-eqz v1, :cond_0

    iget-object v2, v0, Lfm/e;->c:Landroid/content/res/Resources;

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    iget-object v0, v0, Lfm/e;->a:Landroid/widget/ImageView;

    new-instance v2, Lfm/f;

    check-cast p0, Landroid/graphics/Bitmap;

    invoke-direct {v2, p0, v1}, Lfm/f;-><init>(Landroid/graphics/Bitmap;F)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lfm/e;->a:Landroid/widget/ImageView;

    check-cast p0, Landroid/graphics/Bitmap;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_0
    return-void

    :pswitch_2
    iget-object p0, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast p0, Lyl/b;

    invoke-interface {p0}, Lyl/b;->run()V

    invoke-interface {p0}, Lyl/b;->onFinish()I

    return-void

    :pswitch_3
    iget-object v0, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast v0, Lzh/a;

    invoke-static {v0}, Lzh/a;->b(Lzh/a;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "Edge.ImageLoader"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "run() image uri : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast v4, Lzh/a;

    invoke-virtual {v4}, Lzh/a;->h()Lik/f;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast v0, Lzh/a;

    invoke-virtual {v0}, Lzh/a;->h()Lik/f;

    move-result-object v0

    iget-object v3, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    check-cast v3, Lik/b;

    iget-object v3, v3, Lik/b;->b:Landroid/content/Context;

    invoke-interface {v0, v3}, Lik/f;->getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v3, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    check-cast v3, Lik/b;

    iget v4, v3, Lik/b;->e:I

    if-eqz v4, :cond_4

    iget v4, v3, Lik/b;->f:I

    if-eqz v4, :cond_4

    instance-of v4, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v4, :cond_1

    move-object v4, v0

    check-cast v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v4}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_3

    :cond_1
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v4

    if-lez v4, :cond_3

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    if-gtz v4, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v5

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    goto :goto_2

    :cond_3
    :goto_1
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    :goto_2
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v5}, Landroid/graphics/Canvas;->getWidth()I

    move-result v6

    invoke-virtual {v5}, Landroid/graphics/Canvas;->getHeight()I

    move-result v7

    invoke-virtual {v0, v2, v2, v6, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v0, v5}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    move-object v0, v4

    :goto_3
    iget v4, v3, Lik/b;->e:I

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    iget v5, v3, Lik/b;->e:I

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v4

    float-to-int v4, v6

    invoke-static {v0, v5, v4, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    iget v1, v3, Lik/b;->e:I

    iget v3, v3, Lik/b;->f:I

    invoke-static {v0, v2, v2, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    check-cast v1, Lik/b;

    iget v3, v1, Lik/b;->e:I

    iget v1, v1, Lik/b;->f:I

    invoke-static {v0, v2, v2, v3, v1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    check-cast v2, Lik/b;

    iget-object v2, v2, Lik/b;->c:Landroid/content/res/Resources;

    invoke-direct {v1, v2, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    move-object v0, v1

    :cond_4
    sget-object v1, Lik/e;->b:Lik/e;

    iget-object v2, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast v2, Lzh/a;

    invoke-virtual {v2}, Lzh/a;->h()Lik/f;

    move-result-object v2

    invoke-interface {v2}, Lik/f;->getUid()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "Edge.ImageLruCache"

    const-string v4, "MEMCHECK put entry : key = "

    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v3, v1, Lik/e;->a:Lik/d;

    monitor-enter v3

    :try_start_0
    iget-object v1, v1, Lik/e;->a:Lik/d;

    invoke-virtual {v1, v2, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v1, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    check-cast v1, Lik/b;

    iget-object v1, v1, Lik/b;->a:Landroid/os/Handler;

    new-instance v2, Landroid/support/v4/media/j;

    iget-object p0, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast p0, Lzh/a;

    const/16 v3, 0xa

    invoke-direct {v2, v0, p0, v3}, Landroid/support/v4/media/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_5
    const-string v0, "Edge.ImageLoader"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "run() canceled "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast p0, Lzh/a;

    invoke-virtual {p0}, Lzh/a;->h()Lik/f;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4
    return-void

    :pswitch_4
    iget-object v0, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    check-cast v0, Lzh/a;

    iget-object v1, v0, Lzh/a;->h:Ljava/lang/Object;

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    invoke-virtual {v0}, Lzh/a;->h()Lik/f;

    move-result-object v2

    if-eqz v1, :cond_6

    if-eqz v2, :cond_6

    invoke-static {v0}, Lzh/a;->b(Lzh/a;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object p0, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast p0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_6
    return-void

    :pswitch_5
    iget-object v0, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast v0, Lsj/f;

    iget-object v0, v0, Lsj/f;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_5

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v2, "word"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lsj/e;->a:Landroid/net/Uri;

    invoke-virtual {p0, v0, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    :goto_5
    return-void

    :pswitch_6
    iget-object p0, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    check-cast p0, Lie/u0;

    iget-object v0, p0, Lie/u0;->v:Lum/a;

    if-eqz v0, :cond_8

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_8
    iput-object v3, p0, Lie/u0;->v:Lum/a;

    return-void

    :pswitch_7
    iget-object v0, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast v0, Lxd/r0;

    iget-object v4, v0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    const-string v5, "navigationBarButtonsLayout"

    if-eqz v4, :cond_10

    iget-object p0, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    check-cast p0, Lud/a;

    iget-object v6, p0, Lud/a;->v:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    if-eqz v6, :cond_9

    iget-object v6, v6, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->K:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz v6, :cond_9

    invoke-interface {v6}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    if-ne v6, v1, :cond_9

    move v6, v1

    goto :goto_6

    :cond_9
    move v6, v2

    :goto_6
    invoke-virtual {v4, v6}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->e(Z)V

    iget-object v4, v0, Lxd/r0;->G:Lxd/d;

    const-string v6, "navigationBarContextualLayout"

    if-eqz v4, :cond_f

    iget-object p0, p0, Lud/a;->v:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    if-eqz p0, :cond_a

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->K:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz p0, :cond_a

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-ne p0, v1, :cond_a

    goto :goto_7

    :cond_a
    move v1, v2

    :goto_7
    iput-boolean v1, v4, Lxd/d;->B:Z

    iget-object p0, v0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz p0, :cond_e

    invoke-virtual {v0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->p:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->setDockedTaskbarValue(Z)V

    iget-object p0, v0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz p0, :cond_d

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->f()V

    iget-object p0, v0, Lxd/r0;->J:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->p()V

    iget-object p0, v0, Lxd/r0;->G:Lxd/d;

    if-eqz p0, :cond_b

    invoke-virtual {p0}, Lxd/d;->k()V

    iget-object p0, v0, Lxd/r0;->j:Lxd/m;

    invoke-virtual {p0}, Lxd/m;->b()V

    return-void

    :cond_b
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_c
    const-string p0, "navigationBarGesturesLayout"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_d
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_e
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_f
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_10
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :pswitch_8
    new-instance v0, Lf3/e0;

    iget-object v2, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CancellableContinuation;

    iget-object p0, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/Job;

    invoke-direct {v0, v2, p0, v3}, Lf3/e0;-><init>(Lkotlinx/coroutines/CancellableContinuation;Lkotlinx/coroutines/Job;Lkotlin/coroutines/Continuation;)V

    invoke-static {v3, v0, v1, v3}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_9
    iget-object v0, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/recyclerview/widget/e;

    iget-object v1, v0, Landroidx/recyclerview/widget/e;->k:Landroidx/recyclerview/widget/g;

    iget v2, v1, Landroidx/recyclerview/widget/g;->g:I

    iget v3, v0, Landroidx/recyclerview/widget/e;->i:I

    if-ne v2, v3, :cond_11

    iget-object v2, v0, Landroidx/recyclerview/widget/e;->h:Ljava/util/List;

    iget-object p0, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/recyclerview/widget/t;

    iget-object v0, v0, Landroidx/recyclerview/widget/e;->j:Ljava/lang/Runnable;

    iput-object v2, v1, Landroidx/recyclerview/widget/g;->e:Ljava/util/List;

    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    iget-object v2, v1, Landroidx/recyclerview/widget/g;->a:Landroidx/recyclerview/widget/x0;

    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/t;->a(Landroidx/recyclerview/widget/x0;)V

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/g;->a(Ljava/lang/Runnable;)V

    :cond_11
    return-void

    :pswitch_a
    :try_start_2
    sget-object v0, Ln0/h;->b:Ljava/lang/reflect/Method;
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    iget-object v3, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    iget-object p0, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    const/4 v4, 0x2

    if-eqz v0, :cond_12

    const/4 v5, 0x3

    :try_start_3
    new-array v5, v5, [Ljava/lang/Object;

    aput-object v3, v5, v2

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v2, v5, v1

    const-string v1, "AppCompat recreation"

    aput-object v1, v5, v4

    invoke-virtual {v0, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_12
    sget-object v0, Ln0/h;->c:Ljava/lang/reflect/Method;

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v2

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v2, v4, v1

    invoke-virtual {v0, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception p0

    const-string v0, "ActivityRecreator"

    const-string v1, "Exception while invoking performStopActivity"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_8

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/RuntimeException;

    if-ne v0, v1, :cond_14

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Unable to stop"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_8

    :cond_13
    throw p0

    :cond_14
    :goto_8
    return-void

    :pswitch_b
    iget-object v0, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/n;

    iget-object v1, v0, Landroidx/appcompat/widget/n;->i:Lk/l;

    if-eqz v1, :cond_15

    iget-object v4, v1, Lk/l;->e:Lk/j;

    if-eqz v4, :cond_15

    invoke-interface {v4, v1}, Lk/j;->k(Lk/l;)V

    :cond_15
    iget-object v1, v0, Landroidx/appcompat/widget/n;->n:Lk/b0;

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_16

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_16

    iget-object p0, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/appcompat/widget/i;

    invoke-virtual {p0, v2, v2}, Lk/x;->e(II)Z

    move-result v1

    if-eqz v1, :cond_16

    iput-object p0, v0, Landroidx/appcompat/widget/n;->y:Landroidx/appcompat/widget/i;

    :cond_16
    iput-object v3, v0, Landroidx/appcompat/widget/n;->A:Landroid/support/v4/media/j;

    return-void

    :pswitch_c
    sget-boolean v0, Landroid/support/v4/media/r;->b:Z

    iget-object v1, p0, Landroid/support/v4/media/j;->i:Ljava/lang/Object;

    if-nez v0, :cond_17

    check-cast v1, Landroid/support/v4/media/k;

    const-string p0, "onServiceDisconnected"

    invoke-virtual {v1, p0}, Landroid/support/v4/media/k;->a(Ljava/lang/String;)Z

    throw v3

    :cond_17
    iget-object p0, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast p0, Landroid/content/ComponentName;

    invoke-static {p0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    check-cast v1, Landroid/support/v4/media/k;

    iget-object p0, v1, Landroid/support/v4/media/k;->b:Ljava/lang/Object;

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v3

    :goto_9
    iget-object p0, p0, Landroid/support/v4/media/j;->h:Ljava/lang/Object;

    check-cast p0, Lfm/s;

    invoke-virtual {p0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    iget-object p0, p0, Lfm/s;->j:Lnn/x;

    if-eqz p0, :cond_18

    invoke-virtual {p0}, Lnn/x;->a()V

    :cond_18
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_0
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
