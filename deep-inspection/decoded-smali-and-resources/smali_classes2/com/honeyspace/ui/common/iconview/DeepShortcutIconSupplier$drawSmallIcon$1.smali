.class final Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->drawSmallIcon(Landroid/graphics/Canvas;Landroid/content/pm/ShortcutInfo;)V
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
    c = "com.honeyspace.ui.common.iconview.DeepShortcutIconSupplier$drawSmallIcon$1"
    f = "DeepShortcutIconSupplier.kt"
    i = {
        0x0
    }
    l = {
        0x83
    }
    m = "invokeSuspend"
    n = {
        "componentName"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $canvas:Landroid/graphics/Canvas;

.field final synthetic $shortcutInfo:Landroid/content/pm/ShortcutInfo;

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;


# direct methods
.method public constructor <init>(Landroid/content/pm/ShortcutInfo;Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;Landroid/graphics/Canvas;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/ShortcutInfo;",
            "Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;",
            "Landroid/graphics/Canvas;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->$shortcutInfo:Landroid/content/pm/ShortcutInfo;

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    iput-object p3, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->$canvas:Landroid/graphics/Canvas;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->$shortcutInfo:Landroid/content/pm/ShortcutInfo;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->$canvas:Landroid/graphics/Canvas;

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;-><init>(Landroid/content/pm/ShortcutInfo;Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;Landroid/graphics/Canvas;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 30

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->label:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const-string v4, "shortcutInfo.userHandle"

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_1

    if-ne v2, v5, :cond_0

    iget-object v1, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->L$0:Ljava/lang/Object;

    check-cast v1, Landroid/content/ComponentName;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v5, p1

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->$shortcutInfo:Landroid/content/pm/ShortcutInfo;

    const/4 v7, 0x0

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/content/pm/ShortcutInfo;->getActivity()Landroid/content/ComponentName;

    move-result-object v2

    goto :goto_0

    :cond_2
    move-object v2, v7

    :goto_0
    if-nez v2, :cond_3

    return-object v3

    :cond_3
    new-instance v15, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v8, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->$shortcutInfo:Landroid/content/pm/ShortcutInfo;

    invoke-virtual {v8}, Landroid/content/pm/ShortcutInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v8

    invoke-static {v8, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v15, v2, v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    sget-object v14, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {v14}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->isAttachable()Lum/c;

    move-result-object v8

    invoke-interface {v8, v15}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_6

    iget-object v1, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-static {v1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getLiveIconKey$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    move-result-object v1

    if-nez v1, :cond_4

    iget-object v1, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-static {v1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getView$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v1, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-virtual {v14, v15}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->createKey(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    move-result-object v5

    invoke-static {v1, v5}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$setLiveIconKey$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-static {v1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getLiveIconKey$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v5, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    new-instance v13, Lcom/honeyspace/sdk/source/entity/AppItem;

    move-object v8, v13

    const/4 v9, -0x1

    new-instance v11, Landroidx/lifecycle/MutableLiveData;

    move-object v10, v11

    invoke-direct {v11, v7}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v12, Landroidx/lifecycle/MutableLiveData;

    move-object v11, v12

    invoke-direct {v12, v7}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v12, 0x0

    new-instance v9, Landroidx/lifecycle/MutableLiveData;

    move-object/from16 v28, v13

    move-object v13, v9

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-direct {v9, v12}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v9, 0x0

    move-object v12, v14

    move-object v14, v9

    new-instance v9, Landroidx/lifecycle/MutableLiveData;

    move-object/from16 v29, v15

    move-object v15, v9

    invoke-direct {v9, v7}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const v26, 0x1dfa8

    const/16 v27, 0x0

    move-object/from16 v22, v29

    move-object v7, v12

    const/4 v9, -0x1

    const/4 v12, 0x0

    invoke-direct/range {v8 .. v27}, Lcom/honeyspace/sdk/source/entity/AppItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/ArrayList;ZIILkotlin/jvm/internal/f;)V

    invoke-static {v5}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getView$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/view/View;

    move-result-object v8

    move-object/from16 v9, v28

    invoke-virtual {v7, v9, v8}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->attach(Lcom/honeyspace/sdk/source/entity/AppItem;Landroid/view/View;)V

    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object v8

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->getType()Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->formatter()Ljava/time/format/DateTimeFormatter;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v1

    const-string v8, "it.type.formatter().format(now)"

    invoke-static {v1, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$setLiveIconLastUpdatedTime$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object v7, v14

    move-object/from16 v29, v15

    :goto_1
    iget-object v1, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-static {v1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getContext$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/content/Context;

    move-result-object v1

    move-object/from16 v8, v29

    invoke-virtual {v7, v1, v8}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->getIcon(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v5, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-static {v5}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getContext$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v7, "context.resources"

    invoke-static {v5, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v7, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v7, v5, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    goto :goto_5

    :cond_5
    iget-object v1, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-static {v1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getSystemDefaultIcon(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v7

    goto :goto_5

    :cond_6
    move-object v8, v15

    iget-object v7, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-static {v7}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getHoneySystemSource$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v7

    iput-object v2, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->L$0:Ljava/lang/Object;

    iput v5, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->label:I

    invoke-interface {v7, v8, v6, v0}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_7

    return-object v1

    :cond_7
    move-object v1, v2

    :goto_2
    check-cast v5, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz v5, :cond_9

    iget-object v2, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v5

    if-eqz v5, :cond_8

    new-instance v7, Landroid/graphics/drawable/BitmapDrawable;

    invoke-static {v2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getContext$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v8}, Lcom/honeyspace/common/utils/BitmapExtensionKt;->copyWithConfig(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-direct {v7, v2, v5}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    goto :goto_3

    :cond_8
    invoke-static {v2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getSystemDefaultIcon(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v2

    move-object v7, v2

    :goto_3
    if-eqz v7, :cond_9

    goto :goto_4

    :cond_9
    iget-object v2, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-static {v2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getSystemDefaultIcon(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v7

    :goto_4
    move-object v2, v1

    :goto_5
    iget-object v1, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-static {v1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getIconSize$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)I

    move-result v1

    int-to-float v1, v1

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v1, v5

    float-to-int v1, v1

    sget-object v5, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->INSTANCE:Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;

    iget-object v8, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-static {v8}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getContext$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/content/Context;

    move-result-object v8

    new-instance v9, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v10, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->$shortcutInfo:Landroid/content/pm/ShortcutInfo;

    invoke-virtual {v10}, Landroid/content/pm/ShortcutInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v10

    invoke-static {v10, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v9, v2, v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-virtual {v5, v8, v9}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->create(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    move-result-object v2

    if-eqz v2, :cond_b

    if-gtz v1, :cond_a

    goto :goto_6

    :cond_a
    invoke-virtual {v2, v7, v1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    :cond_b
    :goto_6
    iget-object v2, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-static {v2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getIconSize$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)I

    move-result v2

    sub-int/2addr v2, v1

    int-to-float v2, v2

    iget-object v4, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->$canvas:Landroid/graphics/Canvas;

    invoke-virtual {v4, v2, v2}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v7, v6, v6, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v0, v0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$drawSmallIcon$1;->$canvas:Landroid/graphics/Canvas;

    invoke-virtual {v7, v0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-object v3
.end method
