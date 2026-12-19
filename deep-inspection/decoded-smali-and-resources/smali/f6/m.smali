.class public abstract Lf6/m;
.super Lk0/c;
.source "SourceFile"


# instance fields
.field public a:Lf6/n;

.field public b:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lk0/c;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lf6/m;->b:I

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    const/4 p1, 0x0

    .line 3
    invoke-direct {p0, p1}, Lk0/c;-><init>(I)V

    .line 4
    iput p1, p0, Lf6/m;->b:I

    return-void
.end method


# virtual methods
.method public i(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
    .locals 0

    invoke-virtual {p0, p1, p2, p3}, Lf6/m;->u(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V

    iget-object p1, p0, Lf6/m;->a:Lf6/n;

    if-nez p1, :cond_0

    new-instance p1, Lf6/n;

    invoke-direct {p1, p2}, Lf6/n;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lf6/m;->a:Lf6/n;

    :cond_0
    iget-object p1, p0, Lf6/m;->a:Lf6/n;

    iget-object p2, p1, Lf6/n;->a:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p3

    iput p3, p1, Lf6/n;->b:I

    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result p2

    iput p2, p1, Lf6/n;->c:I

    iget-object p1, p0, Lf6/m;->a:Lf6/n;

    invoke-virtual {p1}, Lf6/n;->a()V

    iget p1, p0, Lf6/m;->b:I

    if-eqz p1, :cond_1

    iget-object p2, p0, Lf6/m;->a:Lf6/n;

    invoke-virtual {p2, p1}, Lf6/n;->b(I)Z

    const/4 p1, 0x0

    iput p1, p0, Lf6/m;->b:I

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public final t()I
    .locals 0

    iget-object p0, p0, Lf6/m;->a:Lf6/n;

    if-eqz p0, :cond_0

    iget p0, p0, Lf6/n;->d:I

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public u(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V
    .locals 0

    invoke-virtual {p1, p3, p2}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->r(ILandroid/view/View;)V

    return-void
.end method
