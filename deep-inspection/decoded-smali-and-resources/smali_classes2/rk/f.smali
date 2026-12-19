.class public final Lrk/f;
.super Landroidx/recyclerview/widget/t2;
.source "SourceFile"


# static fields
.field public static final synthetic p:I


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Landroid/view/View;

.field public final i:Landroidx/lifecycle/MutableLiveData;

.field public final j:Lqk/d;

.field public final k:Lqk/j;

.field public l:Landroidx/cardview/widget/CardView;

.field public m:Landroid/widget/ImageView;

.field public n:Landroid/widget/FrameLayout;

.field public o:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Landroidx/lifecycle/MutableLiveData;Lqk/d;Lqk/j;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "itemLayout"

    invoke-static {p3, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "keyAction"

    invoke-static {p5, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/t2;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lrk/f;->e:Landroid/content/Context;

    iput-object p2, p0, Lrk/f;->h:Landroid/view/View;

    iput-object p3, p0, Lrk/f;->i:Landroidx/lifecycle/MutableLiveData;

    iput-object p4, p0, Lrk/f;->j:Lqk/d;

    iput-object p5, p0, Lrk/f;->k:Lqk/j;

    const p1, 0x7f0a05fa

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string p3, "view.findViewById(R.id.thumbnail)"

    invoke-static {p1, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lrk/f;->m:Landroid/widget/ImageView;

    const p1, 0x7f0a0106

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string p3, "view.findViewById(R.id.card_view)"

    invoke-static {p1, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroidx/cardview/widget/CardView;

    iput-object p1, p0, Lrk/f;->l:Landroidx/cardview/widget/CardView;

    const p1, 0x7f0a0483

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string p3, "view.findViewById(R.id.secured_contents_view)"

    invoke-static {p1, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lrk/f;->n:Landroid/widget/FrameLayout;

    const p1, 0x7f0a02be

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object p3, p1

    check-cast p3, Landroid/widget/TextView;

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-static {p4, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p4

    iget p4, p4, Landroid/content/res/Configuration;->fontScale:F

    const p5, 0x3fa66666    # 1.3f

    cmpl-float v0, p4, p5

    if-lez v0, :cond_0

    move p4, p5

    :cond_0
    const/high16 p5, 0x41500000    # 13.0f

    mul-float/2addr p4, p5

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    const p5, 0x7f060126

    const/4 v0, 0x0

    invoke-virtual {p4, p5, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTextColor(I)V

    const-string p3, "view.findViewById<TextVi\u2026l_color, null))\n        }"

    invoke-static {p1, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lrk/f;->o:Landroid/widget/TextView;

    new-instance p1, Leb/t1;

    const/4 p3, 0x2

    invoke-direct {p1, p3, p0}, Leb/t1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method


# virtual methods
.method public final q()V
    .locals 5

    iget-object v0, p0, Lrk/f;->l:Landroidx/cardview/widget/CardView;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v2, p0, Lrk/f;->i:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lni/b;

    const/4 v4, -0x1

    if-eqz v3, :cond_0

    iget v3, v3, Lni/b;->a:I

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_0
    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lni/b;

    if-eqz v2, :cond_1

    iget v4, v2, Lni/b;->b:I

    :cond_1
    iput v4, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lrk/f;->o:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    const-string v1, "context"

    iget-object p0, p0, Lrk/f;->e:Landroid/content/Context;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->fontScale:F

    const v1, 0x3fa66666    # 1.3f

    cmpl-float v2, p0, v1

    if-lez v2, :cond_2

    move p0, v1

    :cond_2
    const/high16 v1, 0x41500000    # 13.0f

    mul-float/2addr p0, v1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    return-void

    :cond_3
    const-string p0, "textView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    const-string p0, "thumbnailView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
