.class public final Landroidx/picker/features/composable/title/ComposableTitleViewHolder;
.super Landroidx/picker/features/composable/ComposableViewHolder;
.source "SourceFile"


# static fields
.field static final synthetic $$delegatedProperties:[Lbn/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lbn/o;"
        }
    .end annotation
.end field


# instance fields
.field private currentLayoutId:I

.field private disposableHandle:Lkotlinx/coroutines/DisposableHandle;

.field private final extraTitleView:Landroid/widget/TextView;

.field private final highlightColor$delegate:Lmm/d;

.field private final subLabelDescriptionColor$delegate:Lmm/d;

.field private final subLabelValueColor$delegate:Lmm/d;

.field private final summaryView:Landroid/widget/TextView;

.field private final titleView:Landroid/widget/TextView;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x1

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/q;

    const-class v2, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;

    const-string v3, "highlightText"

    const-string v4, "<v#0>"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->$$delegatedProperties:[Lbn/o;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    const-string v0, "frameView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroidx/picker/features/composable/ComposableViewHolder;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0603

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v0, Landroid/widget/TextView;

    invoke-static {v0}, Lk9/c;->q0(Landroid/widget/TextView;)V

    iput-object v0, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->titleView:Landroid/widget/TextView;

    const v0, 0x7f0a05a5

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v0, Landroid/widget/TextView;

    invoke-static {v0}, Lk9/c;->q0(Landroid/widget/TextView;)V

    iput-object v0, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->summaryView:Landroid/widget/TextView;

    const v0, 0x7f0a01f5

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v0, Landroid/widget/TextView;

    invoke-static {v0}, Lk9/c;->q0(Landroid/widget/TextView;)V

    iput-object v0, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->extraTitleView:Landroid/widget/TextView;

    new-instance v0, Lv1/i;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lv1/i;-><init>(Landroid/view/View;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->highlightColor$delegate:Lmm/d;

    new-instance v0, Lv1/i;

    const/4 v1, 0x3

    invoke-direct {v0, p1, v1}, Lv1/i;-><init>(Landroid/view/View;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->subLabelValueColor$delegate:Lmm/d;

    new-instance v0, Lv1/i;

    const/4 v1, 0x2

    invoke-direct {v0, p1, v1}, Lv1/i;-><init>(Landroid/view/View;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->subLabelDescriptionColor$delegate:Lmm/d;

    const p1, 0x7f0d0117

    iput p1, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->currentLayoutId:I

    return-void
.end method

.method public static synthetic a(Ljava/util/List;)V
    .locals 0

    invoke-static {p0}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->bindData$lambda-6(Ljava/util/List;)V

    return-void
.end method

.method public static final synthetic access$adjustLayout(Landroidx/picker/features/composable/title/ComposableTitleViewHolder;Z)V
    .locals 0

    invoke-direct {p0, p1}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->adjustLayout(Z)V

    return-void
.end method

.method public static final synthetic access$getCurrentLayoutId$p(Landroidx/picker/features/composable/title/ComposableTitleViewHolder;)I
    .locals 0

    iget p0, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->currentLayoutId:I

    return p0
.end method

.method public static final synthetic access$getHighlightColor(Landroidx/picker/features/composable/title/ComposableTitleViewHolder;)I
    .locals 0

    invoke-direct {p0}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->getHighlightColor()I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getLayoutId(Landroidx/picker/features/composable/title/ComposableTitleViewHolder;Z)I
    .locals 0

    invoke-direct {p0, p1}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->getLayoutId(Z)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getSubLabelShowState(Landroidx/picker/features/composable/title/ComposableTitleViewHolder;Lp2/h;)Z
    .locals 0

    invoke-direct {p0, p1}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->getSubLabelShowState(Lp2/h;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getTitleView$p(Landroidx/picker/features/composable/title/ComposableTitleViewHolder;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->titleView:Landroid/widget/TextView;

    return-object p0
.end method

.method public static final synthetic access$setCurrentLayoutId$p(Landroidx/picker/features/composable/title/ComposableTitleViewHolder;I)V
    .locals 0

    iput p1, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->currentLayoutId:I

    return-void
.end method

.method private final adjustLayout(Z)V
    .locals 3

    invoke-virtual {p0}, Landroidx/picker/features/composable/ComposableViewHolder;->getFrameView()Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v0, :cond_0

    new-instance v0, Landroidx/constraintlayout/widget/o;

    invoke-direct {v0}, Landroidx/constraintlayout/widget/o;-><init>()V

    invoke-virtual {p0}, Landroidx/picker/features/composable/ComposableViewHolder;->getFrameView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->currentLayoutId:I

    invoke-virtual {v0, v1, v2}, Landroidx/constraintlayout/widget/o;->c(Landroid/content/Context;I)V

    invoke-virtual {p0}, Landroidx/picker/features/composable/ComposableViewHolder;->getFrameView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0, v1}, Landroidx/constraintlayout/widget/o;->a(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    invoke-virtual {p0}, Landroidx/picker/features/composable/ComposableViewHolder;->getFrameView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-direct {p0, p1}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->getLayoutHeight(Z)I

    move-result p0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_0
    return-void
.end method

.method private static final bindData$lambda-4(Landroidx/picker/features/observable/ObservableProperty;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/picker/features/observable/ObservableProperty<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    sget-object v0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Landroidx/picker/features/observable/ObservableProperty;->getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private static final bindData$lambda-6(Ljava/util/List;)V
    .locals 1

    const-string v0, "$disposableHandleList"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/DisposableHandle;

    invoke-interface {v0}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final getHighlightColor()I
    .locals 0

    iget-object p0, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->highlightColor$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final getLayoutHeight(Z)I
    .locals 0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroidx/picker/features/composable/ComposableViewHolder;->getFrameView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f070576

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroidx/picker/features/composable/ComposableViewHolder;->getFrameView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f070572

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p0

    :goto_0
    return p0
.end method

.method private final getLayoutId(Z)I
    .locals 0

    if-eqz p1, :cond_0

    const p0, 0x7f0d0118

    goto :goto_0

    :cond_0
    const p0, 0x7f0d0117

    :goto_0
    return p0
.end method

.method private final getSubLabelDescriptionColor()I
    .locals 0

    iget-object p0, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->subLabelDescriptionColor$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final getSubLabelShowState(Lp2/h;)Z
    .locals 2

    instance-of p0, p1, Lp2/c;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    check-cast p1, Lp2/c;

    invoke-virtual {p1}, Lp2/c;->d()I

    move-result p0

    const/4 v1, 0x5

    if-ne p0, v1, :cond_1

    invoke-virtual {p1}, Lp2/c;->h()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Lp2/c;->g()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private final getSubLabelValueColor()I
    .locals 0

    iget-object p0, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->subLabelValueColor$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method


# virtual methods
.method public bindData(Lp2/h;)V
    .locals 6

    const-string v0, "viewData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->disposableHandle:Lkotlinx/coroutines/DisposableHandle;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    instance-of v1, p1, Lp2/c;

    if-eqz v1, :cond_4

    move-object v2, p1

    check-cast v2, Lp2/c;

    invoke-virtual {v2}, Lp2/c;->m()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-direct {p0, p1}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->getSubLabelShowState(Lp2/h;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    invoke-direct {p0, v3}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->getLayoutId(Z)I

    move-result v4

    iget v5, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->currentLayoutId:I

    if-eq v5, v4, :cond_2

    iput v4, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->currentLayoutId:I

    invoke-direct {p0, v3}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->adjustLayout(Z)V

    :cond_2
    iget-object v3, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->titleView:Landroid/widget/TextView;

    invoke-virtual {v2}, Lp2/c;->getLabel()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->summaryView:Landroid/widget/TextView;

    invoke-virtual {v2}, Lp2/c;->m()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->extraTitleView:Landroid/widget/TextView;

    invoke-virtual {v2}, Lp2/c;->i()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->summaryView:Landroid/widget/TextView;

    invoke-virtual {v2}, Lp2/c;->h()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-direct {p0}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->getSubLabelValueColor()I

    move-result v4

    goto :goto_1

    :cond_3
    invoke-direct {p0}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->getSubLabelDescriptionColor()I

    move-result v4

    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, v2, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    if-eqz v2, :cond_6

    new-instance v3, La2/c;

    const/4 v4, 0x7

    invoke-direct {v3, v4, p1, p0}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroidx/picker/loader/select/SelectableItem;->registerAfterChangeUpdateListener(Lum/c;)Lkotlinx/coroutines/DisposableHandle;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    instance-of v2, p1, Lp2/e;

    if-eqz v2, :cond_5

    iget-object v2, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->titleView:Landroid/widget/TextView;

    move-object v3, p1

    check-cast v3, Lp2/e;

    iget-object v3, v3, Lp2/e;->a:Lo2/a;

    iget-object v3, v3, Lo2/a;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_5
    instance-of v2, p1, Lp2/a;

    if-eqz v2, :cond_6

    iget-object v2, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->titleView:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f1303ee

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    :goto_2
    if-eqz v1, :cond_7

    check-cast p1, Lp2/c;

    iget-object p1, p1, Lp2/c;->g:Landroidx/picker/features/observable/ObservableProperty;

    iget-object v1, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->titleView:Landroid/widget/TextView;

    invoke-static {p1}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->bindData$lambda-4(Landroidx/picker/features/observable/ObservableProperty;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->getHighlightColor()I

    move-result v3

    invoke-static {v1, v2, v3}, Lk9/c;->N0(Landroid/widget/TextView;Ljava/lang/String;I)V

    new-instance v1, Landroidx/compose/ui/platform/e;

    const/16 v2, 0xa

    invoke-direct {v1, v2, p0}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v1}, Landroidx/picker/features/observable/ObservableProperty;->bind(Lum/c;)Lkotlinx/coroutines/DisposableHandle;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    new-instance p1, Lv1/g;

    const/4 v1, 0x3

    invoke-direct {p1, v0, v1}, Lv1/g;-><init>(Ljava/util/ArrayList;I)V

    iput-object p1, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->disposableHandle:Lkotlinx/coroutines/DisposableHandle;

    return-void
.end method

.method public onViewRecycled(Landroid/view/View;)V
    .locals 1

    const-string v0, "itemView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/picker/features/composable/ComposableViewHolder;->onViewRecycled(Landroid/view/View;)V

    iget-object p0, p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->disposableHandle:Lkotlinx/coroutines/DisposableHandle;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    :cond_0
    return-void
.end method
