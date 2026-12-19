.class public final Laf/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:I

.field public final c:I

.field public final d:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IIZ)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laf/b;->a:Landroid/content/Context;

    if-eqz p4, :cond_0

    const p1, 0x7f0902e1

    invoke-virtual {p0, p1, p2}, Laf/b;->a(II)I

    move-result p1

    goto :goto_0

    :cond_0
    const p1, 0x7f0902e2

    invoke-virtual {p0, p1, p2}, Laf/b;->a(II)I

    move-result p1

    :goto_0
    iput p1, p0, Laf/b;->b:I

    const p1, 0x7f0902e0

    invoke-virtual {p0, p1, p3}, Laf/b;->a(II)I

    const p1, 0x7f0902e6

    invoke-virtual {p0, p1, p2}, Laf/b;->a(II)I

    move-result p1

    iput p1, p0, Laf/b;->c:I

    const p1, 0x7f0902e4

    invoke-virtual {p0, p1, p3}, Laf/b;->a(II)I

    move-result p1

    iput p1, p0, Laf/b;->d:I

    return-void
.end method


# virtual methods
.method public final a(II)I
    .locals 1

    iget-object p0, p0, Laf/b;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method
