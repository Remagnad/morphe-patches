.class public final Lk3/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lk3/h;


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:[Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, "query"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 4
    invoke-direct {p0, p1, v0}, Lk3/a;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    const-string v0, "query"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lk3/a;->e:Ljava/lang/String;

    .line 3
    iput-object p2, p0, Lk3/a;->h:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final N()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lk3/a;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final U(Lf3/a0;)V
    .locals 0

    iget-object p0, p0, Lk3/a;->h:[Ljava/lang/Object;

    invoke-static {p1, p0}, Le2/b;->a(Lf3/a0;[Ljava/lang/Object;)V

    return-void
.end method
