.class public final Ljn/l0;
.super Ljn/d0;
.source "SourceFile"


# instance fields
.field public final synthetic c:I

.field public final d:Lhn/h;


# direct methods
.method public constructor <init>(Lgn/b;Lgn/b;I)V
    .locals 2

    iput p3, p0, Ljn/l0;->c:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p3, v1, :cond_0

    invoke-direct {p0, p1, p2}, Ljn/d0;-><init>(Lgn/b;Lgn/b;)V

    sget-object p3, Lhn/l;->c:Lhn/l;

    new-instance v1, Ljn/k0;

    invoke-direct {v1, p1, p2, v0}, Ljn/k0;-><init>(Lgn/b;Lgn/b;I)V

    new-array p1, v0, [Lhn/g;

    const-string p2, "kotlin.collections.Map.Entry"

    invoke-static {p2, p3, p1, v1}, Lzn/a;->f(Ljava/lang/String;Lhn/k;[Lhn/g;Lum/c;)Lhn/h;

    move-result-object p1

    iput-object p1, p0, Ljn/l0;->d:Lhn/h;

    return-void

    :cond_0
    invoke-direct {p0, p1, p2}, Ljn/d0;-><init>(Lgn/b;Lgn/b;)V

    new-instance p3, Ljn/k0;

    invoke-direct {p3, p1, p2, v1}, Ljn/k0;-><init>(Lgn/b;Lgn/b;I)V

    new-array p1, v0, [Lhn/g;

    const-string p2, "kotlin.Pair"

    invoke-static {p2, p1, p3}, Lzn/a;->e(Ljava/lang/String;[Lhn/g;Lum/c;)Lhn/h;

    move-result-object p1

    iput-object p1, p0, Ljn/l0;->d:Lhn/h;

    return-void
.end method


# virtual methods
.method public final getDescriptor()Lhn/g;
    .locals 0

    iget-object p0, p0, Ljn/l0;->d:Lhn/h;

    return-object p0
.end method
