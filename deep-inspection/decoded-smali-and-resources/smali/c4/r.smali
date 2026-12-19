.class public final Lc4/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ld4/a;
.implements Lc4/d;


# instance fields
.field public final a:La4/x;

.field public final b:Ld4/e;

.field public c:Lh4/k;


# direct methods
.method public constructor <init>(La4/x;Li4/b;Lh4/j;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/r;->a:La4/x;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p3, Lh4/j;->a:Lg4/e;

    invoke-interface {p1}, Lg4/e;->o()Ld4/e;

    move-result-object p1

    iput-object p1, p0, Lc4/r;->b:Ld4/e;

    invoke-virtual {p2, p1}, Li4/b;->g(Ld4/e;)V

    invoke-virtual {p1, p0}, Ld4/e;->a(Ld4/a;)V

    return-void
.end method

.method public static d(II)I
    .locals 2

    div-int v0, p0, p1

    xor-int v1, p0, p1

    if-gez v1, :cond_0

    mul-int v1, p1, v0

    if-eq v1, p0, :cond_0

    add-int/lit8 v0, v0, -0x1

    :cond_0
    mul-int/2addr v0, p1

    sub-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public final a()V
    .locals 0

    iget-object p0, p0, Lc4/r;->a:La4/x;

    invoke-virtual {p0}, La4/x;->invalidateSelf()V

    return-void
.end method

.method public final c(Ljava/util/List;Ljava/util/List;)V
    .locals 0

    return-void
.end method
