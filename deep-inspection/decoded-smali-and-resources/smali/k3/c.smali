.class public final Lk3/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Ljava/lang/String;

.field public c:Lf3/i0;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk3/c;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final a()Lk3/d;
    .locals 3

    iget-object v0, p0, Lk3/c;->c:Lf3/i0;

    if-eqz v0, :cond_0

    new-instance v1, Lk3/d;

    iget-object v2, p0, Lk3/c;->a:Landroid/content/Context;

    iget-object p0, p0, Lk3/c;->b:Ljava/lang/String;

    invoke-direct {v1, v2, p0, v0}, Lk3/d;-><init>(Landroid/content/Context;Ljava/lang/String;Lf3/i0;)V

    return-object v1

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Must set a callback to create the configuration."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
