.class public final Lgl/d;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/sec/android/app/launcher/AddItemActivity;

.field public final synthetic i:Landroid/appwidget/AppWidgetProviderInfo;

.field public final synthetic j:[I

.field public final synthetic k:I


# direct methods
.method public constructor <init>(Lcom/sec/android/app/launcher/AddItemActivity;Landroid/appwidget/AppWidgetProviderInfo;[IILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lgl/d;->h:Lcom/sec/android/app/launcher/AddItemActivity;

    iput-object p2, p0, Lgl/d;->i:Landroid/appwidget/AppWidgetProviderInfo;

    iput-object p3, p0, Lgl/d;->j:[I

    iput p4, p0, Lgl/d;->k:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lgl/d;

    iget-object v1, p0, Lgl/d;->h:Lcom/sec/android/app/launcher/AddItemActivity;

    iget-object v2, p0, Lgl/d;->i:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v3, p0, Lgl/d;->j:[I

    iget v4, p0, Lgl/d;->k:I

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lgl/d;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;Landroid/appwidget/AppWidgetProviderInfo;[IILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lgl/d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lgl/d;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lgl/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 24

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lgl/d;->e:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lgl/d;->h:Lcom/sec/android/app/launcher/AddItemActivity;

    iget-object v2, v2, Lcom/sec/android/app/launcher/AddItemActivity;->n:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneySharedData;

    const-string v4, "AddWidgetAndShortcut"

    invoke-static {v2, v4}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    if-eqz v2, :cond_2

    new-instance v4, Lcom/honeyspace/sdk/source/entity/AddWidgetAndShortcutData;

    new-instance v6, Lcom/honeyspace/sdk/source/entity/PendingItem;

    move-object v5, v6

    const/4 v7, 0x0

    iget-object v8, v0, Lgl/d;->i:Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v9, v8, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    move-object v8, v9

    const-string v10, "providerInfo.provider"

    invoke-static {v9, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v10, v0, Lgl/d;->j:[I

    const/4 v9, 0x0

    aget v9, v10, v9

    aget v10, v10, v3

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    iget v3, v0, Lgl/d;->k:I

    move/from16 v16, v3

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x3be0

    const/16 v22, 0x0

    const/4 v3, -0x1

    move-object/from16 v23, v1

    move-object v1, v6

    move v6, v3

    invoke-direct/range {v5 .. v22}, Lcom/honeyspace/sdk/source/entity/PendingItem;-><init>(IZLandroid/content/ComponentName;IILandroid/os/UserHandle;IIIIILandroid/content/Intent;Landroid/content/pm/LauncherActivityInfo;Landroid/view/View;ZILkotlin/jvm/internal/f;)V

    invoke-direct {v4, v1, v3}, Lcom/honeyspace/sdk/source/entity/AddWidgetAndShortcutData;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;I)V

    const/4 v1, 0x1

    iput v1, v0, Lgl/d;->e:I

    invoke-interface {v2, v4, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, v23

    if-ne v0, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
