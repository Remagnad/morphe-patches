.class public final Lp9/a;
.super Lp9/c;
.source "SourceFile"


# instance fields
.field public final b:I


# direct methods
.method public constructor <init>(ILandroid/content/Context;II)V
    .locals 1

    const/4 p3, 0x1

    const-string v0, "context"

    if-eq p4, p3, :cond_0

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lp9/c;-><init>(Landroid/content/Context;)V

    const p1, 0x7f0706c1

    invoke-virtual {p0, p1}, Lp9/c;->c(I)I

    move-result p1

    iput p1, p0, Lp9/a;->b:I

    return-void

    :cond_0
    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lp9/c;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->orientation:I

    const/4 p3, 0x2

    if-ne p2, p3, :cond_1

    const p2, 0x7f0706c5

    invoke-virtual {p0, p2}, Lp9/c;->c(I)I

    move-result p2

    sub-int/2addr p1, p2

    div-int/2addr p1, p3

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Integer;->max(II)I

    move-result p1

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Lp9/c;->b(I)I

    move-result p1

    :goto_0
    iput p1, p0, Lp9/a;->b:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget p0, p0, Lp9/a;->b:I

    return p0
.end method
