.class public final Lv1/k;
.super Lv1/m;
.source "SourceFile"


# instance fields
.field public final i:Landroid/widget/TextView;

.field public final j:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lv1/m;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0603

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "view.findViewById(R.id.title)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lv1/k;->i:Landroid/widget/TextView;

    const v0, 0x7f0a02be

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "view.findViewById(R.id.label)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lv1/k;->j:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final r(Lp2/h;)V
    .locals 3

    const-string v0, "data"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lp2/f;

    if-eqz v0, :cond_1

    move-object v0, p1

    check-cast v0, Lp2/f;

    iget-object v1, v0, Lp2/f;->a:Lo2/b;

    iget-object v1, v1, Lo2/b;->b:Ljava/lang/String;

    iget-object v2, p0, Lv1/k;->i:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v0, Lp2/f;->b:Ljava/lang/String;

    invoke-static {v0}, Ldn/n;->s0(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lv1/k;->j:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    invoke-super {p0, p1}, Lv1/m;->r(Lp2/h;)V

    return-void
.end method
