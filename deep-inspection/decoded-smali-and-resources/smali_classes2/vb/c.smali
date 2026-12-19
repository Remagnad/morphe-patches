.class public final Lvb/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lvb/d;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lvb/a;

.field public final i:Lcom/honeyspace/ui/common/SPayHandler;

.field public final j:Ljava/lang/String;

.field public k:Z

.field public final l:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lvb/a;Lcom/honeyspace/ui/common/SPayHandler;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "discoverClient"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sPayHandler"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvb/c;->e:Landroid/content/Context;

    iput-object p2, p0, Lvb/c;->h:Lvb/a;

    iput-object p3, p0, Lvb/c;->i:Lcom/honeyspace/ui/common/SPayHandler;

    const-string p1, "DiscoverPageMover"

    iput-object p1, p0, Lvb/c;->j:Ljava/lang/String;

    new-instance p1, Lr9/b;

    const/16 p2, 0x15

    invoke-direct {p1, p2, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lvb/c;->l:Lmm/j;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/MotionEvent;I)Z
    .locals 5

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x3

    iget-object v1, p0, Lvb/c;->h:Lvb/a;

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq p1, v4, :cond_4

    if-eq p1, v3, :cond_0

    if-eq p1, v0, :cond_4

    goto :goto_2

    :cond_0
    if-lez p2, :cond_1

    int-to-float p1, p2

    iget-object p0, p0, Lvb/c;->e:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p0, p0

    div-float/2addr p1, p0

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iget-object p0, v1, Lc6/b;->j:Lq0/c;

    const-string p2, "updateMove"

    invoke-virtual {p0, p2, v4, p1}, Lq0/c;->d(Ljava/lang/String;IF)V

    iget-object p0, v1, Lc6/b;->o:Lb6/c;

    if-eqz p0, :cond_2

    move v2, v4

    :cond_2
    if-eqz v2, :cond_3

    :try_start_0
    check-cast p0, Lb6/a;

    invoke-virtual {p0}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->writeFloat(F)V

    invoke-virtual {p0, p2, v3}, Lb6/a;->Z(Landroid/os/Parcel;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return v4

    :cond_4
    iget-object p1, v1, Lc6/b;->j:Lq0/c;

    const-string p2, "endMove"

    invoke-virtual {p1, p2}, Lq0/c;->a(Ljava/lang/String;)V

    iget-object p1, v1, Lc6/b;->o:Lb6/c;

    if-eqz p1, :cond_5

    goto :goto_1

    :cond_5
    move v4, v2

    :goto_1
    if-eqz v4, :cond_6

    :try_start_1
    check-cast p1, Lb6/a;

    invoke-virtual {p1}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Lb6/a;->Z(Landroid/os/Parcel;I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_6
    const/4 p1, 0x0

    iget-object p0, p0, Lvb/c;->i:Lcom/honeyspace/ui/common/SPayHandler;

    invoke-static {p0, v2, v2, v3, p1}, Lcom/honeyspace/ui/common/SPayHandler;->updateSpayHandler$default(Lcom/honeyspace/ui/common/SPayHandler;ZZILjava/lang/Object;)V

    :goto_2
    return v2
.end method

.method public final b()V
    .locals 2

    iget-boolean v0, p0, Lvb/c;->k:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lc6/a;

    invoke-direct {v0}, Lc6/a;-><init>()V

    iget-object v1, p0, Lvb/c;->h:Lvb/a;

    invoke-virtual {v1, v0}, Lc6/b;->i(Lc6/a;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lvb/c;->k:Z

    :goto_0
    return-void
.end method

.method public final c()V
    .locals 8

    iget-boolean v0, p0, Lvb/c;->k:Z

    iget-object v1, p0, Lvb/c;->h:Lvb/a;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lc6/a;

    invoke-direct {v0, v2}, Lc6/a;-><init>(I)V

    invoke-virtual {v1, v0}, Lc6/b;->i(Lc6/a;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lvb/c;->k:Z

    :goto_0
    sget v0, Lc6/b;->v:I

    iget-object v3, v1, Lc6/b;->j:Lq0/c;

    const/16 v4, 0xa

    const/16 v5, 0x12c

    if-ge v0, v4, :cond_1

    const-string v0, "showOverlay"

    invoke-virtual {v3, v5, v0}, Lq0/c;->b(ILjava/lang/String;)V

    iget-object v0, v1, Lc6/b;->o:Lb6/c;

    if-eqz v0, :cond_1

    :try_start_0
    check-cast v0, Lb6/a;

    invoke-virtual {v0}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object v4

    const/16 v6, 0x4b1

    invoke-virtual {v4, v6}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v6, 0x9

    invoke-virtual {v0, v4, v6}, Lb6/a;->Z(Landroid/os/Parcel;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    const/4 v0, 0x3

    invoke-static {v0}, Landroid/support/v4/media/e;->E(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0xf

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v6, "showOverlay: "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, Lq0/c;->b(ILjava/lang/String;)V

    iget-object v3, v1, Lc6/b;->o:Lb6/c;

    if-eqz v3, :cond_2

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    invoke-static {v0}, Landroid/support/v4/media/e;->d(I)I

    move-result v0

    const-string v4, "overlay_animation_type"

    invoke-virtual {v3, v4, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "overlay_animation_duration"

    invoke-virtual {v3, v0, v5}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :try_start_1
    iget-object v0, v1, Lc6/b;->o:Lb6/c;

    check-cast v0, Lb6/a;

    invoke-virtual {v0}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {v1, v3}, Lq5/b;->a(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    const/16 v3, 0x12

    invoke-virtual {v0, v1, v3}, Lb6/a;->Z(Landroid/os/Parcel;I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    const-string v1, "DrawerOverlayClient"

    const-string v3, "Unable to show overlay"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_1
    const/4 v0, 0x0

    iget-object p0, p0, Lvb/c;->i:Lcom/honeyspace/ui/common/SPayHandler;

    const/4 v1, 0x2

    invoke-static {p0, v2, v2, v1, v0}, Lcom/honeyspace/ui/common/SPayHandler;->updateSpayHandler$default(Lcom/honeyspace/ui/common/SPayHandler;ZZILjava/lang/Object;)V

    return-void
.end method

.method public final configurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    const-string p0, "config"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final d()V
    .locals 0

    return-void
.end method

.method public final e(Z)V
    .locals 3

    iget-boolean v0, p0, Lvb/c;->k:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lvb/c;->h:Lvb/a;

    iget-object v0, p0, Lc6/b;->j:Lq0/c;

    const-string v1, "endMove"

    invoke-virtual {v0, v1}, Lq0/c;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lc6/b;->o:Lb6/c;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-eqz v1, :cond_2

    :try_start_0
    check-cast v0, Lb6/a;

    invoke-virtual {v0}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lb6/a;->Z(Landroid/os/Parcel;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    if-eqz p1, :cond_3

    const/4 v2, 0x2

    :cond_3
    invoke-virtual {p0, v2}, Lc6/b;->b(I)V

    return-void
.end method

.method public final f()V
    .locals 3

    iget-object p0, p0, Lvb/c;->h:Lvb/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    iget-object v0, p0, Lc6/b;->j:Lq0/c;

    const-string v1, "reattachOverlay"

    invoke-virtual {v0, v1}, Lq0/c;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lc6/b;->t:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_0

    sget v0, Lc6/b;->v:I

    const/4 v1, 0x7

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lc6/b;->f()V

    :cond_0
    sget-object v0, Lmm/n;->a:Lmm/n;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error while reattachOverlay : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final g()V
    .locals 11

    iget-boolean v0, p0, Lvb/c;->k:Z

    iget-object v1, p0, Lvb/c;->h:Lvb/a;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lc6/a;

    invoke-direct {v0, v2}, Lc6/a;-><init>(I)V

    invoke-virtual {v1, v0}, Lc6/b;->i(Lc6/a;)V

    iput-boolean v3, p0, Lvb/c;->k:Z

    :goto_0
    iget-object v0, v1, Lc6/b;->j:Lq0/c;

    const-string v4, "startMove"

    invoke-virtual {v0, v4}, Lq0/c;->a(Ljava/lang/String;)V

    iget-object v0, v1, Lc6/b;->o:Lb6/c;

    if-eqz v0, :cond_1

    move v2, v3

    :cond_1
    if-eqz v2, :cond_2

    :try_start_0
    check-cast v0, Lb6/a;

    invoke-virtual {v0}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Lb6/a;->Z(Landroid/os/Parcel;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    iget-object v0, p0, Lvb/c;->l:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/common/log/SALogging;

    iget-object v2, p0, Lvb/c;->e:Landroid/content/Context;

    const-string v3, "101"

    const-string v4, "1062"

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x38

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lvb/c;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final onAttachedToWindow()V
    .locals 3

    iget-object p0, p0, Lvb/c;->h:Lvb/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    iget-boolean v0, p0, Lc6/b;->q:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lc6/b;->j:Lq0/c;

    const-string v1, "attachedToWindow"

    invoke-virtual {v0, v1}, Lq0/c;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lc6/b;->e:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Lc6/b;->c(Landroid/view/WindowManager$LayoutParams;)V

    :goto_0
    sget-object v0, Lmm/n;->a:Lmm/n;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-static {v0}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error while onAttachToWindow : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final onDestroy()V
    .locals 0

    iget-object p0, p0, Lvb/c;->h:Lvb/a;

    invoke-virtual {p0}, Lvb/a;->d()V

    return-void
.end method
