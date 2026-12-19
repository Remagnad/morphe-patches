.class public final Lie/i0;
.super Landroidx/recyclerview/widget/u0;
.source "SourceFile"


# instance fields
.field public final synthetic q:I

.field public final synthetic r:Lie/j0;


# direct methods
.method public constructor <init>(ILie/j0;Landroid/content/Context;)V
    .locals 0

    iput p1, p0, Lie/i0;->q:I

    iput-object p2, p0, Lie/i0;->r:Lie/j0;

    invoke-direct {p0, p3}, Landroidx/recyclerview/widget/u0;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final d(Landroid/util/DisplayMetrics;)F
    .locals 1

    const-string v0, "displayMetrics"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lie/i0;->r:Lie/j0;

    invoke-virtual {v0}, Lie/f;->getCurrentAdapterPosition()I

    move-result v0

    iget p0, p0, Lie/i0;->q:I

    sub-int/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    const/4 v0, 0x6

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float p1, p1

    const/high16 v0, 0x41c80000    # 25.0f

    div-float/2addr v0, p1

    int-to-float p0, p0

    div-float/2addr v0, p0

    return v0
.end method
