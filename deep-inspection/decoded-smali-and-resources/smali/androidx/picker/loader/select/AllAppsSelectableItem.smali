.class public Landroidx/picker/loader/select/AllAppsSelectableItem;
.super Landroidx/picker/loader/select/SelectableItem;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/DisposableHandle;


# instance fields
.field private disposableHandle:Lkotlinx/coroutines/DisposableHandle;

.field private final selectableItemList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/picker/loader/select/SelectableItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Lum/c;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroidx/picker/loader/select/SelectableItem;",
            ">;",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "selectableItemList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onUpdated"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 4
    :cond_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/picker/loader/select/SelectableItem;

    .line 5
    invoke-virtual {v1}, Landroidx/picker/loader/select/SelectableItem;->isSelected()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    new-instance v1, Landroidx/picker/features/observable/a;

    invoke-direct {v1, v0}, Landroidx/picker/features/observable/a;-><init>(Z)V

    invoke-direct {p0, v1, p2}, Landroidx/picker/loader/select/SelectableItem;-><init>(Landroidx/picker/features/observable/b;Lum/c;)V

    .line 6
    invoke-static {p1}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/loader/select/AllAppsSelectableItem;->selectableItemList:Ljava/util/List;

    .line 7
    invoke-direct {p0}, Landroidx/picker/loader/select/AllAppsSelectableItem;->bindSelectableItemList()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Lum/c;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 1
    sget-object p2, Lt/f;->l:Lt/f;

    .line 2
    :cond_0
    invoke-direct {p0, p1, p2}, Landroidx/picker/loader/select/AllAppsSelectableItem;-><init>(Ljava/util/List;Lum/c;)V

    return-void
.end method

.method public static final synthetic access$getSelectableItemList$p(Landroidx/picker/loader/select/AllAppsSelectableItem;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Landroidx/picker/loader/select/AllAppsSelectableItem;->selectableItemList:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$updateAllAppsStatus(Landroidx/picker/loader/select/AllAppsSelectableItem;)V
    .locals 0

    invoke-direct {p0}, Landroidx/picker/loader/select/AllAppsSelectableItem;->updateAllAppsStatus()V

    return-void
.end method

.method private final bindSelectableItemList()V
    .locals 7

    iget-object v0, p0, Landroidx/picker/loader/select/AllAppsSelectableItem;->disposableHandle:Lkotlinx/coroutines/DisposableHandle;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    :cond_0
    new-instance v0, Lm2/b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lm2/b;-><init>(Landroidx/picker/loader/select/AllAppsSelectableItem;I)V

    invoke-virtual {p0, v0}, Landroidx/picker/loader/select/SelectableItem;->registerAfterChangeUpdateListener(Lum/c;)Lkotlinx/coroutines/DisposableHandle;

    move-result-object v0

    iget-object v2, p0, Landroidx/picker/loader/select/AllAppsSelectableItem;->selectableItemList:Ljava/util/List;

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/picker/loader/select/SelectableItem;

    new-instance v5, Lm2/b;

    const/4 v6, 0x1

    invoke-direct {v5, p0, v6}, Lm2/b;-><init>(Landroidx/picker/loader/select/AllAppsSelectableItem;I)V

    invoke-virtual {v4, v5}, Landroidx/picker/loader/select/SelectableItem;->registerAfterChangeUpdateListener(Lum/c;)Lkotlinx/coroutines/DisposableHandle;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance v2, Lm2/a;

    invoke-direct {v2, v0, v3, v1}, Lm2/a;-><init>(Lkotlinx/coroutines/DisposableHandle;Ljava/util/ArrayList;I)V

    iput-object v2, p0, Landroidx/picker/loader/select/AllAppsSelectableItem;->disposableHandle:Lkotlinx/coroutines/DisposableHandle;

    return-void
.end method

.method private static final bindSelectableItemList$lambda-4(Lkotlinx/coroutines/DisposableHandle;Ljava/util/List;)V
    .locals 1

    const-string v0, "$disposable1"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$disposableHandleList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlinx/coroutines/DisposableHandle;

    invoke-interface {p1}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static synthetic d(Lkotlinx/coroutines/DisposableHandle;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1}, Landroidx/picker/loader/select/AllAppsSelectableItem;->bindSelectableItemList$lambda-4(Lkotlinx/coroutines/DisposableHandle;Ljava/util/List;)V

    return-void
.end method

.method private final updateAllAppsStatus()V
    .locals 3

    iget-object v0, p0, Landroidx/picker/loader/select/AllAppsSelectableItem;->selectableItemList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Landroidx/picker/loader/select/AllAppsSelectableItem;->selectableItemList:Ljava/util/List;

    instance-of v1, v0, Ljava/util/Collection;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/picker/loader/select/SelectableItem;

    invoke-virtual {v1}, Landroidx/picker/loader/select/SelectableItem;->isSelected()Z

    move-result v1

    if-nez v1, :cond_2

    const/4 v2, 0x0

    :cond_3
    :goto_0
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/picker/features/observable/ObservableProperty;->setValueSilence(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public dispose()V
    .locals 0

    iget-object p0, p0, Landroidx/picker/loader/select/AllAppsSelectableItem;->disposableHandle:Lkotlinx/coroutines/DisposableHandle;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    :cond_0
    return-void
.end method

.method public final reset(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroidx/picker/loader/select/SelectableItem;",
            ">;)V"
        }
    .end annotation

    const-string v0, "dataList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/picker/loader/select/AllAppsSelectableItem;->selectableItemList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-direct {p0}, Landroidx/picker/loader/select/AllAppsSelectableItem;->bindSelectableItemList()V

    return-void
.end method
