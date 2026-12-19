.class public final Lv1/e;
.super Lv1/j;
.source "SourceFile"


# instance fields
.field public final o:Landroid/widget/CheckBox;

.field public p:Lkotlinx/coroutines/DisposableHandle;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lv1/j;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0120

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast p1, Landroid/widget/CheckBox;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iput-object p1, p0, Lv1/e;->o:Landroid/widget/CheckBox;

    return-void
.end method


# virtual methods
.method public final r(Lp2/h;)V
    .locals 4

    const-string v0, "data"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lv1/j;->r(Lp2/h;)V

    instance-of v0, p1, Lp2/c;

    const/4 v1, 0x0

    iget-object v2, p0, Lv1/e;->o:Landroid/widget/CheckBox;

    if-eqz v0, :cond_1

    check-cast p1, Lp2/c;

    iget-object p1, p1, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    if-eqz p1, :cond_1

    iget-object v0, p0, Lv1/e;->p:Lkotlinx/coroutines/DisposableHandle;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    :cond_0
    new-instance v0, Landroidx/compose/ui/platform/e;

    const/4 v3, 0x3

    invoke-direct {v0, v3, p0}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroidx/picker/features/observable/ObservableProperty;->bind(Lum/c;)Lkotlinx/coroutines/DisposableHandle;

    move-result-object v0

    iput-object v0, p0, Lv1/e;->p:Lkotlinx/coroutines/DisposableHandle;

    new-instance v0, Lv1/d;

    invoke-direct {v0, v1, p1, p0}, Lv1/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    iget-object p1, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "accessibility"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Landroid/view/accessibility/AccessibilityManager;

    if-eqz v0, :cond_2

    check-cast p1, Landroid/view/accessibility/AccessibilityManager;

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v2, v1}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setClickable(Z)V

    iget-object p1, p0, Lv1/j;->l:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    iget-object p0, p0, Lv1/m;->e:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method

.method public final s()V
    .locals 2

    invoke-super {p0}, Lv1/j;->s()V

    iget-object v0, p0, Lv1/e;->o:Landroid/widget/CheckBox;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p0, p0, Lv1/e;->p:Lkotlinx/coroutines/DisposableHandle;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    :cond_0
    return-void
.end method
