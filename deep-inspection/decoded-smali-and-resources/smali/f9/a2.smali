.class public final Lf9/a2;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/support/v4/media/q;

.field public final b:Landroid/os/Binder;

.field public c:Ljava/lang/ref/WeakReference;

.field public final synthetic d:Lf9/b2;


# direct methods
.method public constructor <init>(Lf9/b2;)V
    .locals 0

    iput-object p1, p0, Lf9/a2;->d:Lf9/b2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Landroid/os/Binder;

    invoke-direct {p1}, Landroid/os/Binder;-><init>()V

    iput-object p1, p0, Lf9/a2;->b:Landroid/os/Binder;

    new-instance p1, Landroid/support/v4/media/q;

    invoke-direct {p1, p0}, Landroid/support/v4/media/q;-><init>(Lf9/a2;)V

    iput-object p1, p0, Lf9/a2;->a:Landroid/support/v4/media/q;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/util/List;)V
    .locals 2

    const-string v0, "parentId"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "children"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lf9/a2;->d:Lf9/b2;

    iget-object v0, p0, Lf9/b2;->d:Ljava/lang/String;

    const-string v1, "onChildrenLoaded()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0, p1, p2}, Lf9/b2;->a(Lf9/b2;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public final b(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "parentId"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "children"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "options"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p3, p0, Lf9/a2;->d:Lf9/b2;

    iget-object p3, p3, Lf9/b2;->d:Ljava/lang/String;

    const-string v0, "onChildrenLoaded2()"

    invoke-static {p3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, p1, p2}, Lf9/a2;->a(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public final c(Ljava/lang/String;)V
    .locals 2

    const-string v0, "parentId"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lf9/a2;->d:Lf9/b2;

    iget-object v0, p0, Lf9/b2;->d:Ljava/lang/String;

    const-string v1, "onError()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lnm/o;->e:Lnm/o;

    invoke-static {p0, p1, v0}, Lf9/b2;->a(Lf9/b2;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method
