.class public final Lhb/n0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lcb/n;

.field public h:Lcom/honeyspace/sdk/source/entity/AppItem;

.field public i:I

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhb/n0;->k:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lhb/n0;

    iget-object p0, p0, Lhb/n0;->k:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    invoke-direct {v0, p0, p2}, Lhb/n0;-><init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lhb/n0;->j:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhb/n0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhb/n0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhb/n0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lhb/n0;->i:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v4, :cond_0

    iget-object v0, p0, Lhb/n0;->h:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v1, p0, Lhb/n0;->e:Lcb/n;

    iget-object p0, p0, Lhb/n0;->j:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lhb/n0;->j:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->getFolderItemId()I

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->getToBeSet()Ljava/lang/String;

    move-result-object v5

    const/4 v6, -0x1

    if-eq v1, v6, :cond_8

    iget-object v6, p0, Lhb/n0;->k:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    iget v7, v6, Lhb/i0;->i:I

    if-ne v1, v7, :cond_8

    if-nez v5, :cond_2

    goto/16 :goto_4

    :cond_2
    iget-object v1, v6, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcb/n;

    invoke-virtual {v8}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v9

    invoke-interface {v9}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v9

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->getChildItemId()I

    move-result v10

    if-ne v9, v10, :cond_4

    invoke-virtual {v8}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    instance-of v8, v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v8, :cond_4

    move v8, v4

    goto :goto_0

    :cond_4
    move v8, v3

    :goto_0
    if-eqz v8, :cond_3

    goto :goto_1

    :cond_5
    const/4 v7, 0x0

    :goto_1
    move-object v1, v7

    check-cast v1, Lcb/n;

    if-eqz v1, :cond_8

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->getChangeWorkspaceNeeded()Z

    move-result v7

    iget-object v8, v6, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->P0:Lcom/honeyspace/ui/common/model/ChangeDialer;

    if-eqz v7, :cond_6

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->getValue()I

    move-result v7

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p1

    invoke-virtual {v8, v7, p1}, Lcom/honeyspace/ui/common/model/ChangeDialer;->saveNeedToChangeWorkspacePref(ILcom/honeyspace/sdk/database/field/DisplayType;)V

    goto :goto_2

    :cond_6
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p1

    invoke-virtual {v8, p1}, Lcom/honeyspace/ui/common/model/ChangeDialer;->clearNeedToChangeWorkspacePref(Lcom/honeyspace/sdk/database/field/DisplayType;)V

    :goto_2
    invoke-virtual {v1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    const-string v7, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {p1, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v7

    new-instance v8, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-direct {v8, v5, v7}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-virtual {p1, v8}, Lcom/honeyspace/sdk/source/entity/AppItem;->setComponent(Lcom/honeyspace/sdk/source/entity/ComponentKey;)V

    iget-object v5, v6, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->x0:Lab/i;

    iget v7, v6, Lhb/i0;->i:I

    invoke-virtual {v5, v1, v7}, Lab/i;->b(Lcb/n;I)V

    iput-object v6, p0, Lhb/n0;->j:Ljava/lang/Object;

    iput-object v1, p0, Lhb/n0;->e:Lcb/n;

    iput-object p1, p0, Lhb/n0;->h:Lcom/honeyspace/sdk/source/entity/AppItem;

    iput v4, p0, Lhb/n0;->i:I

    invoke-static {v6, p1, p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->y1(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_7

    return-object v0

    :cond_7
    move-object v0, p1

    move-object p0, v6

    :goto_3
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->E0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    invoke-virtual {p1, v1}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->updateBadgeDirectly(Ljava/lang/Object;)V

    const-wide/16 v4, 0x0

    const/4 p1, 0x3

    invoke-static {p0, v4, v5, v3, p1}, Lhb/i0;->v1(Lhb/i0;JZI)V

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "ChangeDialer: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_8
    :goto_4
    return-object v2
.end method
