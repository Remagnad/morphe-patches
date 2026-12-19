.class public final Lgf/g;
.super Lgf/b;
.source "SourceFile"


# instance fields
.field public final e:Lef/q;


# direct methods
.method public constructor <init>(Lef/q;)V
    .locals 2

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "binding.root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lgf/b;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lgf/g;->e:Lef/q;

    return-void
.end method


# virtual methods
.method public final q(Landroidx/recyclerview/widget/k1;Ljava/util/ArrayList;Lgf/f;I)V
    .locals 7

    const-string v0, "adapter"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "widgetListData"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "bindingPool"

    invoke-static {p3, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/widget/WidgetListData;

    iget-object p0, p0, Lgf/g;->e:Lef/q;

    invoke-virtual {p0, p1}, Lef/q;->c(Lcom/honeyspace/ui/common/widget/WidgetListData;)V

    iget-object p0, p0, Lef/q;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListHeaderContainer;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type android.view.View"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lef/q;

    if-eqz p0, :cond_a

    iget-object p1, p0, Lef/q;->o:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    if-eqz p1, :cond_a

    iget-boolean p3, p1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->p:Z

    if-eqz p3, :cond_2

    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    invoke-static {p2}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p3, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    iget-object v0, p0, Lef/q;->l:Lef/a0;

    if-nez p3, :cond_1

    iget p3, p1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    if-ne p3, p4, :cond_0

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    invoke-virtual {v0, p3}, Lef/a0;->c(Lcom/honeyspace/ui/common/widget/WidgetListData;)V

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v0, p3}, Lef/a0;->c(Lcom/honeyspace/ui/common/widget/WidgetListData;)V

    :cond_2
    :goto_1
    iget-object p3, p0, Lef/q;->o:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    const/4 v0, 0x0

    const/4 v1, 0x4

    if-eqz p3, :cond_6

    iget-boolean p3, p3, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->p:Z

    const/16 v2, 0x8

    iget-object v3, p0, Lef/q;->i:Landroid/view/View;

    if-nez p3, :cond_5

    add-int/lit8 p3, p4, 0x1

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ne p3, v4, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/widget/WidgetListData;

    iget-object v5, p0, Lef/q;->m:Lef/y;

    invoke-virtual {v5, v4}, Lef/y;->c(Lcom/honeyspace/ui/common/widget/WidgetListData;)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getType()I

    move-result p3

    if-ne p3, v1, :cond_4

    goto :goto_2

    :cond_4
    move v2, v0

    :goto_2
    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    :cond_5
    :goto_3
    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    :goto_4
    iget-object p0, p0, Lef/q;->k:Lef/w;

    iget-object p3, p0, Lef/w;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListHeaderLabelContainer;

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_a

    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getType()I

    move-result v2

    const/4 v3, 0x1

    const-string v4, "binding.headerLabel.paint"

    iget-object v5, p0, Lef/w;->e:Landroidx/appcompat/widget/AppCompatTextView;

    if-eq v2, v3, :cond_9

    const/4 v6, 0x2

    if-eq v2, v6, :cond_8

    const/4 v6, 0x3

    if-eq v2, v6, :cond_8

    if-eq v2, v1, :cond_7

    goto :goto_5

    :cond_7
    sget-object p0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p0

    if-eqz p0, :cond_a

    invoke-virtual {v5}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    invoke-static {p0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getLabel()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p0, p2, p1, v0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListHeaderLabelContainer;->a(Landroid/text/TextPaint;Ljava/lang/String;Ljava/lang/String;Z)Landroid/text/SpannableString;

    move-result-object p0

    invoke-virtual {v5, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    :cond_8
    invoke-virtual {v5}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-static {v0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getSubLabel()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, v0, p2, p1, v3}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListHeaderLabelContainer;->a(Landroid/text/TextPaint;Ljava/lang/String;Ljava/lang/String;Z)Landroid/text/SpannableString;

    move-result-object p1

    iget-object p0, p0, Lef/w;->i:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    :cond_9
    invoke-virtual {v5}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    invoke-static {p0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getLabel()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p0, p2, p1, v0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListHeaderLabelContainer;->a(Landroid/text/TextPaint;Ljava/lang/String;Ljava/lang/String;Z)Landroid/text/SpannableString;

    move-result-object p0

    invoke-virtual {v5, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_a
    :goto_5
    return-void
.end method
