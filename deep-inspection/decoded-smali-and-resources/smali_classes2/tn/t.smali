.class public final Ltn/t;
.super Lon/a;
.source "SourceFile"


# instance fields
.field public final synthetic h:Ltn/r;


# direct methods
.method public varargs constructor <init>(Ltn/r;[Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Ltn/t;->h:Ltn/r;

    const-string p1, "OkHttp %s settings"

    invoke-direct {p0, p1, p2}, Lon/a;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget-object p0, p0, Ltn/t;->h:Ltn/r;

    iget-object p0, p0, Ltn/r;->j:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Ltn/u;

    iget-object v0, v0, Ltn/u;->h:Ltn/p;

    check-cast p0, Ltn/u;

    invoke-virtual {v0, p0}, Ltn/p;->a(Ltn/u;)V

    return-void
.end method
