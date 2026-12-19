.class public final Lln/d;
.super Lln/e;
.source "SourceFile"


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 2

    const/4 v0, 0x1

    const-string v1, "message"

    if-eq p2, v0, :cond_0

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lln/e;-><init>(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lln/e;-><init>(Ljava/lang/String;)V

    return-void
.end method
