.class public final Ls9/m;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lc9/i0;

.field public final synthetic i:Ls9/i0;


# direct methods
.method public synthetic constructor <init>(ILc9/i0;Ls9/i0;)V
    .locals 0

    iput p1, p0, Ls9/m;->e:I

    iput-object p2, p0, Ls9/m;->h:Lc9/i0;

    iput-object p3, p0, Ls9/m;->i:Ls9/i0;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Lu9/c;)V
    .locals 32

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v1, p2

    iget v3, v0, Ls9/m;->e:I

    iget-object v4, v0, Ls9/m;->i:Ls9/i0;

    iget-object v0, v0, Ls9/m;->h:Lc9/i0;

    const-string v5, "cardItem"

    const-string v6, "v"

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    invoke-static {v2, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v8, -0x1

    new-instance v9, Landroidx/lifecycle/MutableLiveData;

    iget-object v3, v1, Lu9/c;->k:Lkotlinx/coroutines/flow/StateFlow;

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_0
    move-object v3, v5

    :goto_0
    invoke-direct {v9, v3}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v3, Landroidx/lifecycle/MutableLiveData;

    move-object v10, v3

    iget-object v1, v1, Lu9/c;->d:Ljava/lang/String;

    invoke-direct {v3, v1}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v11, 0x0

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    move-object v12, v1

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v3}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v13, 0x0

    new-instance v1, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object v14, v1

    const/4 v15, 0x0

    const/16 v16, 0x0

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

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x7fff

    const/16 v31, 0x0

    invoke-direct/range {v14 .. v31}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setIconSize(I)V

    new-instance v3, Landroidx/lifecycle/MutableLiveData;

    move-object v14, v3

    invoke-direct {v3, v1}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    new-instance v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-object/from16 v21, v1

    new-instance v3, Landroid/content/ComponentName;

    check-cast v0, Lc9/b;

    iget-object v6, v0, Lc9/b;->m:Ljava/lang/String;

    iget-object v7, v0, Lc9/b;->n:Ljava/lang/String;

    invoke-direct {v3, v6, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v6, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    iget v0, v0, Lc9/b;->o:I

    invoke-virtual {v6, v0}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v0

    invoke-direct {v1, v3, v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const v25, 0x1dfa8

    const/16 v26, 0x0

    new-instance v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    move-object v7, v0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-direct/range {v7 .. v26}, Lcom/honeyspace/sdk/source/entity/AppItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/ArrayList;ZIILkotlin/jvm/internal/f;)V

    iget-object v1, v4, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v1}, Ls9/e;->d()Z

    move-result v1

    iget-object v9, v4, Ls9/i0;->i:Ls9/e;

    if-eqz v1, :cond_1

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ly3/d;

    invoke-direct {v1}, Ly3/d;-><init>()V

    invoke-virtual {v1, v2, v0}, Ly3/d;->d(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/AppItem;)V

    goto :goto_3

    :cond_1
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    iget-object v1, v9, Ls9/e;->k:Lo9/h;

    iget-object v1, v1, Lo9/h;->a:Lo9/g;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Lo9/g;->a()Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    move-object v3, v1

    goto :goto_2

    :cond_3
    :goto_1
    move-object v3, v5

    :goto_2
    if-eqz v3, :cond_4

    new-instance v1, Ls9/c;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "view.context"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, v9, Ls9/e;->h:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-direct {v1, v4, v0, v5}, Ls9/c;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/AppItem;Lcom/honeyspace/sdk/database/HoneyDataSource;)V

    iget-object v0, v9, Ls9/e;->j:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/16 v7, 0x28

    const/4 v8, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v0 .. v8}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->showForIcon$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/sdk/Honey;Ljava/lang/String;ZZILjava/lang/Object;)V

    invoke-virtual {v9}, Ls9/e;->b()V

    sget-object v5, Lmm/n;->a:Lmm/n;

    :cond_4
    if-nez v5, :cond_5

    const-string v0, "showForIcon: invalid honeyPot"

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_5
    :goto_3
    return-void

    :goto_4
    invoke-static {v2, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lc9/i0;->i:Landroid/content/Intent;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "v.context"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v4, Ls9/i0;->i:Ls9/e;

    invoke-static {v0, v1, v2, v3}, Luh/a;->N(Lc9/i0;Landroid/content/Intent;Landroid/content/Context;Ls9/e;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ls9/m;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Landroid/view/View;

    check-cast p2, Lu9/c;

    invoke-virtual {p0, p1, p2}, Ls9/m;->a(Landroid/view/View;Lu9/c;)V

    return-object v0

    :goto_0
    check-cast p1, Landroid/view/View;

    check-cast p2, Lu9/c;

    invoke-virtual {p0, p1, p2}, Ls9/m;->a(Landroid/view/View;Lu9/c;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
