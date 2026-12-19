.class public final Ls9/h;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Landroid/content/ComponentName;

.field public h:I

.field public final synthetic i:Lu9/c;

.field public final synthetic j:Ls9/i0;


# direct methods
.method public constructor <init>(Lu9/c;Ls9/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ls9/h;->i:Lu9/c;

    iput-object p2, p0, Ls9/h;->j:Ls9/i0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Ls9/h;

    iget-object v0, p0, Ls9/h;->i:Lu9/c;

    iget-object p0, p0, Ls9/h;->j:Ls9/i0;

    invoke-direct {p1, v0, p0, p2}, Ls9/h;-><init>(Lu9/c;Ls9/i0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ls9/h;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ls9/h;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ls9/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ls9/h;->h:I

    iget-object v2, p0, Ls9/h;->j:Ls9/i0;

    const/4 v3, 0x1

    iget-object v4, p0, Ls9/h;->i:Lu9/c;

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    iget-object p0, p0, Ls9/h;->e:Landroid/content/ComponentName;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Landroid/content/ComponentName;

    iget-object v1, v4, Lu9/c;->E:Ljava/lang/String;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v5, v4, Lu9/c;->F:Ljava/lang/String;

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-direct {p1, v1, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v2, Ls9/i0;->h:Ls9/g;

    iget v5, v4, Lu9/c;->G:I

    iget-object v6, v2, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v6}, Ls9/e;->d()Z

    move-result v6

    iput-object p1, p0, Ls9/h;->e:Landroid/content/ComponentName;

    iput v3, p0, Ls9/h;->h:I

    invoke-virtual {v1, p1, v5, v6, p0}, Ls9/g;->a(Landroid/content/ComponentName;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    move-object v9, p1

    move-object p1, p0

    move-object p0, v9

    :goto_0
    check-cast p1, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    iget-object v0, v2, Ls9/i0;->k:Lw9/d;

    new-instance v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    sget-object v5, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    iget v6, v4, Lu9/c;->G:I

    invoke-virtual {v5, v6}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v5

    invoke-direct {v1, p0, v5}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v5

    goto :goto_1

    :cond_3
    move-object v5, p0

    :goto_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "context"

    iget-object v2, v2, Ls9/i0;->e:Landroid/content/Context;

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    :try_start_0
    sget-object v6, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->INSTANCE:Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;

    invoke-virtual {v6, v2, v1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->create(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    move-result-object v6

    if-eqz v6, :cond_7

    if-eqz v5, :cond_4

    new-instance v7, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-direct {v7, v8, v5}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    goto :goto_2

    :cond_4
    move-object v7, p0

    :goto_2
    if-eqz v7, :cond_6

    invoke-static {v2, v1}, Lw9/d;->f(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v8

    if-eqz v8, :cond_5

    sget-object v8, Lcom/honeyspace/ui/common/util/BitmapUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/BitmapUtils;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/BitmapUtils;->getGrayFilter()Landroid/graphics/ColorFilter;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :cond_5
    if-eqz v5, :cond_6

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {v6, v7, v8}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    goto :goto_3

    :cond_6
    move-object v6, p0

    :goto_3
    if-nez v6, :cond_a

    :cond_7
    if-eqz v5, :cond_8

    new-instance v6, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-direct {v6, v7, v5}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    goto :goto_4

    :cond_8
    move-object v6, p0

    :goto_4
    if-eqz v6, :cond_9

    invoke-static {v2, v1}, Lw9/d;->f(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v1

    if-eqz v1, :cond_a

    sget-object v1, Lcom/honeyspace/ui/common/util/BitmapUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/BitmapUtils;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/BitmapUtils;->getGrayFilter()Landroid/graphics/ColorFilter;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    :cond_9
    move-object v6, p0

    :cond_a
    :goto_5
    invoke-interface {v0, v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iput-object v0, v4, Lu9/c;->k:Lkotlinx/coroutines/flow/StateFlow;

    iget-object v0, v4, Lu9/c;->d:Ljava/lang/String;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_6

    :cond_b
    const/4 v3, 0x0

    :goto_6
    if-eqz v3, :cond_d

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object p0

    :cond_c
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_7

    :cond_d
    move-object p0, v0

    :cond_e
    :goto_7
    iput-object p0, v4, Lu9/c;->d:Ljava/lang/String;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
