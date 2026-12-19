.class public final Lc6/f;
.super Lb6/d;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final e:Landroid/os/Handler;

.field public h:Lc6/b;

.field public i:Landroid/view/WindowManager;

.field public j:I

.field public k:Landroid/view/Window;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lb6/d;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lc6/f;->e:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final Y(Lc6/b;)V
    .locals 2

    iput-object p1, p0, Lc6/f;->h:Lc6/b;

    iget-object v0, p1, Lc6/b;->e:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    iput-object v0, p0, Lc6/f;->i:Landroid/view/WindowManager;

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iget-object p1, p1, Lc6/b;->e:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    neg-int v0, v0

    iput v0, p0, Lc6/f;->j:I

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    iput-object p1, p0, Lc6/f;->k:Landroid/view/Window;

    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .locals 9

    iget-object v0, p0, Lc6/f;->h:Lc6/b;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget v2, p1, Landroid/os/Message;->what:I

    const/4 v3, 0x2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-eq v2, v3, :cond_d

    const/4 v3, 0x3

    if-eq v2, v3, :cond_b

    const/4 v3, 0x5

    if-eq v2, v3, :cond_1

    return v6

    :cond_1
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Bundle;

    iget-object v0, v0, Lc6/b;->k:Lq0/c;

    const-string v3, "stateChanged"

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, p1, v3}, Lq0/c;->b(ILjava/lang/String;)V

    iget-object p0, p0, Lc6/f;->h:Lc6/b;

    iget-object p1, p0, Lc6/b;->h:Lc6/c;

    instance-of v0, p1, Lvb/b;

    const/4 v3, -0x1

    if-eqz v0, :cond_9

    check-cast p1, Lvb/b;

    const-string v0, "minus_one_thumbnail_image_960_540"

    invoke-virtual {v2, v0}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    const-string v7, "minus_one_product_name"

    invoke-virtual {v2, v7}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Icon;

    invoke-virtual {v2, v7}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Landroid/graphics/drawable/Icon;->getResId()I

    move-result v0

    goto :goto_0

    :cond_2
    move v0, v3

    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v8, p1, Lvb/b;->i:Lum/e;

    invoke-interface {v8, v7, v0}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    const-string v0, "overlay_animation_complete"

    invoke-virtual {v2, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget v0, p1, Lvb/b;->m:F

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "onGoogleOverlayTransitionComplete: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v0, p1, Lvb/b;->m:F

    cmpg-float v5, v0, v5

    if-nez v5, :cond_4

    move v5, v1

    goto :goto_1

    :cond_4
    move v5, v6

    :goto_1
    iget-object v7, p1, Lvb/b;->j:Lum/c;

    if-eqz v5, :cond_5

    invoke-virtual {p1}, Lvb/b;->b()V

    invoke-virtual {p1, v6}, Lvb/b;->a(Z)V

    if-eqz v7, :cond_7

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v7, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_5
    cmpg-float v0, v0, v4

    if-nez v0, :cond_6

    move v6, v1

    :cond_6
    if-eqz v6, :cond_7

    invoke-virtual {p1, v1}, Lvb/b;->a(Z)V

    if-eqz v7, :cond_7

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v7, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    :goto_2
    const-string v0, "google_overlay_icon"

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_8
    const-string v0, "initiate_overlay_switch"

    invoke-virtual {v2, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_9
    const-string p1, "service_status"

    invoke-virtual {v2, p1, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-eq p1, v3, :cond_a

    invoke-virtual {p0, p1}, Lc6/b;->h(I)V

    :cond_a
    return v1

    :cond_b
    iget-object v0, p0, Lc6/f;->k:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_c

    iget p1, p0, Lc6/f;->j:I

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit16 p1, p1, 0x200

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_3

    :cond_c
    iput v6, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 p1, p1, -0x201

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    :goto_3
    iget-object p1, p0, Lc6/f;->i:Landroid/view/WindowManager;

    iget-object p0, p0, Lc6/f;->k:Landroid/view/Window;

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-interface {p1, p0, v0}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return v1

    :cond_d
    iget v0, v0, Lc6/b;->r:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_13

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lc6/f;->h:Lc6/b;

    iget-object v0, v0, Lc6/b;->h:Lc6/c;

    check-cast v0, Lvb/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onOverlayMoveUpdated : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, v0, Lvb/b;->e:Lum/c;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v2, v3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmm/n;

    iget v2, v0, Lvb/b;->m:F

    cmpl-float v2, v2, v4

    if-ltz v2, :cond_e

    cmpg-float v2, p1, v4

    if-gez v2, :cond_e

    invoke-virtual {v0}, Lvb/b;->b()V

    :cond_e
    iget v2, v0, Lvb/b;->m:F

    cmpg-float v2, v2, v5

    if-nez v2, :cond_f

    move v6, v1

    :cond_f
    if-eqz v6, :cond_10

    cmpl-float v2, p1, v5

    if-lez v2, :cond_10

    invoke-virtual {v0, v1}, Lvb/b;->a(Z)V

    :cond_10
    iput p1, v0, Lvb/b;->m:F

    cmpg-float v0, p1, v5

    if-gtz v0, :cond_11

    iget-object p0, p0, Lc6/f;->h:Lc6/b;

    iget-object p0, p0, Lc6/b;->k:Lq0/c;

    const-string p1, "onScroll 0, overlay closed"

    invoke-virtual {p0, p1}, Lq0/c;->a(Ljava/lang/String;)V

    goto :goto_4

    :cond_11
    cmpl-float v0, p1, v4

    if-ltz v0, :cond_12

    iget-object p0, p0, Lc6/f;->h:Lc6/b;

    iget-object p0, p0, Lc6/b;->k:Lq0/c;

    const-string p1, "onScroll 1, overlay opened"

    invoke-virtual {p0, p1}, Lq0/c;->a(Ljava/lang/String;)V

    goto :goto_4

    :cond_12
    iget-object p0, p0, Lc6/f;->h:Lc6/b;

    iget-object p0, p0, Lc6/b;->k:Lq0/c;

    const-string v0, "onScroll"

    invoke-virtual {p0, v0, v1, p1}, Lq0/c;->d(Ljava/lang/String;IF)V

    :cond_13
    :goto_4
    return v1
.end method
