.class public final Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Landroid/widget/Button;

.field public i:Landroid/widget/Button;

.field public final j:Lmm/j;

.field public final k:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "ScreenGridPanel"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->e:Ljava/lang/String;

    const/16 p2, 0x18

    invoke-static {p1, p2}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->j:Lmm/j;

    new-instance p1, Lr9/b;

    const/16 p2, 0x19

    invoke-direct {p1, p2, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->k:Lmm/j;

    return-void
.end method

.method private final getGlobalSettingsDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->j:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-object p0
.end method

.method private final getGridViewModel()Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->k:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    return-object p0
.end method


# virtual methods
.method public final a(Landroid/widget/LinearLayout;Landroid/graphics/Point;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/common/utils/SupportedGridStyle;Z)V
    .locals 5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d0152

    const/4 v2, 0x1

    invoke-static {v0, v1, p1, v2}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lrb/g;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->getGridViewModel()Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    move-result-object v0

    invoke-virtual {p1, v0}, Lrb/g;->d(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p4, v0}, Lcom/honeyspace/common/utils/SupportedGridStyle;->isNeedArabicDigits(Ljava/util/Locale;)Z

    move-result v3

    const-string v4, "x"

    if-eqz v3, :cond_0

    iget v3, p2, Landroid/graphics/Point;->y:I

    invoke-virtual {p4, v3, v0}, Lcom/honeyspace/common/utils/SupportedGridStyle;->toLocaleDigits(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    iget p2, p2, Landroid/graphics/Point;->x:I

    invoke-virtual {p4, p2, v0}, Lcom/honeyspace/common/utils/SupportedGridStyle;->toLocaleDigits(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, v4, p2}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    iget v3, p2, Landroid/graphics/Point;->x:I

    invoke-virtual {p4, v3, v0}, Lcom/honeyspace/common/utils/SupportedGridStyle;->toLocaleDigits(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    iget p2, p2, Landroid/graphics/Point;->y:I

    invoke-virtual {p4, p2, v0}, Lcom/honeyspace/common/utils/SupportedGridStyle;->toLocaleDigits(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, v4, p2}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    iget-object p4, p1, Lrb/g;->h:Landroid/widget/TextView;

    if-eqz p5, :cond_1

    new-instance p5, Landroid/text/SpannableString;

    const-string v0, " "

    invoke-static {v0, p2}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p5, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f080157

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0706b5

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v0, v1, v1, v3, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    new-instance v3, Landroid/text/style/ImageSpan;

    const/4 v4, 0x2

    invoke-direct {v3, v0, v4}, Landroid/text/style/ImageSpan;-><init>(Landroid/graphics/drawable/Drawable;I)V

    const/16 v0, 0x21

    invoke-virtual {p5, v3, v1, v2, v0}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    invoke-virtual {p4, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_1
    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    invoke-virtual {p1, p2}, Lrb/g;->c(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.method public final b(Landroid/widget/LinearLayout;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/common/utils/SupportedGridStyle;)V
    .locals 9

    const-string v0, "lifeCycleOwner"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "supportedGridStyle"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/honeyspace/common/utils/SupportedGridStyle;->getCurrentHomeSupportedGridList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/graphics/Point;

    const/4 v8, 0x0

    move-object v3, p0

    move-object v4, p1

    move-object v6, p2

    move-object v7, p3

    invoke-virtual/range {v3 .. v8}, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->a(Landroid/widget/LinearLayout;Landroid/graphics/Point;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/common/utils/SupportedGridStyle;Z)V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->getGridViewModel()Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->a()Landroid/graphics/Point;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, p1

    move-object v5, p2

    move-object v6, p3

    invoke-virtual/range {v2 .. v7}, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->a(Landroid/widget/LinearLayout;Landroid/graphics/Point;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/common/utils/SupportedGridStyle;Z)V

    :cond_1
    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onFinishInflate()V
    .locals 2

    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->h:Landroid/widget/Button;

    if-nez v0, :cond_0

    const v0, 0x7f0a0453

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->h:Landroid/widget/Button;

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->i:Landroid/widget/Button;

    if-nez v0, :cond_1

    const v0, 0x7f0a0451

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->i:Landroid/widget/Button;

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->getGlobalSettingsDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getBUTTON_BACKGROUND_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_3

    :goto_0
    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->h:Landroid/widget/Button;

    const v1, 0x7f08020c

    if-eqz v0, :cond_4

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;->i:Landroid/widget/Button;

    if-eqz p0, :cond_5

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_5
    return-void
.end method

.method public final onVisibilityChanged(Landroid/view/View;I)V
    .locals 1

    const-string v0, "changedView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p1, p1, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;

    if-eqz p1, :cond_0

    if-nez p2, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->bringToFront()V

    :cond_0
    return-void
.end method
