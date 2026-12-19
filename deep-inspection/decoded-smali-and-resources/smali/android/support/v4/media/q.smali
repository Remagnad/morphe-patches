.class public final Landroid/support/v4/media/q;
.super Landroid/support/v4/media/p;
.source "SourceFile"


# instance fields
.field public final synthetic b:Lf9/a2;


# direct methods
.method public constructor <init>(Lf9/a2;)V
    .locals 0

    iput-object p1, p0, Landroid/support/v4/media/q;->b:Lf9/a2;

    invoke-direct {p0, p1}, Landroid/support/v4/media/p;-><init>(Lf9/a2;)V

    return-void
.end method


# virtual methods
.method public final onChildrenLoaded(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)V
    .locals 0

    invoke-static {p3}, Lxn/s;->q(Landroid/os/Bundle;)V

    invoke-static {p2}, Landroid/support/v4/media/MediaBrowserCompat$MediaItem;->a(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p2

    iget-object p0, p0, Landroid/support/v4/media/q;->b:Lf9/a2;

    invoke-virtual {p0, p1, p2, p3}, Lf9/a2;->b(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)V

    return-void
.end method

.method public final onError(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 1

    invoke-static {p2}, Lxn/s;->q(Landroid/os/Bundle;)V

    iget-object p0, p0, Landroid/support/v4/media/q;->b:Lf9/a2;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "parentId"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "options"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Lf9/a2;->d:Lf9/b2;

    iget-object p2, p2, Lf9/b2;->d:Ljava/lang/String;

    const-string v0, "onError2()"

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, p1}, Lf9/a2;->c(Ljava/lang/String;)V

    return-void
.end method
