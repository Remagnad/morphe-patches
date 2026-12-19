.class public Lp9/e;
.super Lp9/c;
.source "SourceFile"


# instance fields
.field public final b:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 0

    const-string p3, "context"

    invoke-static {p1, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lp9/c;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 p3, 0x2

    if-ne p1, p3, :cond_0

    invoke-virtual {p0, p2}, Lp9/c;->b(I)I

    move-result p1

    goto :goto_0

    :cond_0
    const p1, 0x7f0706c1

    invoke-virtual {p0, p1}, Lp9/c;->c(I)I

    move-result p1

    :goto_0
    iput p1, p0, Lp9/e;->b:I

    return-void
.end method


# virtual methods
.method public a()I
    .locals 0

    iget p0, p0, Lp9/e;->b:I

    return p0
.end method
