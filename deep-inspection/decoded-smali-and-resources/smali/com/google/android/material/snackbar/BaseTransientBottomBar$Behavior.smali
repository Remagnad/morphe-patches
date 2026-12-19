.class public Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;
.super Lcom/google/android/material/behavior/SwipeDismissBehavior;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/material/behavior/SwipeDismissBehavior<",
        "Landroid/view/View;",
        ">;"
    }
.end annotation


# instance fields
.field public final i:Lr6/c;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/material/behavior/SwipeDismissBehavior;-><init>()V

    new-instance v0, Lr6/c;

    invoke-direct {v0, p0}, Lr6/c;-><init>(Lcom/google/android/material/behavior/SwipeDismissBehavior;)V

    iput-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;->i:Lr6/c;

    return-void
.end method


# virtual methods
.method public final h(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;->i:Lr6/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v2, :cond_0

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lx6/r;->b()Lx6/r;

    move-result-object v1

    iget-object v0, v0, Lr6/c;->h:Ljava/lang/Object;

    check-cast v0, Lx6/h;

    iget-object v3, v1, Lx6/r;->a:Ljava/lang/Object;

    monitor-enter v3

    :try_start_0
    invoke-virtual {v1, v0}, Lx6/r;->c(Lx6/h;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v1, Lx6/r;->c:Lx6/q;

    iget-boolean v2, v0, Lx6/q;->c:Z

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    iput-boolean v2, v0, Lx6/q;->c:Z

    invoke-virtual {v1, v0}, Lx6/r;->d(Lx6/q;)V

    :cond_1
    monitor-exit v3

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_2
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {p1, v1, p2, v3}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->p(ILandroid/view/View;I)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {}, Lx6/r;->b()Lx6/r;

    move-result-object v1

    iget-object v0, v0, Lr6/c;->h:Ljava/lang/Object;

    check-cast v0, Lx6/h;

    iget-object v3, v1, Lx6/r;->a:Ljava/lang/Object;

    monitor-enter v3

    :try_start_1
    invoke-virtual {v1, v0}, Lx6/r;->c(Lx6/h;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, v1, Lx6/r;->c:Lx6/q;

    iget-boolean v4, v0, Lx6/q;->c:Z

    if-nez v4, :cond_3

    iput-boolean v2, v0, Lx6/q;->c:Z

    iget-object v1, v1, Lx6/r;->b:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_3
    monitor-exit v3

    goto :goto_0

    :catchall_1
    move-exception p0

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0

    :cond_4
    :goto_0
    invoke-super {p0, p1, p2, p3}, Lcom/google/android/material/behavior/SwipeDismissBehavior;->h(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final t(Landroid/view/View;)Z
    .locals 0

    iget-object p0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;->i:Lr6/c;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of p0, p1, Lx6/l;

    return p0
.end method
