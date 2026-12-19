.class public final Lvb/a;
.super Lc6/b;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final w:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.google.android.googlequicksearchbox"

    const-string v2, "com.google.android.googlequicksearchbox.SearchWidgetProvider"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lvb/b;Lc6/a;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/app/Activity;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, p1, p2, p3, v0}, Lc6/b;-><init>(Landroid/app/Activity;Lvb/b;Lc6/a;Landroid/os/Looper;)V

    const-string p1, "DiscoverClient"

    iput-object p1, p0, Lvb/a;->w:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final d()V
    .locals 3

    :try_start_0
    invoke-super {p0}, Lc6/b;->d()V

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

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error while onStop : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final e()V
    .locals 3

    :try_start_0
    invoke-super {p0}, Lc6/b;->e()V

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

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error while onStop : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lvb/a;->w:Ljava/lang/String;

    return-object p0
.end method

.method public final k()V
    .locals 4

    :try_start_0
    iget-boolean v0, p0, Lc6/b;->q:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget v0, p0, Lc6/b;->p:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lc6/b;->p:I

    iget-object v1, p0, Lc6/b;->o:Lb6/c;

    if-eqz v1, :cond_2

    iget-object v2, p0, Lc6/b;->t:Landroid/view/WindowManager$LayoutParams;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_2

    :try_start_1
    sget v2, Lc6/b;->v:I

    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    check-cast v1, Lb6/a;

    invoke-virtual {v1}, Lb6/a;->Y()Landroid/os/Parcel;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v1, v0, v2}, Lb6/a;->Z(Landroid/os/Parcel;I)V

    goto :goto_0

    :cond_1
    check-cast v1, Lb6/a;

    invoke-virtual {v1, v0}, Lb6/a;->a0(I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :cond_2
    :goto_0
    :try_start_2
    const-string v0, "stateChanged "

    iget v1, p0, Lc6/b;->p:I

    iget-object v2, p0, Lc6/b;->j:Lq0/c;

    invoke-virtual {v2, v1, v0}, Lq0/c;->b(ILjava/lang/String;)V

    :goto_1
    sget-object v0, Lmm/n;->a:Lmm/n;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    invoke-static {v0}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object v0

    :goto_2
    invoke-static {v0}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error while onResume : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public final l()V
    .locals 3

    :try_start_0
    iget-boolean v0, p0, Lc6/b;->q:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lc6/b;->m:Lc6/d;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lc6/d;->i:Z

    invoke-virtual {p0}, Lc6/b;->g()V

    iget v0, p0, Lc6/b;->p:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lc6/b;->p:I

    iget-object v1, p0, Lc6/b;->o:Lb6/c;

    if-eqz v1, :cond_1

    iget-object v2, p0, Lc6/b;->t:Landroid/view/WindowManager$LayoutParams;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    :try_start_1
    check-cast v1, Lb6/a;

    invoke-virtual {v1, v0}, Lb6/a;->a0(I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :cond_1
    :try_start_2
    const-string v0, "stateChanged "

    iget v1, p0, Lc6/b;->p:I

    iget-object v2, p0, Lc6/b;->j:Lq0/c;

    invoke-virtual {v2, v1, v0}, Lq0/c;->b(ILjava/lang/String;)V

    :goto_0
    sget-object v0, Lmm/n;->a:Lmm/n;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-static {v0}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error while onStart : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    return-void
.end method
