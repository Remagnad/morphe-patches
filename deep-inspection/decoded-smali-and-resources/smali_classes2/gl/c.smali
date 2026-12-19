.class public final Lgl/c;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/sec/android/app/launcher/AddItemActivity;

.field public final synthetic i:Landroid/graphics/drawable/BitmapDrawable;

.field public final synthetic j:Ljava/lang/CharSequence;

.field public final synthetic k:Landroid/content/Intent;

.field public final synthetic l:Landroid/os/UserHandle;

.field public final synthetic m:Landroid/content/pm/ShortcutInfo;


# direct methods
.method public constructor <init>(Lcom/sec/android/app/launcher/AddItemActivity;Landroid/graphics/drawable/BitmapDrawable;Ljava/lang/CharSequence;Landroid/content/Intent;Landroid/os/UserHandle;Landroid/content/pm/ShortcutInfo;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lgl/c;->h:Lcom/sec/android/app/launcher/AddItemActivity;

    iput-object p2, p0, Lgl/c;->i:Landroid/graphics/drawable/BitmapDrawable;

    iput-object p3, p0, Lgl/c;->j:Ljava/lang/CharSequence;

    iput-object p4, p0, Lgl/c;->k:Landroid/content/Intent;

    iput-object p5, p0, Lgl/c;->l:Landroid/os/UserHandle;

    iput-object p6, p0, Lgl/c;->m:Landroid/content/pm/ShortcutInfo;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    new-instance p1, Lgl/c;

    iget-object v1, p0, Lgl/c;->h:Lcom/sec/android/app/launcher/AddItemActivity;

    iget-object v2, p0, Lgl/c;->i:Landroid/graphics/drawable/BitmapDrawable;

    iget-object v3, p0, Lgl/c;->j:Ljava/lang/CharSequence;

    iget-object v4, p0, Lgl/c;->k:Landroid/content/Intent;

    iget-object v5, p0, Lgl/c;->l:Landroid/os/UserHandle;

    iget-object v6, p0, Lgl/c;->m:Landroid/content/pm/ShortcutInfo;

    move-object v0, p1

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lgl/c;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;Landroid/graphics/drawable/BitmapDrawable;Ljava/lang/CharSequence;Landroid/content/Intent;Landroid/os/UserHandle;Landroid/content/pm/ShortcutInfo;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lgl/c;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lgl/c;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lgl/c;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 32

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lgl/c;->e:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lgl/c;->h:Lcom/sec/android/app/launcher/AddItemActivity;

    iget-object v4, v2, Lcom/sec/android/app/launcher/AddItemActivity;->n:Lmm/j;

    invoke-virtual {v4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/HoneySharedData;

    const-string v5, "AddToHome"

    invoke-static {v4, v5}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    if-eqz v4, :cond_2

    new-instance v12, Lcom/honeyspace/sdk/source/entity/AddToHomeSharedEventData;

    new-instance v5, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-object v13, v5

    iget-object v2, v2, Lcom/sec/android/app/launcher/AddItemActivity;->o:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v14

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    move-object v15, v2

    iget-object v6, v0, Lgl/c;->i:Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v2, v6}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    move-object/from16 v16, v2

    iget-object v6, v0, Lgl/c;->j:Ljava/lang/CharSequence;

    invoke-direct {v2, v6}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    iget-object v2, v0, Lgl/c;->k:Landroid/content/Intent;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v27, v2

    const-string v6, "intent.toUri(0)"

    invoke-static {v2, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lgl/c;->l:Landroid/os/UserHandle;

    move-object/from16 v28, v2

    const-string v6, "userHandle"

    invoke-static {v2, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lgl/c;->m:Landroid/content/pm/ShortcutInfo;

    invoke-virtual {v2}, Landroid/content/pm/ShortcutInfo;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v29

    const/16 v30, 0x1ff8

    const/16 v31, 0x0

    invoke-direct/range {v13 .. v31}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/PersistableBundle;ILkotlin/jvm/internal/f;)V

    invoke-static {v5}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v9, "1072"

    const/4 v10, 0x6

    const/4 v11, 0x0

    move-object v5, v12

    invoke-direct/range {v5 .. v11}, Lcom/honeyspace/sdk/source/entity/AddToHomeSharedEventData;-><init>(Ljava/util/List;ZZLjava/lang/String;ILkotlin/jvm/internal/f;)V

    iput v3, v0, Lgl/c;->e:I

    invoke-interface {v4, v12, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
