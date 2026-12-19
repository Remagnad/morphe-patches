.class public final Ls8/c;
.super Lcom/android/wm/shell/pip/f;
.source "SourceFile"


# instance fields
.field public final synthetic e:Ls8/d;


# direct methods
.method public constructor <init>(Ls8/d;)V
    .locals 0

    iput-object p1, p0, Ls8/c;->e:Ls8/d;

    invoke-direct {p0}, Lcom/android/wm/shell/pip/f;-><init>()V

    return-void
.end method


# virtual methods
.method public final onExpandPip()V
    .locals 1

    iget-object p0, p0, Ls8/c;->e:Ls8/d;

    iget-object p0, p0, Ls8/d;->k:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wm/shell/pip/g;

    invoke-interface {v0}, Lcom/android/wm/shell/pip/g;->onExpandPip()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final onPipAnimationStarted()V
    .locals 1

    iget-object p0, p0, Ls8/c;->e:Ls8/d;

    iget-object p0, p0, Ls8/d;->k:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wm/shell/pip/g;

    invoke-interface {v0}, Lcom/android/wm/shell/pip/g;->onPipAnimationStarted()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final onPipResourceDimensionsChanged(II)V
    .locals 1

    iget-object p0, p0, Ls8/c;->e:Ls8/d;

    iget-object p0, p0, Ls8/d;->k:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wm/shell/pip/g;

    invoke-interface {v0, p1, p2}, Lcom/android/wm/shell/pip/g;->onPipResourceDimensionsChanged(II)V

    goto :goto_0

    :cond_0
    return-void
.end method
