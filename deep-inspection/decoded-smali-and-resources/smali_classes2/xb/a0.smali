.class public final Lxb/a0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lxb/m0;


# direct methods
.method public constructor <init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxb/a0;->h:Lxb/m0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lxb/a0;

    iget-object p0, p0, Lxb/a0;->h:Lxb/m0;

    invoke-direct {v0, p0, p2}, Lxb/a0;-><init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lxb/a0;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/OpenWidgetGlobalOptionsData;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lxb/a0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxb/a0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxb/a0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v1, v0, Lxb/a0;->e:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/OpenWidgetGlobalOptionsData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/OpenWidgetGlobalOptionsData;->getHoneyType()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/OpenWidgetGlobalOptionsData;->getHoneyType()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->RUNNINGTASKS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/OpenWidgetGlobalOptionsData;->getHoneyType()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->MORETASKS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/OpenWidgetGlobalOptionsData;->getHoney()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v0, v0, Lxb/a0;->h:Lxb/m0;

    :goto_1
    const/4 v3, 0x0

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->WIDGETLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    new-instance v2, Lcom/honeyspace/ui/common/data/WidgetListOption;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/OpenWidgetGlobalOptionsData;->getPackageName()Ljava/lang/String;

    move-result-object v7

    const/16 v18, 0x0

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/OpenWidgetGlobalOptionsData;->getType()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/OpenWidgetGlobalOptionsData;->getUserId()Landroid/os/UserHandle;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1e2

    const/16 v17, 0x0

    const/4 v8, 0x0

    move-object v6, v2

    invoke-direct/range {v6 .. v17}, Lcom/honeyspace/ui/common/data/WidgetListOption;-><init>(Ljava/lang/String;[ILcom/honeyspace/sdk/HoneyState;ZLandroid/os/UserHandle;Lkotlinx/coroutines/flow/MutableSharedFlow;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILkotlin/jvm/internal/f;)V

    invoke-static {v2}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    const/4 v7, 0x5

    move-object v2, v0

    move-object/from16 v8, v18

    invoke-static/range {v2 .. v8}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v1

    if-eqz v1, :cond_2

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1, v2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
