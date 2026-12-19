.class public final Ls9/j;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/f;


# instance fields
.field public e:Ljava/lang/String;

.field public h:Lkotlin/jvm/internal/z;

.field public i:I

.field public synthetic j:I

.field public synthetic k:Lc9/i0;

.field public final synthetic l:Lc9/w0;

.field public final synthetic m:Ls9/i0;


# direct methods
.method public constructor <init>(Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ls9/j;->l:Lc9/w0;

    iput-object p2, p0, Ls9/j;->m:Ls9/i0;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lc9/i0;

    check-cast p3, Lkotlin/coroutines/Continuation;

    new-instance v0, Ls9/j;

    iget-object v1, p0, Ls9/j;->l:Lc9/w0;

    iget-object p0, p0, Ls9/j;->m:Ls9/i0;

    invoke-direct {v0, v1, p0, p3}, Ls9/j;-><init>(Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;)V

    iput p1, v0, Ls9/j;->j:I

    iput-object p2, v0, Ls9/j;->k:Lc9/i0;

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {v0, p0}, Ls9/j;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 30

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ls9/j;->i:I

    iget-object v3, v0, Ls9/j;->m:Ls9/i0;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_1

    if-ne v2, v4, :cond_0

    iget v1, v0, Ls9/j;->j:I

    iget-object v2, v0, Ls9/j;->h:Lkotlin/jvm/internal/z;

    iget-object v4, v0, Ls9/j;->e:Ljava/lang/String;

    iget-object v0, v0, Ls9/j;->k:Lc9/i0;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v6, v0

    move v10, v1

    move-object v11, v4

    move-object/from16 v0, p1

    goto/16 :goto_1

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget v2, v0, Ls9/j;->j:I

    iget-object v6, v0, Ls9/j;->k:Lc9/i0;

    const-string v7, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppOptionsContent"

    invoke-static {v6, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v7, v6

    check-cast v7, Lc9/c;

    invoke-virtual {v6}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lkotlin/jvm/internal/z;

    invoke-direct {v9}, Lkotlin/jvm/internal/z;-><init>()V

    new-instance v10, Lc9/w0;

    iget-object v11, v0, Ls9/j;->l:Lc9/w0;

    iget-object v12, v11, Lc9/w0;->a:Ljava/lang/String;

    iget-object v11, v11, Lc9/w0;->b:Ljava/lang/String;

    invoke-direct {v10, v12, v11}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v10, v9, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iget-object v7, v7, Lc9/c;->m:Landroid/content/pm/ShortcutInfo;

    if-eqz v7, :cond_3

    new-instance v11, Lc9/w0;

    iget-object v12, v10, Lc9/w0;->b:Ljava/lang/String;

    iget-object v10, v10, Lc9/w0;->a:Ljava/lang/String;

    invoke-direct {v11, v10, v12}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7}, Landroid/content/pm/ShortcutInfo;->getPackage()Ljava/lang/String;

    move-result-object v10

    const-string v12, "info.`package`"

    invoke-static {v10, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v10, v11, Lc9/w0;->f:Ljava/lang/String;

    invoke-virtual {v7}, Landroid/content/pm/ShortcutInfo;->getActivity()Landroid/content/ComponentName;

    move-result-object v7

    if-eqz v7, :cond_2

    invoke-virtual {v7}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v7

    goto :goto_0

    :cond_2
    move-object v7, v5

    :goto_0
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v11, Lc9/w0;->g:Ljava/lang/String;

    new-instance v7, Landroid/content/ComponentName;

    iget-object v10, v11, Lc9/w0;->f:Ljava/lang/String;

    iget-object v12, v11, Lc9/w0;->g:Ljava/lang/String;

    invoke-direct {v7, v10, v12}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v7, v11, Lc9/w0;->j:Landroid/content/ComponentName;

    iput-object v11, v9, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    :cond_3
    iget-object v7, v3, Ls9/i0;->h:Ls9/g;

    iget-object v10, v9, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v10, Lc9/w0;

    iget-object v11, v3, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v11}, Ls9/e;->d()Z

    move-result v11

    iput-object v6, v0, Ls9/j;->k:Lc9/i0;

    iput-object v8, v0, Ls9/j;->e:Ljava/lang/String;

    iput-object v9, v0, Ls9/j;->h:Lkotlin/jvm/internal/z;

    iput v2, v0, Ls9/j;->j:I

    iput v4, v0, Ls9/j;->i:I

    iget-object v4, v3, Ls9/i0;->e:Landroid/content/Context;

    invoke-virtual {v7, v4, v10, v11, v0}, Ls9/g;->c(Landroid/content/Context;Lc9/w0;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_4

    return-object v1

    :cond_4
    move v10, v2

    move-object v11, v8

    move-object v2, v9

    :goto_1
    const/4 v8, 0x0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object v1

    goto :goto_2

    :cond_5
    move-object v1, v5

    :goto_2
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    iget-object v1, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v1, Lc9/w0;

    iget-object v9, v1, Lc9/w0;->a:Ljava/lang/String;

    iget-object v1, v3, Ls9/i0;->k:Lw9/d;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v5

    :cond_6
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v3, Ls9/i0;->e:Landroid/content/Context;

    invoke-static {v0, v5}, Lw9/d;->a(Landroid/content/Context;Landroid/graphics/Bitmap;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v18

    iget-object v0, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, Lc9/w0;

    iget-object v0, v0, Lc9/w0;->b:Ljava/lang/String;

    move-object/from16 v17, v0

    iget-object v0, v3, Ls9/i0;->s:Ls9/i;

    move-object/from16 v25, v0

    new-instance v0, Lu9/c;

    move-object v7, v0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    new-instance v1, Lr/b;

    move-object/from16 v28, v1

    invoke-direct {v1, v6, v3, v2, v10}, Lr/b;-><init>(Lc9/i0;Ls9/i0;Lkotlin/jvm/internal/z;I)V

    const v29, 0x6ff9e0

    invoke-direct/range {v7 .. v29}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    return-object v0
.end method
