.class public final Ljc/g1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public final synthetic i:Lcom/honeyspace/sdk/source/entity/BaseItem;

.field public final synthetic j:I

.field public final synthetic k:Z

.field public final synthetic l:Z


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lcom/honeyspace/sdk/source/entity/BaseItem;IZZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljc/g1;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object p2, p0, Ljc/g1;->i:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iput p3, p0, Ljc/g1;->j:I

    iput-boolean p4, p0, Ljc/g1;->k:Z

    iput-boolean p5, p0, Ljc/g1;->l:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Ljc/g1;

    iget-object v1, p0, Ljc/g1;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v2, p0, Ljc/g1;->i:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget v3, p0, Ljc/g1;->j:I

    iget-boolean v4, p0, Ljc/g1;->k:Z

    iget-boolean v5, p0, Ljc/g1;->l:Z

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Ljc/g1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lcom/honeyspace/sdk/source/entity/BaseItem;IZZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljc/g1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ljc/g1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ljc/g1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ljc/g1;->e:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    const/4 v3, 0x2

    const/4 v4, 0x1

    iget-object v5, p0, Ljc/g1;->i:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v6, p0, Ljc/g1;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v6, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    iput v4, p0, Ljc/g1;->e:I

    check-cast p1, Ldc/m;

    invoke-virtual {p1, v1, p0}, Ldc/m;->d(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    check-cast p1, Lfc/i;

    iget v1, p0, Ljc/g1;->j:I

    if-eqz p1, :cond_6

    instance-of v7, p1, Lfc/f;

    if-eqz v7, :cond_5

    move-object v7, p1

    check-cast v7, Lfc/f;

    iget-object v7, v7, Lfc/f;->j:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v8

    new-instance v9, Ljc/q;

    const/4 v10, 0x5

    invoke-direct {v9, v6, v10}, Ljc/q;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    invoke-virtual {v8, v9}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->setRemoveFolder(Lum/e;)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Map;->clear()V

    instance-of v8, v5, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v8, :cond_4

    move-object v8, v5

    check-cast v8, Lcom/honeyspace/sdk/source/entity/FolderItem;

    goto :goto_1

    :cond_4
    const/4 v8, 0x0

    :goto_1
    if-eqz v8, :cond_5

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v8

    if-eqz v8, :cond_5

    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v11

    invoke-interface {v11, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_5
    instance-of v7, p1, Lfc/d;

    if-eqz v7, :cond_8

    move-object v7, p1

    check-cast v7, Lfc/d;

    iget-object v7, v7, Lfc/d;->j:Lcom/honeyspace/sdk/source/entity/AppsButtonItem;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/AppsButtonItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v7

    iget-object v8, v6, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f13005c

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_3

    :cond_6
    instance-of p1, v5, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz p1, :cond_7

    new-instance p1, Lfc/e;

    move-object v7, v5

    check-cast v7, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-direct {p1, v7, v1}, Lfc/e;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;I)V

    goto :goto_3

    :cond_7
    instance-of p1, v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz p1, :cond_d

    new-instance p1, Lfc/c;

    move-object v7, v5

    check-cast v7, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-direct {p1, v7, v1}, Lfc/c;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;I)V

    :cond_8
    :goto_3
    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A()Z

    move-result v7

    if-nez v7, :cond_9

    return-object v2

    :cond_9
    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    instance-of v7, v7, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v7, :cond_a

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    const-string v8, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v7, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-static {v5, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v9

    invoke-virtual {v7, v9}, Lcom/honeyspace/sdk/source/entity/AppItem;->setRunningTaskId(I)V

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-static {v7, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v7, v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->setRunningTaskIdList(Ljava/util/ArrayList;)V

    :cond_a
    iget-object v5, v6, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-le v1, v7, :cond_b

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_b
    invoke-virtual {v6, v1, p1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->t(ILfc/i;)V

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/IconItem;->getDrag()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iput v3, p0, Ljc/g1;->e:I

    iget-object p1, v6, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->S:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-interface {p1, v2, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_c

    return-object v0

    :cond_c
    :goto_4
    iget-object v3, p0, Ljc/g1;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v4, 0x1

    iget-boolean v5, p0, Ljc/g1;->k:Z

    const/4 v6, 0x0

    iget-boolean v7, p0, Ljc/g1;->l:Z

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x34

    invoke-static/range {v3 .. v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    return-object v2

    :cond_d
    instance-of p0, v5, Lcom/honeyspace/sdk/source/entity/PendingItem;

    return-object v2
.end method
