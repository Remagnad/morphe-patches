.class public final Lxk/c;
.super Landroid/widget/ArrayAdapter;
.source "SourceFile"


# instance fields
.field public final e:I

.field public final h:Ljava/util/ArrayList;

.field public final synthetic i:Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;Landroid/content/Context;Ljava/util/ArrayList;)V
    .locals 0

    iput-object p1, p0, Lxk/c;->i:Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;

    const p1, 0x7f0d014f

    invoke-direct {p0, p2, p1, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput p1, p0, Lxk/c;->e:I

    iput-object p3, p0, Lxk/c;->h:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 2

    iget-object p0, p0, Lxk/c;->h:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lxk/b;

    iget-boolean v1, v1, Lxk/b;->j:Z

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public final getCount()I
    .locals 0

    iget-object p0, p0, Lxk/c;->h:Ljava/util/ArrayList;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final getItem(I)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lxk/c;->h:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lxk/b;

    return-object p0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    const/4 v0, 0x0

    if-nez p2, :cond_0

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iget v1, p0, Lxk/c;->e:I

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lxk/d;

    invoke-direct {p3}, Lxk/d;-><init>()V

    const v1, 0x7f0a02be

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p3, Lxk/d;->a:Landroid/widget/TextView;

    const v1, 0x7f0a0295

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    iput-object v1, p3, Lxk/d;->b:Landroid/widget/CheckBox;

    iget-object v1, p3, Lxk/d;->a:Landroid/widget/TextView;

    invoke-static {v1}, Ltm/a;->b0(Landroid/widget/TextView;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lxk/d;

    :goto_0
    iget-object v1, p0, Lxk/c;->h:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lxk/b;

    iput-object p1, p3, Lxk/d;->c:Lxk/b;

    if-eqz p1, :cond_5

    iget-object v1, p3, Lxk/d;->a:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    iget-object p1, p1, Lxk/b;->i:Ljava/lang/String;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    iget-object p1, p3, Lxk/d;->b:Landroid/widget/CheckBox;

    if-eqz p1, :cond_2

    iget-object v1, p3, Lxk/d;->c:Lxk/b;

    iget-boolean v1, v1, Lxk/b;->j:Z

    invoke-virtual {p1, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :cond_2
    invoke-virtual {p0}, Lxk/c;->a()I

    move-result p1

    const v1, 0x3ecccccd    # 0.4f

    const/4 v2, 0x1

    if-gt p1, v2, :cond_3

    iget-object p1, p3, Lxk/d;->c:Lxk/b;

    iget-boolean p1, p1, Lxk/b;->j:Z

    if-eqz p1, :cond_3

    iget-object p0, p3, Lxk/d;->b:Landroid/widget/CheckBox;

    if-eqz p0, :cond_5

    iget-object p1, p3, Lxk/d;->a:Landroid/widget/TextView;

    if-eqz p1, :cond_5

    invoke-virtual {p0, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object p0, p3, Lxk/d;->b:Landroid/widget/CheckBox;

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    iget-object p0, p3, Lxk/d;->a:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_1

    :cond_3
    iget-object p0, p0, Lxk/c;->i:Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->m:Z

    if-eqz p0, :cond_4

    iget-object p0, p3, Lxk/d;->b:Landroid/widget/CheckBox;

    if-eqz p0, :cond_5

    iget-object p1, p3, Lxk/d;->a:Landroid/widget/TextView;

    if-eqz p1, :cond_5

    invoke-virtual {p0, v2}, Landroid/view/View;->setEnabled(Z)V

    iget-object p0, p3, Lxk/d;->b:Landroid/widget/CheckBox;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    iget-object p0, p3, Lxk/d;->a:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_1

    :cond_4
    iget-object p0, p3, Lxk/d;->b:Landroid/widget/CheckBox;

    if-eqz p0, :cond_5

    iget-object p1, p3, Lxk/d;->a:Landroid/widget/TextView;

    if-eqz p1, :cond_5

    invoke-virtual {p0, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object p0, p3, Lxk/d;->b:Landroid/widget/CheckBox;

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    iget-object p0, p3, Lxk/d;->a:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_5
    :goto_1
    return-object p2
.end method
