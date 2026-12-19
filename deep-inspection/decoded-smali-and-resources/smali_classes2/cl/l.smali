.class public final Lcl/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcl/m;


# direct methods
.method public constructor <init>(Lcl/m;I)V
    .locals 0

    iput-object p1, p0, Lcl/l;->b:Lcl/m;

    iput p2, p0, Lcl/l;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    const/4 p3, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p4

    if-nez p4, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    goto :goto_1

    :cond_1
    :goto_0
    move p1, p3

    :goto_1
    if-nez p2, :cond_2

    if-ltz p1, :cond_2

    const/4 p1, 0x1

    goto :goto_2

    :cond_2
    move p1, p3

    :goto_2
    iget-object p2, p0, Lcl/l;->b:Lcl/m;

    iget-object p4, p2, Lcl/m;->o:Lcom/samsung/app/honeyspace/edge/ui/view/RefreshLayout;

    invoke-virtual {p4, p1}, Lp3/n;->setEnabled(Z)V

    if-eqz p1, :cond_3

    iget p0, p0, Lcl/l;->a:I

    iput p0, p2, Lcl/m;->r:I

    goto :goto_3

    :cond_3
    iput p3, p2, Lcl/m;->r:I

    :goto_3
    return-void
.end method

.method public final onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    return-void
.end method
