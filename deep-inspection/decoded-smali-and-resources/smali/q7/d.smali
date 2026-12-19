.class public final Lq7/d;
.super Lq7/i;
.source "SourceFile"


# instance fields
.field public final synthetic j:Lq7/e;


# direct methods
.method public constructor <init>(Lq7/e;)V
    .locals 0

    iput-object p1, p0, Lq7/d;->j:Lq7/e;

    invoke-direct {p0}, Lq7/i;-><init>()V

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 2

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0}, Lq7/e;->c()Lq7/o0;

    move-result-object p0

    new-instance v0, Lq7/a0;

    move-object v1, p0

    check-cast v1, Lq7/i;

    invoke-virtual {v1}, Lq7/i;->entrySet()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Lq7/b;

    invoke-virtual {v1}, Lq7/b;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lq7/a0;-><init>(Lq7/v;Ljava/util/Iterator;)V

    return-object v0
.end method
