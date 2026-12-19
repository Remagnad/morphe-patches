.class public final Ll2/c;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Landroid/support/v4/media/n;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/support/v4/media/n;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ll2/c;->i:Landroid/support/v4/media/n;

    iput-object p2, p0, Ll2/c;->j:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Ll2/c;

    iget-object v1, p0, Ll2/c;->i:Landroid/support/v4/media/n;

    iget-object p0, p0, Ll2/c;->j:Ljava/lang/Object;

    invoke-direct {v0, v1, p0, p2}, Ll2/c;-><init>(Landroid/support/v4/media/n;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Ll2/c;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ll2/c;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ll2/c;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ll2/c;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    iget v0, v1, Ll2/c;->e:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    iget-object v5, v1, Ll2/c;->j:Ljava/lang/Object;

    iget-object v6, v1, Ll2/c;->i:Landroid/support/v4/media/n;

    const/4 v7, 0x2

    const/4 v8, 0x1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    if-eqz v0, :cond_2

    if-eq v0, v8, :cond_1

    if-ne v0, v7, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, v1, Ll2/c;->h:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v0, v1, Ll2/c;->h:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/flow/FlowCollector;

    iget-object v10, v6, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v10, Ljava/util/HashMap;

    invoke-virtual {v10, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_4

    iput-object v0, v1, Ll2/c;->h:Ljava/lang/Object;

    iput v8, v1, Ll2/c;->e:I

    invoke-interface {v0, v10, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v2, :cond_3

    return-object v2

    :cond_3
    :goto_0
    move-object v10, v0

    move-object v0, v3

    goto :goto_1

    :cond_4
    move-object v10, v0

    const/4 v0, 0x0

    :goto_1
    if-nez v0, :cond_a

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object v0, v5

    check-cast v0, Ln2/c;

    const-string v11, "key"

    invoke-static {v0, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v11, v6, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v11, Ll2/e;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v12, v0, Ln2/c;->h:Ljava/lang/String;

    invoke-static {v12}, Ldn/n;->s0(Ljava/lang/CharSequence;)Z

    move-result v13

    xor-int/2addr v13, v8

    const-string v15, "android.app.ApplicationPackageManager"

    const-string v4, "packageName"

    iget-object v11, v11, Ll2/e;->b:Lk2/f;

    iget v14, v0, Ln2/c;->i:I

    iget-object v0, v0, Ln2/c;->e:Ljava/lang/String;

    if-eqz v13, :cond_6

    invoke-static {v12}, Ldn/n;->s0(Ljava/lang/CharSequence;)Z

    move-result v13

    xor-int/2addr v13, v8

    if-eqz v13, :cond_6

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Landroid/content/ComponentName;

    invoke-direct {v4, v0, v12}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v11, v14, v0}, Lk2/f;->a(ILjava/lang/String;)Landroid/content/pm/PackageManager;

    move-result-object v13

    new-array v8, v7, [Ljava/lang/Class;

    const-class v17, Landroid/content/ComponentName;

    const/16 v18, 0x0

    aput-object v17, v8, v18

    sget-object v17, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v16, 0x1

    aput-object v17, v8, v16

    const-string v7, "semGetActivityIconForIconTray"

    invoke-static {v15, v7, v8}, Lk9/c;->U(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    if-eqz v7, :cond_5

    const/4 v8, 0x2

    new-array v15, v8, [Ljava/lang/Object;

    aput-object v4, v15, v18

    aput-object v9, v15, v16

    invoke-static {v13, v7, v15}, Lk9/c;->m0(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    instance-of v7, v4, Landroid/graphics/drawable/Drawable;

    if-eqz v7, :cond_5

    check-cast v4, Landroid/graphics/drawable/Drawable;

    goto :goto_2

    :cond_5
    const/4 v4, 0x0

    :goto_2
    if-nez v4, :cond_8

    new-instance v4, Landroid/content/ComponentName;

    invoke-direct {v4, v0, v12}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v11, v14, v0}, Lk2/f;->a(ILjava/lang/String;)Landroid/content/pm/PackageManager;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->getActivityIcon(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :cond_6
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v14, v0}, Lk2/f;->a(ILjava/lang/String;)Landroid/content/pm/PackageManager;

    move-result-object v4

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Class;

    const-class v12, Ljava/lang/String;

    const/4 v13, 0x0

    aput-object v12, v8, v13

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v16, 0x1

    aput-object v12, v8, v16

    const-string v12, "semGetApplicationIconForIconTray"

    invoke-static {v15, v12, v8}, Lk9/c;->U(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    if-eqz v8, :cond_7

    new-array v12, v7, [Ljava/lang/Object;

    aput-object v0, v12, v13

    aput-object v9, v12, v16

    invoke-static {v4, v8, v12}, Lk9/c;->m0(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    instance-of v7, v4, Landroid/graphics/drawable/Drawable;

    if-eqz v7, :cond_7

    check-cast v4, Landroid/graphics/drawable/Drawable;

    goto :goto_3

    :cond_7
    const/4 v4, 0x0

    :goto_3
    if-nez v4, :cond_8

    invoke-virtual {v11, v14, v0}, Lk2/f;->a(ILjava/lang/String;)Landroid/content/pm/PackageManager;

    move-result-object v4

    :try_start_1
    invoke-virtual {v4, v0}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_4
    move-object v4, v0

    goto :goto_5

    :catch_0
    const/4 v4, 0x0

    :cond_8
    :goto_5
    if-nez v4, :cond_9

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Ln0/g;->a:Ljava/lang/Object;

    iget-object v0, v11, Lk2/f;->e:Landroid/content/Context;

    const v4, 0x7f080378

    invoke-static {v0, v4}, Lo0/b;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-static {v4}, Lgi/k;->j(Ljava/lang/Object;)V

    :cond_9
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v11, Lk2/f;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f070555

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    const/4 v8, 0x7

    const/4 v9, 0x0

    :try_start_2
    invoke-static {v4, v9, v9, v8}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v8

    const/4 v9, 0x1

    invoke-static {v8, v7, v7, v9}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v7

    const-string v8, "createScaledBitmap(drawa\u2026iconSize, iconSize, true)"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v8, "context.resources"

    invoke-static {v0, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v8, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v8, v0, v7}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_1

    move-object v4, v8

    goto :goto_6

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_6
    iget-object v0, v6, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v5, 0x0

    iput-object v5, v1, Ll2/c;->h:Ljava/lang/Object;

    const/4 v5, 0x2

    iput v5, v1, Ll2/c;->e:I

    invoke-interface {v10, v4, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_a

    return-object v2

    :cond_a
    :goto_7
    return-object v3
.end method
