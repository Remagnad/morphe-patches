.class final Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.ui.common.QuickOptionUtilImpl$getStartDragJob$1$1"
    f = "QuickOptionUtilImpl.kt"
    i = {}
    l = {
        0x19b
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/QuickOptionUtilImpl;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->label:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v4, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v2}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getDownTouchRawPos$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Landroid/graphics/PointF;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$startDrag(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Landroid/graphics/PointF;)V

    sget-object v2, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging()Z

    move-result v2

    if-eqz v2, :cond_c

    iget-object v2, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v2}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getHoneyScreenManager$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v2

    sget-object v5, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne v2, v5, :cond_c

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v2

    const/4 v5, 0x0

    if-eqz v2, :cond_4

    iget-object v2, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v2}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getDragItem$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    instance-of v6, v2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v6, :cond_2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    goto :goto_0

    :cond_2
    move-object v2, v5

    :goto_0
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->isLocked()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-static {v2, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_4

    return-object v3

    :cond_4
    iget-object v2, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v2}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getCommonSettingsDataSource$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_7

    sget-object v6, Lcom/honeyspace/ui/common/util/EditLockPopup;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

    iget-object v1, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getScreen$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Landroid/view/ViewGroup;

    move-result-object v1

    const-string v2, "screen"

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    const-string v1, "screen.context"

    invoke-static {v7, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getScreen$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Landroid/view/ViewGroup;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v8

    const-string v0, "screen.rootView"

    invoke-static {v8, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/ui/common/util/EditLockPopup;->createAndShow$default(Lcom/honeyspace/ui/common/util/EditLockPopup;Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;ILjava/lang/Object;)V

    goto/16 :goto_4

    :cond_5
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_6
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_7
    iget-object v2, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v2}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getGlobalSettingsDataSource$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v2

    sget-object v5, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getREMOVE_ANIMATIONS()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v5

    invoke-interface {v2, v5}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_8

    goto :goto_2

    :cond_8
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v4, :cond_9

    iput v4, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->label:I

    const-wide/16 v4, 0x64

    invoke-static {v4, v5, v0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_9

    return-object v1

    :cond_9
    :goto_2
    iget-object v1, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getDragView$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_a

    iget-object v2, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v2}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getDragListener$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/quickoption/DragListener;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/honeyspace/sdk/quickoption/DragListener;->onChangeTargetScreen(Landroid/view/View;)V

    :cond_a
    iget-object v1, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getHoneyScreenManager$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/HomeScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Drag;

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x96

    const/4 v14, 0x0

    const/16 v15, 0x13a

    const/16 v16, 0x0

    invoke-static/range {v4 .. v16}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getSaLogging$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Lcom/honeyspace/common/log/SALogging;

    move-result-object v4

    iget-object v1, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getContext$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Landroid/content/Context;

    move-result-object v5

    iget-object v0, v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$getStartDragJob$1$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getFromFolder$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "403"

    goto :goto_3

    :cond_b
    const-string v0, "203"

    :goto_3
    move-object v6, v0

    const-string v7, "2036"

    const-wide/16 v8, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x30

    const/4 v13, 0x0

    invoke-static/range {v4 .. v13}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_c
    :goto_4
    return-object v3
.end method
