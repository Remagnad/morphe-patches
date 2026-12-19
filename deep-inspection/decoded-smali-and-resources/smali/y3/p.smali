.class public final Ly3/p;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ly3/s;

.field public b:Ly3/q;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ly3/s;->d:Ly3/s;

    iput-object v0, p0, Ly3/p;->a:Ly3/s;

    sget-object v0, Ly3/q;->b:Ly3/q;

    iput-object v0, p0, Ly3/p;->b:Ly3/q;

    return-void
.end method


# virtual methods
.method public final a()Ly3/t;
    .locals 2

    new-instance v0, Ly3/t;

    iget-object v1, p0, Ly3/p;->a:Ly3/s;

    iget-object p0, p0, Ly3/p;->b:Ly3/q;

    invoke-direct {v0, v1, p0}, Ly3/t;-><init>(Ly3/s;Ly3/q;)V

    return-object v0
.end method

.method public final b(Ly3/q;)V
    .locals 0

    iput-object p1, p0, Ly3/p;->b:Ly3/q;

    return-void
.end method

.method public final c(Ly3/s;)V
    .locals 1

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Ly3/p;->a:Ly3/s;

    return-void
.end method
