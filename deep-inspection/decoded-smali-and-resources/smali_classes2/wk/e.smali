.class public final Lwk/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lwk/f;


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Ljava/util/ArrayList;

.field public c:Z

.field public d:Lwk/b;

.field public e:Lcom/samsung/android/sdk/cover/ScoverManager;

.field public f:Ld1/a;

.field public g:Lwk/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lwk/e;->c:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lwk/e;->d:Lwk/b;

    iput-object v0, p0, Lwk/e;->e:Lcom/samsung/android/sdk/cover/ScoverManager;

    iput-object p1, p0, Lwk/e;->a:Landroid/content/Context;

    invoke-virtual {p0}, Lwk/e;->c()V

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 0

    iget-boolean p0, p0, Lwk/e;->c:Z

    return p0
.end method

.method public final b()V
    .locals 2

    iget-object v0, p0, Lwk/e;->d:Lwk/b;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lwk/e;->e:Lcom/samsung/android/sdk/cover/ScoverManager;

    if-eqz v1, :cond_0

    :try_start_0
    invoke-virtual {v1, v0}, Lcom/samsung/android/sdk/cover/ScoverManager;->unregisterListener(Lcom/samsung/android/sdk/cover/ScoverManager$CoverStateListener;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lwk/e;->d:Lwk/b;
    :try_end_0
    .catch Lmh/a; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "Edge.CocktailBarDeviceStateManager"

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public final c()V
    .locals 3

    iget-object v0, p0, Lwk/e;->d:Lwk/b;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lwk/b;

    invoke-direct {v0, p0}, Lwk/b;-><init>(Lwk/e;)V

    iput-object v0, p0, Lwk/e;->d:Lwk/b;

    iget-object v0, p0, Lwk/e;->e:Lcom/samsung/android/sdk/cover/ScoverManager;

    if-nez v0, :cond_1

    new-instance v0, Lcom/samsung/android/sdk/cover/ScoverManager;

    iget-object v1, p0, Lwk/e;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/samsung/android/sdk/cover/ScoverManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lwk/e;->e:Lcom/samsung/android/sdk/cover/ScoverManager;

    :cond_1
    :try_start_0
    iget-object v0, p0, Lwk/e;->e:Lcom/samsung/android/sdk/cover/ScoverManager;

    invoke-virtual {v0}, Lcom/samsung/android/sdk/cover/ScoverManager;->getCoverState()Lcom/samsung/android/sdk/cover/ScoverState;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/samsung/android/sdk/cover/ScoverState;->getSwitchState()Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lwk/e;->b:Ljava/util/ArrayList;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lwk/c;

    invoke-interface {v2, v0}, Lwk/c;->onCoverStateChanged(Z)V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lwk/e;->e:Lcom/samsung/android/sdk/cover/ScoverManager;

    iget-object p0, p0, Lwk/e;->d:Lwk/b;

    invoke-virtual {v0, p0}, Lcom/samsung/android/sdk/cover/ScoverManager;->registerListener(Lcom/samsung/android/sdk/cover/ScoverManager$CoverStateListener;)V
    :try_end_0
    .catch Lmh/a; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    const-string v0, "Edge.CocktailBarDeviceStateManager"

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    return-void
.end method
