.class public Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$Companion;

.field private static final INVALID_PAGE:I = -0x1


# instance fields
.field private final currentState:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Lcom/honeyspace/sdk/HoneyState;",
            ">;"
        }
    .end annotation
.end field

.field private tabKeyCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->Companion:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v0}, Landroidx/lifecycle/MutableLiveData;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->currentState:Landroidx/lifecycle/MutableLiveData;

    return-void
.end method

.method private final getCellLayoutAt(Lcom/honeyspace/ui/common/FastRecyclerView;I)Lcom/honeyspace/ui/common/CellLayout;
    .locals 0

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    :goto_0
    instance-of p1, p0, Lcom/honeyspace/ui/common/CellLayout;

    if-nez p1, :cond_1

    instance-of p1, p0, Landroid/view/ViewGroup;

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_1
    check-cast p0, Lcom/honeyspace/ui/common/CellLayout;

    return-object p0
.end method

.method private final getFrViewParent(Landroid/view/View;)Lcom/honeyspace/ui/common/FastRecyclerView;
    .locals 0

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    instance-of p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/honeyspace/ui/common/FastRecyclerView;

    return-object p0

    :cond_0
    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private final getNextPageIndexOf(Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;)I
    .locals 0

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getPageContainer(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    if-ne p0, p1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    add-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private final getNextViewOf(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;)Landroid/view/View;
    .locals 0

    invoke-static {p1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getSortedChildren(Lcn/j;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p2

    if-lt p1, p2, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    :goto_0
    return-object p0
.end method

.method private final getPageContainer(Landroid/view/View;)Landroid/view/View;
    .locals 0

    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;

    if-nez p0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type android.view.View"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object p1, p0

    check-cast p1, Landroid/view/View;

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method private final getPreviousPageIndexOf(Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;)I
    .locals 0

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getPageContainer(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    :cond_0
    add-int/lit8 p0, p0, -0x1

    :goto_0
    return p0
.end method

.method private final getPreviousViewOf(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;)Landroid/view/View;
    .locals 0

    invoke-static {p1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getSortedChildren(Lcn/j;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    if-gez p1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    :goto_0
    return-object p0
.end method

.method private final getSortedChildren(Lcn/j;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/j;",
            ")",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$sortedChildren$1;->INSTANCE:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$sortedChildren$1;

    invoke-static {p1, p0}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p0

    const/4 p1, 0x2

    new-array p1, p1, [Lum/c;

    const/4 v0, 0x0

    sget-object v1, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$sortedChildren$2;->INSTANCE:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$sortedChildren$2;

    aput-object v1, p1, v0

    const/4 v0, 0x1

    sget-object v1, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$sortedChildren$3;->INSTANCE:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$sortedChildren$3;

    aput-object v1, p1, v0

    invoke-static {p1}, Lgi/k;->p([Lum/c;)Lcom/honeyspace/ui/common/widget/c;

    move-result-object p1

    new-instance v0, Lcn/i;

    invoke-direct {v0, p0, p1}, Lcn/i;-><init>(Lcn/j;Ljava/util/Comparator;)V

    invoke-static {v0}, Lcn/m;->H0(Lcn/j;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final onKeyPressDown(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v0, p0, Lcom/honeyspace/ui/common/CellLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v2, v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    if-nez v2, :cond_1

    return v1

    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    sget-object v1, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$onKeyPressDown$maxY$1;->INSTANCE:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$onKeyPressDown$maxY$1;

    invoke-static {p0, v1}, Lcn/m;->E0(Lcn/j;Lum/c;)Lcn/c;

    move-result-object p0

    sget-object v1, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$onKeyPressDown$$inlined$filterIsInstance$1;->INSTANCE:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$onKeyPressDown$$inlined$filterIsInstance$1;

    invoke-static {p0, v1}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p0

    new-instance v1, Lcn/f;

    invoke-direct {v1, p0}, Lcn/f;-><init>(Lcn/g;)V

    invoke-virtual {v1}, Lcn/f;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-virtual {v1}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getY()I

    move-result p0

    :cond_2
    :goto_0
    invoke-virtual {v1}, Lcn/f;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getY()I

    move-result v2

    if-ge p0, v2, :cond_2

    move p0, v2

    goto :goto_0

    :cond_3
    check-cast v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getY()I

    move-result v0

    if-lt v0, p0, :cond_4

    const/4 p0, 0x1

    goto :goto_1

    :cond_4
    invoke-virtual {p1, p2, p3}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    :goto_1
    return p0

    :cond_5
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method private final onKeyPressTab(Landroid/view/View;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/CellLayout;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    :cond_0
    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/common/CellLayout;

    invoke-direct {p0, v1, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getNextViewOf(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    return v2

    :cond_1
    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getFrViewParent(Landroid/view/View;)Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object p1

    if-nez p1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->currentState:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->tabKeyCallback:Lum/a;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    return v2

    :cond_3
    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getPageContainer(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->requestFocusToFirstViewIn(Lcom/honeyspace/ui/common/FastRecyclerView;I)V

    return v2
.end method

.method private final requestFocusToFirstViewIn(Lcom/honeyspace/ui/common/FastRecyclerView;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getCellLayoutAt(Lcom/honeyspace/ui/common/FastRecyclerView;I)Lcom/honeyspace/ui/common/CellLayout;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getSortedChildren(Lcn/j;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    return-void
.end method

.method private final requestFocusToLastViewIn(Lcom/honeyspace/ui/common/FastRecyclerView;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getCellLayoutAt(Lcom/honeyspace/ui/common/FastRecyclerView;I)Lcom/honeyspace/ui/common/CellLayout;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getSortedChildren(Lcn/j;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    return-void
.end method


# virtual methods
.method public final addTabKeyCallback(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "callBack"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->tabKeyCallback:Lum/a;

    return-void
.end method

.method public final getCurrentState()Landroidx/lifecycle/MutableLiveData;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/MutableLiveData<",
            "Lcom/honeyspace/sdk/HoneyState;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->currentState:Landroidx/lifecycle/MutableLiveData;

    return-object p0
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    if-nez p3, :cond_1

    return v0

    :cond_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-eqz v1, :cond_2

    return v0

    :cond_2
    const/16 v1, 0x3d

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eq p2, v1, :cond_3

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->onKeyPressRight(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {p1, v2}, Landroid/view/View;->playSoundEffect(I)V

    return v3

    :pswitch_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->onKeyPressLeft(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {p1, v3}, Landroid/view/View;->playSoundEffect(I)V

    return v3

    :pswitch_2
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->onKeyPressDown(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 p0, 0x4

    invoke-virtual {p1, p0}, Landroid/view/View;->playSoundEffect(I)V

    return v3

    :pswitch_3
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->onKeyPressUp(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 p0, 0x2

    invoke-virtual {p1, p0}, Landroid/view/View;->playSoundEffect(I)V

    return v3

    :cond_3
    invoke-virtual {p1, v2}, Landroid/view/View;->playSoundEffect(I)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->onKeyPressTab(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_4

    return v3

    :cond_4
    :goto_0
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onKeyPressLeft(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    const-string p2, "view"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "keyEvent"

    invoke-static {p3, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    instance-of p3, p2, Lcom/honeyspace/ui/common/CellLayout;

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return v0

    :cond_0
    move-object p3, p2

    check-cast p3, Lcom/honeyspace/ui/common/CellLayout;

    invoke-direct {p0, p3, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getPreviousViewOf(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    invoke-virtual {p1, v1}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return v1

    :cond_1
    check-cast p2, Landroid/view/View;

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getFrViewParent(Landroid/view/View;)Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object p1

    if-nez p1, :cond_2

    return v0

    :cond_2
    invoke-direct {p0, p1, p3}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getPreviousPageIndexOf(Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;)I

    move-result p2

    const/4 p3, -0x1

    if-ne p2, p3, :cond_3

    return v1

    :cond_3
    invoke-virtual {p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->requestFocusToLastViewIn(Lcom/honeyspace/ui/common/FastRecyclerView;I)V

    return v1
.end method

.method public onKeyPressRight(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    const-string p2, "view"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "keyEvent"

    invoke-static {p3, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    instance-of p3, p2, Lcom/honeyspace/ui/common/CellLayout;

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return v0

    :cond_0
    move-object p3, p2

    check-cast p3, Lcom/honeyspace/ui/common/CellLayout;

    invoke-direct {p0, p3, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getNextViewOf(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    invoke-virtual {p1, v1}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return v1

    :cond_1
    check-cast p2, Landroid/view/View;

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getFrViewParent(Landroid/view/View;)Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object p1

    if-nez p1, :cond_2

    return v0

    :cond_2
    invoke-direct {p0, p1, p3}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getNextPageIndexOf(Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;)I

    move-result p2

    const/4 p3, -0x1

    if-ne p2, p3, :cond_3

    return v1

    :cond_3
    invoke-virtual {p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->requestFocusToFirstViewIn(Lcom/honeyspace/ui/common/FastRecyclerView;I)V

    return v1
.end method

.method public onKeyPressUp(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "keyEvent"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method
