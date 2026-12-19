.class public final Lv9/d;
.super Landroidx/recyclerview/widget/t2;
.source "SourceFile"


# static fields
.field public static final synthetic i:I


# instance fields
.field public final e:Ld9/l1;

.field public final h:Landroid/content/Context;


# direct methods
.method public constructor <init>(Ld9/l1;Landroid/content/Context;)V
    .locals 1

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/t2;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lv9/d;->e:Ld9/l1;

    iput-object p2, p0, Lv9/d;->h:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final q(Lu9/c;)V
    .locals 5

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lv9/d;->e:Ld9/l1;

    invoke-virtual {v0, p1}, Ld9/l1;->c(Lu9/c;)V

    iget-object v1, v0, Ld9/l1;->j:Landroid/widget/TextView;

    invoke-virtual {p1}, Lu9/c;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1}, Lu9/c;->b()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Ld9/l1;->i:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1}, Lu9/c;->c()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Ld9/l1;->h:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "itemView.context"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lk9/c;->d0(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->semSetButtonShapeEnabled(Z)V

    iget-object v1, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lk9/c;->d0(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->semSetButtonShapeEnabled(Z)V

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f07052e

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    sget-object v1, Lcom/honeyspace/ui/common/FontScaleMapper;->INSTANCE:Lcom/honeyspace/ui/common/FontScaleMapper;

    iget-object p0, p0, Lv9/d;->h:Landroid/content/Context;

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/FontScaleMapper;->getScaleValue(Landroid/content/Context;)F

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/FontScaleMapper;->getScaleValue(Landroid/content/Context;)F

    new-instance p0, Lu9/i;

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Lu9/i;-><init>(Lu9/c;I)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p0, Lu9/i;

    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Lu9/i;-><init>(Lu9/c;I)V

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1}, Lu9/c;->d()Lum/a;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method
