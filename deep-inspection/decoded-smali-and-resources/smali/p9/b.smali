.class public final Lp9/b;
.super Lp9/e;
.source "SourceFile"


# instance fields
.field public final c:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lp9/e;-><init>(Landroid/content/Context;II)V

    invoke-virtual {p0, p2}, Lp9/c;->b(I)I

    move-result p1

    iput p1, p0, Lp9/b;->c:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget p0, p0, Lp9/b;->c:I

    return p0
.end method
