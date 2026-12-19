.class public final Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# instance fields
.field public e:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private final setSize(Landroid/graphics/drawable/Drawable;)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f070b8c

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p0, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, p0, p0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    new-instance p0, Landroid/graphics/Canvas;

    invoke-direct {p0, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/ui/common/widget/ShortcutData;Lgf/f;Lum/a;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;)V
    .locals 2

    const-string v0, "bindingPool"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "addButtonSupplier"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;->e:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;->e:I

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;->b(Lgf/f;)Lef/k;

    move-result-object p2

    invoke-virtual {p2, p4}, Lef/k;->f(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    invoke-virtual {p2, p5}, Lef/k;->e(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;)V

    invoke-virtual {p2, p1}, Lef/k;->d(Lcom/honeyspace/ui/common/widget/BaseData;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/BaseData;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p4

    if-eqz p4, :cond_0

    invoke-direct {p0, p4}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;->setSize(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    iget-object p0, p2, Lef/k;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;

    invoke-virtual {p0, p3}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->setAddButtonSupplier(Lum/a;)V

    invoke-virtual {p0, p1, v1}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->a(Lcom/honeyspace/ui/common/widget/BaseData;Z)V

    return-void
.end method

.method public final b(Lgf/f;)Lef/k;
    .locals 9

    const/4 v0, 0x0

    const v1, 0x7f0d009a

    const/4 v2, 0x0

    if-eqz p1, :cond_3

    iget v3, p1, Lgf/f;->e:I

    iget-object v4, p1, Lgf/f;->d:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const-string v6, "pool[getSize++]"

    if-ge v3, v5, :cond_0

    iget v0, p1, Lgf/f;->e:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p1, Lgf/f;->e:I

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lef/k;

    goto :goto_1

    :cond_0
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    const-string v5, "inflate(inflate, null, false)"

    iget-object v7, p1, Lgf/f;->b:Landroid/view/LayoutInflater;

    iget v8, p1, Lgf/f;->a:I

    if-ge v3, v8, :cond_2

    sget v3, Lef/k;->p:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v3

    invoke-static {v7, v1, v0, v2, v3}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lef/k;

    invoke-static {v0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v1, v8, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_0
    iget v0, p1, Lgf/f;->e:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p1, Lgf/f;->e:I

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lef/k;

    goto :goto_1

    :cond_2
    sget p1, Lef/k;->p:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object p1

    invoke-static {v7, v1, v0, v2, p1}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lef/k;

    invoke-static {p1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v3, Lef/k;->p:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v3

    invoke-static {p1, v1, v0, v2, v3}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lef/k;

    const-string v0, "inflate(\n            Lay\u2026          false\n        )"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_1
    iget-object v0, p1, Lef/k;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;

    const-string v1, "binding.expandCell"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method public final getRowCount()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;->e:I

    return p0
.end method

.method public final setRowCount(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;->e:I

    return-void
.end method
