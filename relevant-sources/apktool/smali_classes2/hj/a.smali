.class public final Lhj/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx0/h;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:I

.field public final i:Z

.field public final j:Ljava/lang/String;

.field public final k:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;IZ)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhj/a;->e:Landroid/content/Context;

    iput p2, p0, Lhj/a;->h:I

    iput-boolean p3, p0, Lhj/a;->i:Z

    const-string p1, "AppsEdge.EmptyIconSupplier"

    iput-object p1, p0, Lhj/a;->j:Ljava/lang/String;

    new-instance p1, Lgf/a;

    const/16 p2, 0xd

    invoke-direct {p1, p2, p0}, Lgf/a;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lhj/a;->k:Lmm/j;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lhj/a;->k:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhj/a;->j:Ljava/lang/String;

    return-object p0
.end method
