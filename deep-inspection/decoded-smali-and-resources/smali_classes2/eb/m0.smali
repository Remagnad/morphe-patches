.class public final Leb/m0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Leb/o0;

.field public final synthetic i:Z

.field public final synthetic j:Z


# direct methods
.method public constructor <init>(Leb/o0;ZZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/m0;->h:Leb/o0;

    iput-boolean p2, p0, Leb/m0;->i:Z

    iput-boolean p3, p0, Leb/m0;->j:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Leb/m0;

    iget-boolean v0, p0, Leb/m0;->i:Z

    iget-boolean v1, p0, Leb/m0;->j:Z

    iget-object p0, p0, Leb/m0;->h:Leb/o0;

    invoke-direct {p1, p0, v0, v1, p2}, Leb/m0;-><init>(Leb/o0;ZZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/m0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/m0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/m0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Leb/m0;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Leb/m0;->h:Leb/o0;

    iget-object v1, p1, Leb/o0;->n:Lbb/g;

    if-eqz v1, :cond_5

    iget-object v1, v1, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v1, :cond_5

    iget-boolean v3, p0, Leb/m0;->i:Z

    if-eqz v3, :cond_4

    invoke-virtual {p1}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->v:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lhb/j0;

    invoke-virtual {p1}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_3

    if-eqz v4, :cond_3

    iget-object v5, p1, Leb/o0;->n:Lbb/g;

    if-eqz v5, :cond_2

    iget-object v6, v5, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    iget-object v3, v3, Lhb/j0;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6, v3}, Lcom/honeyspace/ui/common/iconview/IconView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    iget-object v5, v5, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    const-string v6, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier"

    invoke-static {v5, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    invoke-virtual {v5, v3}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->setIconWithBg(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->getFolderBackground()Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    move v1, v2

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_4

    invoke-virtual {p1}, Leb/o0;->n()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateIcon useCachedImage "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Leb/o0;->r()Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_4
    iput v2, p0, Leb/m0;->e:I

    iget-boolean v1, p0, Leb/m0;->j:Z

    invoke-virtual {p1, v1, p0}, Leb/o0;->B(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_5

    return-object v0

    :cond_5
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
