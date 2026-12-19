.class public final Ld2/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lk2/f;

.field public final b:Li2/d;

.field public final c:Lmm/j;

.field public final d:Lmm/j;

.field public final e:Lmm/j;

.field public final f:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lk2/f;

    invoke-direct {v0, p1}, Lk2/f;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ld2/b;->a:Lk2/f;

    new-instance v0, Li2/d;

    invoke-direct {v0, p1}, Li2/d;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ld2/b;->b:Li2/d;

    new-instance p1, Ld2/a;

    const/4 v0, 0x1

    invoke-direct {p1, p0, v0}, Ld2/a;-><init>(Ld2/b;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Ld2/b;->c:Lmm/j;

    sget-object p1, Lq/a;->A:Lq/a;

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Ld2/b;->d:Lmm/j;

    new-instance p1, Ld2/a;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Ld2/a;-><init>(Ld2/b;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Ld2/b;->e:Lmm/j;

    new-instance p1, Ld2/a;

    const/4 v0, 0x2

    invoke-direct {p1, p0, v0}, Ld2/a;-><init>(Ld2/b;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Ld2/b;->f:Lmm/j;

    return-void
.end method


# virtual methods
.method public final a()Lq2/b;
    .locals 0

    iget-object p0, p0, Ld2/b;->f:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lq2/b;

    return-object p0
.end method
