.class public abstract Lpa/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:I

.field public final c:I

.field public final d:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpa/c;->a:Landroid/content/Context;

    const p1, 0x7f09009a

    invoke-virtual {p0, p1, p2}, Lpa/c;->j(II)I

    move-result p1

    iput p1, p0, Lpa/c;->b:I

    const p1, 0x7f09009c

    invoke-virtual {p0, p1, p2}, Lpa/c;->j(II)I

    move-result p1

    iput p1, p0, Lpa/c;->c:I

    const p1, 0x7f090099

    invoke-virtual {p0, p1, p2}, Lpa/c;->j(II)I

    move-result p1

    iput p1, p0, Lpa/c;->d:I

    return-void
.end method


# virtual methods
.method public abstract a()I
.end method

.method public abstract b()I
.end method

.method public c()I
    .locals 0

    iget p0, p0, Lpa/c;->b:I

    return p0
.end method

.method public d()I
    .locals 0

    iget p0, p0, Lpa/c;->c:I

    return p0
.end method

.method public abstract e()I
.end method

.method public abstract f()I
.end method

.method public abstract g()I
.end method

.method public abstract h()I
.end method

.method public abstract i()I
.end method

.method public final j(II)I
    .locals 1

    iget-object p0, p0, Lpa/c;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method
