.class public final Lvb/f;
.super Lig/d;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:Ljava/lang/ref/WeakReference;

.field public final i:Ljava/lang/ref/WeakReference;


# direct methods
.method public constructor <init>(Lvb/g;Lvb/g;)V
    .locals 1

    const-string v0, "moveUpdate"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stateChange"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lig/d;-><init>()V

    const-string v0, "PageOverlayMover"

    iput-object v0, p0, Lvb/f;->e:Ljava/lang/String;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lvb/f;->h:Ljava/lang/ref/WeakReference;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lvb/f;->i:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lvb/f;->e:Ljava/lang/String;

    return-object p0
.end method
