.class public final Ly3/l;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/util/List;

.field public final synthetic b:Ly3/m;


# direct methods
.method public constructor <init>(Ly3/m;)V
    .locals 0

    iput-object p1, p0, Ly3/l;->b:Ly3/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;)V
    .locals 0

    iput-object p1, p0, Ly3/l;->a:Ljava/util/List;

    iget-object p0, p0, Ly3/l;->b:Ly3/m;

    iget-object p0, p0, Ly3/m;->d:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method
