.class public abstract Landroid/support/v4/media/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/support/v4/media/l;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/media/browse/MediaBrowser;

.field public final c:Landroid/os/Bundle;

.field public final d:Landroid/support/v4/media/b;

.field public final e:Landroidx/collection/b;

.field public f:I

.field public g:Landroid/support/v4/media/n;

.field public h:Landroid/os/Messenger;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/ComponentName;Lf9/b2;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/support/v4/media/b;

    invoke-direct {v0, p0}, Landroid/support/v4/media/b;-><init>(Landroid/support/v4/media/l;)V

    iput-object v0, p0, Landroid/support/v4/media/f;->d:Landroid/support/v4/media/b;

    new-instance v0, Landroidx/collection/b;

    invoke-direct {v0}, Landroidx/collection/b;-><init>()V

    iput-object v0, p0, Landroid/support/v4/media/f;->e:Landroidx/collection/b;

    iput-object p1, p0, Landroid/support/v4/media/f;->a:Landroid/content/Context;

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Landroid/support/v4/media/f;->c:Landroid/os/Bundle;

    const-string v1, "extra_client_version"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "extra_calling_pid"

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iput-object p0, p3, Landroid/support/v4/media/d;->b:Landroid/support/v4/media/f;

    new-instance v1, Landroid/media/browse/MediaBrowser;

    iget-object p3, p3, Landroid/support/v4/media/d;->a:Landroid/support/v4/media/c;

    invoke-direct {v1, p1, p2, p3, v0}, Landroid/media/browse/MediaBrowser;-><init>(Landroid/content/Context;Landroid/content/ComponentName;Landroid/media/browse/MediaBrowser$ConnectionCallback;Landroid/os/Bundle;)V

    iput-object v1, p0, Landroid/support/v4/media/f;->b:Landroid/media/browse/MediaBrowser;

    return-void
.end method


# virtual methods
.method public final a(Landroid/os/Messenger;Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)V
    .locals 2

    iget-object v0, p0, Landroid/support/v4/media/f;->h:Landroid/os/Messenger;

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Landroid/support/v4/media/f;->e:Landroidx/collection/b;

    invoke-virtual {p0, p2}, Landroidx/collection/k;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/support/v4/media/o;

    if-nez p0, :cond_2

    sget-boolean p0, Landroid/support/v4/media/r;->b:Z

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "onLoadChildren for id that isn\'t subscribed id="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "MediaBrowserCompat"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Landroid/support/v4/media/o;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_4

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    invoke-static {v0, p4}, Lk9/a;->e(Landroid/os/Bundle;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p0, p0, Landroid/support/v4/media/o;->a:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lf9/a2;

    goto :goto_1

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_4
    const/4 p0, 0x0

    :goto_1
    if-eqz p0, :cond_8

    if-nez p4, :cond_6

    if-nez p3, :cond_5

    invoke-virtual {p0, p2}, Lf9/a2;->c(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    invoke-virtual {p0, p2, p3}, Lf9/a2;->a(Ljava/lang/String;Ljava/util/List;)V

    goto :goto_2

    :cond_6
    if-nez p3, :cond_7

    const-string p1, "parentId"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lf9/a2;->d:Lf9/b2;

    iget-object p1, p1, Lf9/b2;->d:Ljava/lang/String;

    const-string p3, "onError2()"

    invoke-static {p1, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, p2}, Lf9/a2;->c(Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    invoke-virtual {p0, p2, p3, p4}, Lf9/a2;->b(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)V

    :cond_8
    :goto_2
    return-void
.end method
