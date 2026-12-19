.class public final Lh6/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final e:Landroid/view/View;

.field public final h:Z

.field public final synthetic i:Lcom/google/android/material/behavior/SwipeDismissBehavior;


# direct methods
.method public constructor <init>(Lcom/google/android/material/behavior/SwipeDismissBehavior;Landroid/view/View;Z)V
    .locals 0

    iput-object p1, p0, Lh6/b;->i:Lcom/google/android/material/behavior/SwipeDismissBehavior;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lh6/b;->e:Landroid/view/View;

    iput-boolean p3, p0, Lh6/b;->h:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lh6/b;->i:Lcom/google/android/material/behavior/SwipeDismissBehavior;

    iget-object v1, v0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->a:Landroidx/customview/widget/g;

    iget-object v2, p0, Lh6/b;->e:Landroid/view/View;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroidx/customview/widget/g;->h()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v2, p0}, Ly0/k0;->m(Landroid/view/View;Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    iget-boolean p0, p0, Lh6/b;->h:Z

    if-eqz p0, :cond_1

    iget-object p0, v0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->b:Lw6/f;

    if-eqz p0, :cond_1

    invoke-virtual {p0, v2}, Lw6/f;->f(Landroid/view/View;)V

    :cond_1
    :goto_0
    return-void
.end method
