.class public final Landroidx/activity/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/activity/a;


# instance fields
.field public final e:Landroidx/activity/k;

.field public final synthetic h:Landroidx/activity/p;


# direct methods
.method public constructor <init>(Landroidx/activity/p;Landroidx/activity/k;)V
    .locals 0

    iput-object p1, p0, Landroidx/activity/o;->h:Landroidx/activity/p;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Landroidx/activity/o;->e:Landroidx/activity/k;

    return-void
.end method


# virtual methods
.method public final cancel()V
    .locals 3

    iget-object v0, p0, Landroidx/activity/o;->h:Landroidx/activity/p;

    iget-object v1, v0, Landroidx/activity/p;->b:Ljava/util/ArrayDeque;

    iget-object v2, p0, Landroidx/activity/o;->e:Landroidx/activity/k;

    invoke-virtual {v1, v2}, Ljava/util/ArrayDeque;->remove(Ljava/lang/Object;)Z

    iget-object v1, v2, Landroidx/activity/k;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    iput-object p0, v2, Landroidx/activity/k;->c:Lx0/a;

    invoke-virtual {v0}, Landroidx/activity/p;->c()V

    return-void
.end method
