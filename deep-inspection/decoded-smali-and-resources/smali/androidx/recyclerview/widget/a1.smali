.class public abstract Landroidx/recyclerview/widget/a1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroidx/recyclerview/widget/x1;

.field public b:I

.field public final c:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/x1;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x80000000

    iput v0, p0, Landroidx/recyclerview/widget/a1;->b:I

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/a1;->c:Landroid/graphics/Rect;

    iput-object p1, p0, Landroidx/recyclerview/widget/a1;->a:Landroidx/recyclerview/widget/x1;

    return-void
.end method

.method public static a(Landroidx/recyclerview/widget/x1;)Landroidx/recyclerview/widget/z0;
    .locals 2

    new-instance v0, Landroidx/recyclerview/widget/z0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/recyclerview/widget/z0;-><init>(Landroidx/recyclerview/widget/x1;I)V

    return-object v0
.end method

.method public static b(Landroidx/recyclerview/widget/x1;I)Landroidx/recyclerview/widget/z0;
    .locals 1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-static {p0}, Landroidx/recyclerview/widget/a1;->c(Landroidx/recyclerview/widget/x1;)Landroidx/recyclerview/widget/z0;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "invalid orientation"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p0}, Landroidx/recyclerview/widget/a1;->a(Landroidx/recyclerview/widget/x1;)Landroidx/recyclerview/widget/z0;

    move-result-object p0

    return-object p0
.end method

.method public static c(Landroidx/recyclerview/widget/x1;)Landroidx/recyclerview/widget/z0;
    .locals 2

    new-instance v0, Landroidx/recyclerview/widget/z0;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Landroidx/recyclerview/widget/z0;-><init>(Landroidx/recyclerview/widget/x1;I)V

    return-object v0
.end method


# virtual methods
.method public abstract d(Landroid/view/View;)I
.end method

.method public abstract e(Landroid/view/View;)I
.end method

.method public abstract f(Landroid/view/View;)I
.end method

.method public abstract g()I
.end method

.method public abstract h()I
.end method

.method public abstract i()I
.end method

.method public abstract j()I
.end method

.method public abstract k()I
.end method

.method public final l()I
    .locals 2

    const/high16 v0, -0x80000000

    iget v1, p0, Landroidx/recyclerview/widget/a1;->b:I

    if-ne v0, v1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/a1;->k()I

    move-result v0

    iget p0, p0, Landroidx/recyclerview/widget/a1;->b:I

    sub-int p0, v0, p0

    :goto_0
    return p0
.end method

.method public abstract m(Landroid/view/View;)I
.end method

.method public abstract n(Landroid/view/View;)I
.end method

.method public abstract o(I)V
.end method
