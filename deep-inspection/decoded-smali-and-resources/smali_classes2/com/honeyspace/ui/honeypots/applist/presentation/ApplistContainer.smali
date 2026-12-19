.class public final Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public i:Lcom/honeyspace/sdk/NavigationModeSource;

.field public j:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

.field public final k:Lmm/j;

.field public l:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "ApplistContainer"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->e:Ljava/lang/String;

    const/16 p2, 0xa

    invoke-static {p1, p2}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->k:Lmm/j;

    return-void
.end method

.method private final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->k:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method


# virtual methods
.method public final a(I)V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const/4 v1, 0x0

    const-string v2, "viewModel"

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A(I)Lha/e;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "resetLocateApp() id: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", item: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of p1, v0, Lha/c;

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->j:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.applist.presentation.AppListFastRecyclerViewAdapter"

    invoke-static {p1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lka/q;

    invoke-virtual {p1, v0}, Lka/q;->a(Lha/e;)Lcom/honeyspace/sdk/Honey;

    move-result-object p1

    if-eqz p1, :cond_1

    instance-of v0, p1, Lcom/honeyspace/sdk/ItemSearchable;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/honeyspace/sdk/ItemSearchable;

    invoke-interface {p1}, Lcom/honeyspace/sdk/ItemSearchable;->resetLocatedApp()V

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz p0, :cond_2

    const/4 p1, -0x1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->f1:I

    return-void

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 19

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-nez v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    const-string v4, "viewModel"

    const/4 v5, 0x0

    if-eqz v3, :cond_3

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v3, :cond_2

    iget v6, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->f1:I

    const/4 v7, -0x1

    if-eq v6, v7, :cond_3

    if-eqz v3, :cond_1

    invoke-virtual {v0, v6}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->a(I)V

    goto :goto_1

    :cond_1
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_2
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_3
    :goto_1
    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v3, :cond_10

    iget-object v4, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    instance-of v4, v4, Lcom/honeyspace/sdk/PopupFolderMode;

    if-eqz v4, :cond_6

    if-eqz p1, :cond_4

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    if-ne v4, v2, :cond_4

    move v4, v2

    goto :goto_2

    :cond_4
    move v4, v1

    :goto_2
    if-eqz v4, :cond_5

    iget-object v6, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v7, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x1fe

    const/16 v18, 0x0

    invoke-static/range {v6 .. v18}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    :cond_5
    move v3, v2

    goto :goto_3

    :cond_6
    move v3, v1

    :goto_3
    if-eqz v3, :cond_7

    return v2

    :cond_7
    if-eqz p1, :cond_8

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    :cond_8
    if-nez v5, :cond_9

    goto :goto_6

    :cond_9
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-nez v3, :cond_c

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getGestureActionInsets()Landroid/graphics/Insets;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Insets;->left:I

    int-to-float v4, v4

    cmpg-float v3, v3, v4

    if-ltz v3, :cond_b

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/common/ui/window/WindowBounds;->getGestureActionInsets()Landroid/graphics/Insets;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Insets;->right:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_a

    goto :goto_4

    :cond_a
    move v3, v1

    goto :goto_5

    :cond_b
    :goto_4
    move v3, v2

    :goto_5
    iput-boolean v3, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->l:Z

    goto :goto_7

    :cond_c
    :goto_6
    if-nez v5, :cond_d

    goto :goto_7

    :cond_d
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_e

    iget-boolean v3, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->l:Z

    if-eqz v3, :cond_e

    move v1, v2

    :cond_e
    :goto_7
    if-eqz v1, :cond_f

    return v2

    :cond_f
    invoke-super/range {p0 .. p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    :cond_10
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method

.method public getDescendantFocusability()I
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const/4 v1, 0x0

    const-string v2, "viewModel"

    if-eqz v0, :cond_5

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v4, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v3, Lcom/honeyspace/sdk/AppScreen$Select;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Select;

    invoke-static {v0, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_3

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->u0:Z

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    const/high16 p0, 0x60000

    return p0

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    :goto_2
    invoke-super {p0}, Landroid/view/ViewGroup;->getDescendantFocusability()I

    move-result p0

    return p0

    :cond_5
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " - visibility:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", alpha:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
