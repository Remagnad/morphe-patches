.class public final Lbg/b;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lg0/e;Le0/d;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 5
    iget-object p0, p1, Lg0/e;->H:Lg0/d;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Le0/d;->n(Lg0/d;)I

    .line 6
    iget-object p0, p1, Lg0/e;->I:Lg0/d;

    invoke-static {p0}, Le0/d;->n(Lg0/d;)I

    .line 7
    iget-object p0, p1, Lg0/e;->J:Lg0/d;

    invoke-static {p0}, Le0/d;->n(Lg0/d;)I

    .line 8
    iget-object p0, p1, Lg0/e;->K:Lg0/d;

    invoke-static {p0}, Le0/d;->n(Lg0/d;)I

    .line 9
    iget-object p0, p1, Lg0/e;->L:Lg0/d;

    invoke-static {p0}, Le0/d;->n(Lg0/d;)I

    return-void
.end method

.method public constructor <init>(Lzf/b;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p0

    const-string p1, "newSingleThreadExecutor()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
