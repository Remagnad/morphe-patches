.class public abstract Lse/r;
.super Landroidx/recyclerview/widget/t2;
.source "SourceFile"


# instance fields
.field public final e:Lmm/j;

.field public final h:Lmm/j;

.field public final i:Landroid/content/res/Resources;

.field public final j:Lre/a;

.field public final k:Lmm/j;

.field public final l:Loc/a;


# direct methods
.method public constructor <init>(Landroidx/databinding/ViewDataBinding;)V
    .locals 3

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/t2;-><init>(Landroid/view/View;)V

    new-instance v0, Lse/q;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lse/q;-><init>(Landroidx/databinding/ViewDataBinding;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lse/r;->e:Lmm/j;

    new-instance v0, Lse/q;

    const/4 v1, 0x2

    invoke-direct {v0, p1, v1}, Lse/q;-><init>(Landroidx/databinding/ViewDataBinding;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lse/r;->h:Lmm/j;

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "viewDataBinding.root.resources"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lse/r;->i:Landroid/content/res/Resources;

    new-instance v0, Lre/a;

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "viewDataBinding.root.context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lre/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lse/r;->j:Lre/a;

    new-instance v0, Lse/q;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lse/q;-><init>(Landroidx/databinding/ViewDataBinding;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lse/r;->k:Lmm/j;

    new-instance p1, Loc/a;

    invoke-direct {p1}, Loc/a;-><init>()V

    iput-object p1, p0, Lse/r;->l:Loc/a;

    return-void
.end method


# virtual methods
.method public abstract q(F)V
.end method

.method public abstract r(Lee/b;I)V
.end method

.method public s()Lre/a;
    .locals 0

    iget-object p0, p0, Lse/r;->j:Lre/a;

    return-object p0
.end method

.method public t()F
    .locals 2

    invoke-virtual {p0}, Lse/r;->s()Lre/a;

    move-result-object v0

    iget-object p0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v1, "itemView"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lre/a;->a(Landroid/view/View;F)F

    move-result p0

    return p0
.end method

.method public final u()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
    .locals 0

    iget-object p0, p0, Lse/r;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    return-object p0
.end method

.method public final v()Z
    .locals 1

    iget-object p0, p0, Lse/r;->k:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySharedData;

    const-string v0, "IsNewDex"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public w()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public x()V
    .locals 0

    return-void
.end method

.method public abstract y(IIIIILandroid/graphics/RectF;)V
.end method

.method public abstract z()V
.end method
