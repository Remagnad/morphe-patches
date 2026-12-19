.class public final Loj/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;

.field public final i:Ljava/lang/String;

.field public final j:Lmm/j;

.field public final k:Landroid/os/Handler;

.field public l:Landroid/widget/RelativeLayout;

.field public m:Landroid/widget/LinearLayout;

.field public n:Landroidx/appcompat/widget/AppCompatSpinner;

.field public o:Landroid/widget/TextView;

.field public p:Landroid/widget/FrameLayout;

.field public q:Landroidx/appcompat/widget/SearchView;

.field public r:Landroid/widget/EditText;

.field public s:J

.field public final t:Landroid/view/inputmethod/InputMethodManager;

.field public u:Landroidx/activity/result/d;

.field public final v:Ljc/q1;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loj/k;->e:Landroid/content/Context;

    iput-object p2, p0, Loj/k;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;

    const-string p2, "AppsEdge.AvailableSubToolbar"

    iput-object p2, p0, Loj/k;->i:Ljava/lang/String;

    new-instance p2, Lgf/a;

    const/16 v0, 0xe

    invoke-direct {p2, v0, p0}, Lgf/a;-><init>(ILjava/lang/Object;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Loj/k;->j:Lmm/j;

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Loj/k;->k:Landroid/os/Handler;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Loj/k;->s:J

    const-string p2, "input_method"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iput-object p1, p0, Loj/k;->t:Landroid/view/inputmethod/InputMethodManager;

    new-instance p1, Ljc/q1;

    const/16 p2, 0xf

    invoke-direct {p1, p2, p0}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Loj/k;->v:Ljc/q1;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/lifecycle/LifecycleOwner;Landroid/view/ViewGroup;)V
    .locals 8

    const-string v0, "lifecycleOwner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Loj/k;->e:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d002a

    const/4 v3, 0x1

    invoke-static {v1, v2, p2, v3}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object p2

    check-cast p2, Lmj/c;

    iget-object v1, p2, Lmj/c;->l:Landroid/widget/RelativeLayout;

    iput-object v1, p0, Loj/k;->l:Landroid/widget/RelativeLayout;

    iget-object v1, p2, Lmj/c;->i:Landroid/widget/TextView;

    iput-object v1, p0, Loj/k;->o:Landroid/widget/TextView;

    iget-object v1, p2, Lmj/c;->e:Landroid/widget/FrameLayout;

    iput-object v1, p0, Loj/k;->p:Landroid/widget/FrameLayout;

    iget-object v1, p2, Lmj/c;->h:Landroidx/appcompat/widget/SearchView;

    iput-object v1, p0, Loj/k;->q:Landroidx/appcompat/widget/SearchView;

    iget-object v1, p2, Lmj/c;->k:Landroid/widget/LinearLayout;

    iput-object v1, p0, Loj/k;->m:Landroid/widget/LinearLayout;

    iget-object v1, p2, Lmj/c;->j:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object v1, p0, Loj/k;->n:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v1, p0, Loj/k;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;

    invoke-virtual {p2, v1}, Lmj/c;->c(Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;)V

    invoke-virtual {p2, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p1, p0, Loj/k;->p:Landroid/widget/FrameLayout;

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    new-instance v2, Loj/h;

    invoke-direct {v2, p0, p2}, Loj/h;-><init>(Loj/k;I)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-boolean v2, Lki/d;->a:Z

    invoke-static {}, Lzl/b;->H()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p1, v3}, Landroid/widget/FrameLayout;->semSetHoverPopupType(I)V

    :cond_0
    sget v2, Lpi/j;->e:I

    invoke-static {v0}, Lzl/b;->E(Landroid/content/Context;)Ls2/a0;

    move-result-object v2

    invoke-static {p1, v2}, Ly0/y0;->j(Landroid/view/View;Ly0/c;)V

    :cond_1
    iget-object p1, p0, Loj/k;->q:Landroidx/appcompat/widget/SearchView;

    if-eqz p1, :cond_2

    new-instance v2, Loj/i;

    invoke-direct {v2, p0, p2}, Loj/i;-><init>(Lcom/honeyspace/common/log/LogTag;I)V

    invoke-virtual {p1, v2}, Landroidx/appcompat/widget/SearchView;->setOnQueryTextListener(Landroidx/appcompat/widget/v2;)V

    sget-object v2, Ln0/g;->a:Ljava/lang/Object;

    const v2, 0x7f0803d1

    invoke-static {v0, v2}, Lo0/b;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroidx/appcompat/widget/SearchView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v2, 0x7f0a0479

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    iput-object v2, p0, Loj/k;->r:Landroid/widget/EditText;

    const-string v2, "search"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v4, "null cannot be cast to non-null type android.app.SearchManager"

    invoke-static {v2, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/app/SearchManager;

    new-instance v4, Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeSettings"

    invoke-direct {v4, v5, v6}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Landroid/app/SearchManager;->getSearchableInfo(Landroid/content/ComponentName;)Landroid/app/SearchableInfo;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroidx/appcompat/widget/SearchView;->setSearchableInfo(Landroid/app/SearchableInfo;)V

    :cond_2
    iget-object p1, p0, Loj/k;->r:Landroid/widget/EditText;

    if-eqz p1, :cond_3

    new-array v2, v3, [Landroid/text/InputFilter;

    new-instance v4, Lcom/honeyspace/ui/common/util/SearchInputFilter;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "context"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v4, v5}, Lcom/honeyspace/ui/common/util/SearchInputFilter;-><init>(Landroid/content/Context;)V

    aput-object v4, v2, p2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    const-string v2, "disableEmoticonInput=true"

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setPrivateImeOptions(Ljava/lang/String;)V

    :cond_3
    iget-object p1, p0, Loj/k;->q:Landroidx/appcompat/widget/SearchView;

    const/4 v2, 0x0

    if-eqz p1, :cond_6

    const v4, 0x7f0a047d

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0605d9

    invoke-virtual {v4, v5, v2}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v4

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setColorFilter(I)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    instance-of v5, v4, Landroid/app/Activity;

    if-eqz v5, :cond_4

    check-cast v4, Landroid/app/Activity;

    goto :goto_0

    :cond_4
    move-object v4, v2

    :goto_0
    if-eqz v4, :cond_5

    check-cast v4, Landroidx/activity/result/c;

    new-instance v5, Lc/c;

    invoke-direct {v5}, Lc/c;-><init>()V

    new-instance v6, Ln0/f;

    const/16 v7, 0xd

    invoke-direct {v6, v7, p0}, Ln0/f;-><init>(ILjava/lang/Object;)V

    invoke-interface {v4, v5, v6}, Landroidx/activity/result/c;->registerForActivityResult(Lc/a;Landroidx/activity/result/b;)Landroidx/activity/result/d;

    move-result-object v4

    const-string v5, "activity as ActivityResu\u2026allback(it)\n            }"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v4, p0, Loj/k;->u:Landroidx/activity/result/d;

    new-instance v4, Lv1/d;

    const/16 v5, 0x1a

    invoke-direct {v4, v5, p1, p0}, Lv1/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Invalid Activity"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    :goto_1
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v4, 0x7f030010

    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    const-string v4, "context.resources.getStr\u2026ay.settings_spinner_list)"

    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Loj/j;

    invoke-direct {v4, p1, p0, v0}, Loj/j;-><init>([Ljava/lang/String;Loj/k;Landroid/content/Context;)V

    const p1, 0x7f0d01bc

    invoke-virtual {v4, p1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    iget-object p1, p0, Loj/k;->n:Landroidx/appcompat/widget/AppCompatSpinner;

    if-eqz p1, :cond_8

    invoke-virtual {p1, v4}, Landroidx/appcompat/widget/AppCompatSpinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_7

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const v6, 0x7f0606a5

    invoke-virtual {v5, v6}, Landroid/content/Context;->getColor(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    :cond_7
    iget-object v4, p0, Loj/k;->j:Lmm/j;

    invoke-virtual {v4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0803d6

    invoke-virtual {v4, v5, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroidx/appcompat/widget/AppCompatSpinner;->setPopupBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_8
    iget-object p1, v1, Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;->v:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-nez p1, :cond_9

    iget-object p1, p0, Loj/k;->m:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_9

    new-instance v1, Loj/h;

    invoke-direct {v1, p0, v3}, Loj/h;-><init>(Loj/k;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_9
    sget-object p1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result p1

    if-eqz p1, :cond_b

    sget-boolean p1, Lki/c;->a:Z

    invoke-static {}, Lki/b;->a()Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Loj/k;->o:Landroid/widget/TextView;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    :cond_a
    const-string p1, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams"

    invoke-static {v2, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0709bc

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-virtual {v2, p1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    :cond_b
    iget-object p1, p0, Loj/k;->m:Landroid/widget/LinearLayout;

    if-nez p1, :cond_c

    goto :goto_2

    :cond_c
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    iget-object p0, p0, Loj/k;->n:Landroidx/appcompat/widget/AppCompatSpinner;

    if-eqz p0, :cond_d

    invoke-virtual {p0, p2}, Landroid/widget/AdapterView;->setSelection(I)V

    :cond_d
    return-void
.end method

.method public final b()V
    .locals 7

    iget-object v0, p0, Loj/k;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lpj/f;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v5}, Lpj/f;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v0, p0, Loj/k;->q:Landroidx/appcompat/widget/SearchView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SearchView;->setIconified(Z)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/view/View;->setFocusable(I)V

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    if-ne v3, v2, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->requestFocusFromTouch()Z

    :cond_0
    iget-object v0, p0, Loj/k;->r:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_1
    iget-object v0, p0, Loj/k;->t:Landroid/view/inputmethod/InputMethodManager;

    iget-object p0, p0, Loj/k;->r:Landroid/widget/EditText;

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Loj/k;->i:Ljava/lang/String;

    return-object p0
.end method
