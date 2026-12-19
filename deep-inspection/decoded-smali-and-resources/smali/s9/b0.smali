.class public final Ls9/b0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/f;


# instance fields
.field public synthetic e:I

.field public synthetic h:Lc9/i0;

.field public final synthetic i:Lkotlin/jvm/internal/x;

.field public final synthetic j:Lc9/w0;

.field public final synthetic k:Ls9/i0;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/x;Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ls9/b0;->i:Lkotlin/jvm/internal/x;

    iput-object p2, p0, Ls9/b0;->j:Lc9/w0;

    iput-object p3, p0, Ls9/b0;->k:Ls9/i0;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lc9/i0;

    check-cast p3, Lkotlin/coroutines/Continuation;

    new-instance v0, Ls9/b0;

    iget-object v1, p0, Ls9/b0;->i:Lkotlin/jvm/internal/x;

    iget-object v2, p0, Ls9/b0;->j:Lc9/w0;

    iget-object p0, p0, Ls9/b0;->k:Ls9/i0;

    invoke-direct {v0, v1, v2, p0, p3}, Ls9/b0;-><init>(Lkotlin/jvm/internal/x;Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;)V

    iput p1, v0, Ls9/b0;->e:I

    iput-object p2, v0, Ls9/b0;->h:Lc9/i0;

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {v0, p0}, Ls9/b0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 30

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget v9, v0, Ls9/b0;->e:I

    iget-object v1, v0, Ls9/b0;->h:Lc9/i0;

    instance-of v2, v1, Lc9/t;

    if-eqz v2, :cond_0

    const/16 v3, 0xb

    :goto_0
    move v7, v3

    goto :goto_1

    :cond_0
    instance-of v3, v1, Lc9/c;

    if-eqz v3, :cond_1

    const/16 v3, 0x12

    goto :goto_0

    :cond_1
    const/16 v3, 0xc

    goto :goto_0

    :goto_1
    instance-of v3, v1, Lc9/c;

    iget-object v4, v0, Ls9/b0;->k:Ls9/i0;

    const/4 v5, 0x0

    if-eqz v3, :cond_2

    move-object v6, v1

    check-cast v6, Lc9/c;

    iget-object v6, v6, Lc9/c;->m:Landroid/content/pm/ShortcutInfo;

    if-eqz v6, :cond_2

    iget-object v8, v4, Ls9/i0;->l:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-interface {v8, v6}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->getShortcutIcon(Landroid/content/pm/ShortcutInfo;)Landroid/graphics/Bitmap;

    move-result-object v6

    goto :goto_2

    :cond_2
    move-object v6, v5

    :goto_2
    const/4 v8, 0x0

    const/4 v10, 0x2

    if-eqz v3, :cond_3

    move v3, v8

    goto :goto_3

    :cond_3
    move v3, v10

    :goto_3
    iget-object v11, v0, Ls9/b0;->i:Lkotlin/jvm/internal/x;

    iput v3, v11, Lkotlin/jvm/internal/x;->e:I

    if-eqz v2, :cond_4

    move/from16 v26, v10

    goto :goto_4

    :cond_4
    move/from16 v26, v8

    :goto_4
    iget-object v3, v0, Ls9/b0;->j:Lc9/w0;

    iget-object v8, v3, Lc9/w0;->a:Ljava/lang/String;

    invoke-virtual {v1}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v10

    if-eqz v6, :cond_5

    iget-object v0, v4, Ls9/i0;->k:Lw9/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v4, Ls9/i0;->e:Landroid/content/Context;

    invoke-static {v0, v6}, Lw9/d;->a(Landroid/content/Context;Landroid/graphics/Bitmap;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    move-object/from16 v17, v0

    goto :goto_5

    :cond_5
    move-object/from16 v17, v5

    :goto_5
    instance-of v0, v1, Lc9/c;

    if-eqz v0, :cond_6

    move-object/from16 v18, v5

    goto :goto_6

    :cond_6
    iget-object v0, v1, Lc9/i0;->g:Landroid/net/Uri;

    move-object/from16 v18, v0

    :goto_6
    invoke-virtual {v1}, Lc9/i0;->c()I

    move-result v20

    iget-object v0, v3, Lc9/w0;->b:Ljava/lang/String;

    move-object/from16 v16, v0

    iget-object v0, v4, Ls9/i0;->s:Ls9/i;

    move-object/from16 v24, v0

    new-instance v29, Lu9/c;

    move-object/from16 v6, v29

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0x0

    new-instance v0, Ls9/n;

    move-object/from16 v27, v0

    const/4 v5, 0x4

    move-object v2, v4

    move v4, v9

    invoke-direct/range {v0 .. v5}, Ls9/n;-><init>(Lc9/i0;Ls9/i0;Lc9/w0;II)V

    const v28, 0x2fb1f0

    invoke-direct/range {v6 .. v28}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    return-object v29
.end method
