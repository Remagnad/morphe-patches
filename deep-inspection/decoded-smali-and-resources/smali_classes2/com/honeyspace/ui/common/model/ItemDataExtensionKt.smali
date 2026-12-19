.class public final Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final synthetic access$toDeepShortcut$getShortcutInfo(Landroid/content/Intent;Landroid/os/UserHandle;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toDeepShortcut$getShortcutInfo(Landroid/content/Intent;Landroid/os/UserHandle;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final getDeepShortcutProfileId(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "profileIds"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static final toApp(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Lum/c;ZZZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            "Lcom/honeyspace/ui/common/model/AppItemCreator;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;",
            "Lum/c;",
            "ZZZZ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/sdk/source/entity/AppItem;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object v0, p5

    .line 7
    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_4

    .line 8
    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    if-eqz v0, :cond_1

    const-string v1, "component is null"

    .line 9
    invoke-interface {p5, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v2

    :cond_2
    move-object v3, p1

    move-object v4, p0

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move/from16 v8, p6

    move/from16 v9, p7

    .line 10
    invoke-virtual/range {v3 .. v9}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getValidComponentKey(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZZ)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    if-nez v0, :cond_3

    return-object v2

    .line 11
    :cond_3
    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v1

    move p2, v1

    move-object p3, p0

    move-object p4, v0

    move/from16 p5, p8

    move/from16 p6, p9

    move-object/from16 p7, p10

    .line 12
    invoke-virtual/range {p1 .. p7}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create(ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 13
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Failed requirement."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final toApp(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Lum/c;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            "Lcom/honeyspace/ui/common/model/AppItemCreator;",
            "Lum/c;",
            "ZZ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/sdk/source/entity/AppItem;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    if-eqz p2, :cond_1

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "component is null"

    invoke-interface {p2, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v2

    .line 4
    new-instance v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_2

    const-string p2, ""

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v0

    invoke-direct {v4, p2, v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    move-object v1, p1

    move-object v3, p0

    move v5, p3

    move v6, p4

    move-object v7, p5

    .line 5
    invoke-virtual/range {v1 .. v7}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create(ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 6
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Failed requirement."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic toApp$default(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Lum/c;ZZZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 13

    move/from16 v0, p11

    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    move-object v7, v1

    goto :goto_0

    :cond_0
    move-object/from16 v7, p5

    :goto_0
    and-int/lit8 v1, v0, 0x20

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move v8, v2

    goto :goto_1

    :cond_1
    move/from16 v8, p6

    :goto_1
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    move v9, v1

    goto :goto_2

    :cond_2
    move/from16 v9, p7

    :goto_2
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_3

    move v10, v2

    goto :goto_3

    :cond_3
    move/from16 v10, p8

    :goto_3
    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_4

    move v11, v2

    goto :goto_4

    :cond_4
    move/from16 v11, p9

    :goto_4
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v12, p10

    .line 2
    invoke-static/range {v2 .. v12}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toApp(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Lum/c;ZZZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic toApp$default(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Lum/c;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 6

    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_0

    const/4 p2, 0x0

    :cond_0
    move-object v2, p2

    and-int/lit8 p2, p6, 0x4

    const/4 p7, 0x0

    if-eqz p2, :cond_1

    move v3, p7

    goto :goto_0

    :cond_1
    move v3, p3

    :goto_0
    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_2

    move v4, p7

    goto :goto_1

    :cond_2
    move v4, p4

    :goto_1
    move-object v0, p0

    move-object v1, p1

    move-object v5, p5

    .line 1
    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toApp(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Lum/c;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final toDeepShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lcom/honeyspace/sdk/source/PackageSource;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            "Landroid/content/Context;",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
            "Lcom/honeyspace/sdk/source/AppTimerDataSource;",
            "Lcom/honeyspace/sdk/source/PackageSource;",
            "Lum/c;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/sdk/source/entity/ShortcutItem;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    instance-of v4, v3, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;

    if-eqz v4, :cond_0

    move-object v4, v3

    check-cast v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;

    iget v5, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->label:I

    const/high16 v6, -0x80000000

    and-int v7, v5, v6

    if-eqz v7, :cond_0

    sub-int/2addr v5, v6

    iput v5, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;

    invoke-direct {v4, v3}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v3, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    iget v6, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->label:I

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    if-eqz v6, :cond_3

    if-eq v6, v7, :cond_2

    if-ne v6, v9, :cond_1

    iget-object v0, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$3:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconState;

    iget-object v1, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$2:Ljava/lang/Object;

    check-cast v1, Lum/c;

    iget-object v2, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$1:Ljava/lang/Object;

    check-cast v2, Landroid/content/Context;

    iget-object v4, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-static {v3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_9

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$7:Ljava/lang/Object;

    check-cast v0, Landroid/os/UserHandle;

    iget-object v1, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$6:Ljava/lang/Object;

    check-cast v1, Landroid/content/Intent;

    iget-object v2, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$5:Ljava/lang/Object;

    check-cast v2, Lum/c;

    iget-object v6, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$4:Ljava/lang/Object;

    check-cast v6, Lcom/honeyspace/sdk/source/PackageSource;

    iget-object v11, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$3:Ljava/lang/Object;

    check-cast v11, Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v12, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$2:Ljava/lang/Object;

    check-cast v12, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v13, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$1:Ljava/lang/Object;

    check-cast v13, Landroid/content/Context;

    iget-object v14, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$0:Ljava/lang/Object;

    check-cast v14, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-static {v3}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v34, v1

    move-object v1, v0

    move-object v0, v11

    move-object v11, v14

    move-object v14, v3

    move-object/from16 v3, v34

    goto/16 :goto_2

    :cond_3
    invoke-static {v3}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v3

    sget-object v6, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v3, v6, :cond_4

    move v3, v7

    goto :goto_1

    :cond_4
    move v3, v8

    :goto_1
    if-eqz v3, :cond_21

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_6

    if-eqz v2, :cond_5

    const-string v0, "intent is null"

    invoke-interface {v2, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    return-object v10

    :cond_6
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v8}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v3
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    sget-object v6, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v11

    invoke-virtual {v6, v11}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v6

    sget-object v11, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v11, v0}, Lcom/honeyspace/common/utils/BnrUtils;->isFirstRestore(Landroid/content/Context;)Z

    move-result v11

    if-nez v11, :cond_8

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v11

    sget-object v12, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v12

    if-ne v11, v12, :cond_8

    if-eqz v2, :cond_7

    const-string v0, "bind DeepShortcut failed by firstRestore fail"

    invoke-interface {v2, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    return-object v10

    :cond_8
    move-object/from16 v11, p0

    iput-object v11, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$0:Ljava/lang/Object;

    iput-object v0, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$1:Ljava/lang/Object;

    iput-object v1, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$2:Ljava/lang/Object;

    move-object/from16 v12, p3

    iput-object v12, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$3:Ljava/lang/Object;

    move-object/from16 v13, p4

    iput-object v13, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$4:Ljava/lang/Object;

    iput-object v2, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$5:Ljava/lang/Object;

    iput-object v3, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$6:Ljava/lang/Object;

    iput-object v6, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$7:Ljava/lang/Object;

    iput v7, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->label:I

    invoke-static {v3, v6, v1, v4}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toDeepShortcut$getShortcutInfo(Landroid/content/Intent;Landroid/os/UserHandle;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v14

    if-ne v14, v5, :cond_9

    return-object v5

    :cond_9
    move-object/from16 v34, v13

    move-object v13, v0

    move-object v0, v12

    move-object v12, v1

    move-object v1, v6

    move-object/from16 v6, v34

    :goto_2
    check-cast v14, Landroid/content/pm/ShortcutInfo;

    if-eqz v3, :cond_c

    invoke-virtual {v3}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_c

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v7, v16

    check-cast v7, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v7, v15, v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v7

    if-eqz v7, :cond_a

    goto :goto_4

    :cond_a
    const/4 v7, 0x1

    goto :goto_3

    :cond_b
    move-object/from16 v16, v10

    :goto_4
    check-cast v16, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-object/from16 v6, v16

    goto :goto_5

    :cond_c
    move-object v6, v10

    :goto_5
    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v7

    sget-object v15, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v15}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v8

    const-class v9, Landroid/os/UserManager;

    if-ne v7, v8, :cond_d

    move-object v0, v15

    goto :goto_7

    :cond_d
    if-eqz v14, :cond_e

    invoke-virtual {v14}, Landroid/content/pm/ShortcutInfo;->isEnabled()Z

    move-result v7

    if-nez v7, :cond_e

    const/4 v7, 0x1

    goto :goto_6

    :cond_e
    const/4 v7, 0x0

    :goto_6
    if-eqz v7, :cond_f

    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->DISABLED:Lcom/honeyspace/sdk/source/entity/IconState;

    goto :goto_7

    :cond_f
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v7

    invoke-static {v1, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_10

    invoke-virtual {v13, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/os/UserManager;

    invoke-virtual {v7, v1}, Landroid/os/UserManager;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result v7

    if-eqz v7, :cond_10

    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->APP_SUSPENDED:Lcom/honeyspace/sdk/source/entity/IconState;

    goto :goto_7

    :cond_10
    if-eqz v6, :cond_11

    invoke-interface {v0, v6}, Lcom/honeyspace/sdk/source/AppTimerDataSource;->getIconState(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/sdk/source/entity/IconState;

    move-result-object v0

    goto :goto_7

    :cond_11
    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    :goto_7
    if-nez v14, :cond_1b

    if-eq v0, v15, :cond_1b

    invoke-virtual {v13, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/UserManager;

    invoke-virtual {v6, v1}, Landroid/os/UserManager;->isUserUnlocked(Landroid/os/UserHandle;)Z

    move-result v7

    if-eqz v7, :cond_18

    if-eqz v3, :cond_12

    invoke-virtual {v3}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v6

    goto :goto_8

    :cond_12
    move-object v6, v10

    :goto_8
    if-eqz v6, :cond_16

    invoke-interface {v12, v6, v1}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->updateShortcutList(Ljava/lang/String;Landroid/os/UserHandle;)V

    iput-object v11, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$0:Ljava/lang/Object;

    iput-object v13, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$1:Ljava/lang/Object;

    iput-object v2, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$2:Ljava/lang/Object;

    iput-object v0, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$3:Ljava/lang/Object;

    iput-object v10, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$4:Ljava/lang/Object;

    iput-object v10, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$5:Ljava/lang/Object;

    iput-object v10, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$6:Ljava/lang/Object;

    iput-object v10, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->L$7:Ljava/lang/Object;

    const/4 v6, 0x2

    iput v6, v4, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$1;->label:I

    invoke-static {v3, v1, v12, v4}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toDeepShortcut$getShortcutInfo(Landroid/content/Intent;Landroid/os/UserHandle;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v5, :cond_13

    return-object v5

    :cond_13
    move-object v1, v2

    move-object v4, v11

    move-object v2, v13

    :goto_9
    move-object v14, v3

    check-cast v14, Landroid/content/pm/ShortcutInfo;

    if-nez v14, :cond_15

    if-eqz v1, :cond_14

    const-string v0, "shortcut info is null"

    invoke-interface {v1, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    return-object v10

    :cond_15
    move-object v13, v2

    move-object v11, v4

    goto :goto_a

    :cond_16
    if-eqz v2, :cond_17

    const-string v0, "shortcut info and packageName are null"

    invoke-interface {v2, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_17
    return-object v10

    :cond_18
    invoke-virtual {v6}, Landroid/os/UserManager;->getUserProfiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    if-eqz v2, :cond_19

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "shortcut user is not exist "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    return-object v10

    :cond_1a
    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->USER_LOCKED:Lcom/honeyspace/sdk/source/entity/IconState;

    :cond_1b
    :goto_a
    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v16

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_1c

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    goto :goto_b

    :cond_1c
    move-object v1, v10

    :goto_b
    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v2, v1}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    if-eqz v14, :cond_1d

    invoke-virtual {v14}, Landroid/content/pm/ShortcutInfo;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object v3

    if-nez v3, :cond_1e

    :cond_1d
    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v3

    :cond_1e
    invoke-direct {v1, v3}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v29

    invoke-static/range {v29 .. v29}, Lgi/k;->j(Ljava/lang/Object;)V

    sget-object v3, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v30

    new-instance v3, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v3, v0}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    if-eqz v14, :cond_1f

    invoke-virtual {v14}, Landroid/content/pm/ShortcutInfo;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v10

    :cond_1f
    move-object/from16 v31, v10

    new-instance v0, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-object v15, v0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v32, 0x1ef8

    const/16 v33, 0x0

    move-object/from16 v17, v2

    move-object/from16 v18, v1

    move-object/from16 v24, v3

    invoke-direct/range {v15 .. v33}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/PersistableBundle;ILkotlin/jvm/internal/f;)V

    return-object v0

    :catch_0
    if-eqz v2, :cond_20

    const-string v0, "invalid shortcut intent"

    invoke-interface {v2, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_20
    return-object v10

    :cond_21
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Failed requirement."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic toDeepShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lcom/honeyspace/sdk/source/PackageSource;Lum/c;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 7

    and-int/lit8 p7, p7, 0x10

    if-eqz p7, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, p6

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toDeepShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lcom/honeyspace/sdk/source/PackageSource;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static final toDeepShortcut$getShortcutInfo(Landroid/content/Intent;Landroid/os/UserHandle;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            "Landroid/os/UserHandle;",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroid/content/pm/ShortcutInfo;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lcom/honeyspace/sdk/source/entity/ShortcutKey;->Companion:Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;

    invoke-virtual {v1, p0, p1}, Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;->getShortcutKey(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/honeyspace/sdk/source/entity/ShortcutKey;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$getShortcutInfo$2$1;

    invoke-direct {v1, p2, p0, v0}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt$toDeepShortcut$getShortcutInfo$2$1;-><init>(Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/entity/ShortcutKey;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v1, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public static final toPairAppsShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/PackageSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;ZLum/c;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;
    .locals 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            "Landroid/content/Context;",
            "Lcom/honeyspace/sdk/source/PackageSource;",
            "Lcom/honeyspace/sdk/source/AppTimerDataSource;",
            "Z",
            "Lum/c;",
            ")",
            "Lcom/honeyspace/sdk/source/entity/PairAppsItem;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    const-string v4, "<this>"

    move-object/from16 v5, p0

    invoke-static {v5, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "context"

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "packageSource"

    invoke-static {v1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "appTimerDataSource"

    invoke-static {v2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v4

    sget-object v6, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-ne v4, v6, :cond_0

    move v4, v7

    goto :goto_0

    :cond_0
    move v4, v8

    :goto_0
    if-eqz v4, :cond_18

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    if-nez v4, :cond_2

    if-eqz v3, :cond_1

    const-string v0, "component is null"

    invoke-interface {v3, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v6

    :cond_2
    sget-object v4, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v4, v0}, Lcom/honeyspace/common/utils/BnrUtils;->isFirstRestore(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v4

    sget-object v9, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v9

    if-ne v4, v9, :cond_4

    if-eqz v3, :cond_3

    const-string v0, "bind PairApps failed by firstRestore fail"

    invoke-interface {v3, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-object v6

    :cond_4
    new-instance v4, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-object v9, v4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v23

    const/16 v24, 0x1ffe

    const/16 v25, 0x0

    invoke-direct/range {v9 .. v25}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;ILkotlin/jvm/internal/f;)V

    new-instance v9, Landroidx/lifecycle/MutableLiveData;

    const/4 v10, 0x2

    if-eqz p4, :cond_5

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-le v11, v10, :cond_5

    sget-object v5, Lcom/honeyspace/sdk/source/entity/IconState;->DISABLED:Lcom/honeyspace/sdk/source/entity/IconState;

    goto :goto_1

    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v5

    sget-object v11, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v12

    if-ne v5, v12, :cond_6

    move-object v5, v11

    goto :goto_1

    :cond_6
    sget-object v5, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    :goto_1
    invoke-direct {v9, v5}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v4, v9}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->setIconState(Landroidx/lifecycle/MutableLiveData;)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->isValid()Z

    move-result v5

    if-eqz v5, :cond_15

    sget-object v5, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v5

    if-nez v5, :cond_8

    sget-object v5, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v5}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v5

    if-eqz v5, :cond_7

    goto :goto_2

    :cond_7
    move v7, v8

    :cond_8
    :goto_2
    if-nez v7, :cond_a

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v10, :cond_a

    if-eqz v3, :cond_9

    const-string v0, "triple items are not supported"

    invoke-interface {v3, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    return-object v6

    :cond_a
    invoke-interface/range {p2 .. p2}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object v5

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_b
    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_15

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v9

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v10

    invoke-static {v9, v10}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_c

    const-class v9, Landroid/os/UserManager;

    invoke-virtual {v0, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/os/UserManager;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v10

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/os/UserManager;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result v9

    if-eqz v9, :cond_c

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v9

    sget-object v10, Lcom/honeyspace/sdk/source/entity/IconState;->APP_SUSPENDED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v9, v10}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    :cond_c
    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_12

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v9

    invoke-interface {v1, v9}, Lcom/honeyspace/sdk/source/PackageSource;->isComponentExist(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v9

    if-eqz v9, :cond_d

    goto :goto_5

    :cond_d
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_e
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_f

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v12

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v13

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v13

    invoke-virtual {v11, v12, v13}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v11

    if-eqz v11, :cond_e

    goto :goto_4

    :cond_f
    move-object v10, v6

    :goto_4
    check-cast v10, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    if-eqz v10, :cond_10

    invoke-virtual {v8, v10}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->setComponentKey(Lcom/honeyspace/sdk/source/entity/ComponentKey;)V

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Change pairApp\'s child componentKey to "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "ItemDataExtension"

    invoke-static {v9, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3

    :cond_10
    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v9

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    sget-object v10, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    if-eq v9, v10, :cond_b

    if-eqz v3, :cond_11

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invalid pair apps component - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    return-object v6

    :cond_12
    :goto_5
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_13
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_14

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v12

    invoke-static {v11, v12}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_13

    goto :goto_6

    :cond_14
    move-object v10, v6

    :goto_6
    check-cast v10, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    if-eqz v10, :cond_b

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->isSuspended()Z

    move-result v8

    if-eqz v8, :cond_b

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v8

    invoke-interface {v2, v10}, Lcom/honeyspace/sdk/source/AppTimerDataSource;->getIconState(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/sdk/source/entity/IconState;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_15
    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->isValid()Z

    move-result v0

    if-eqz v0, :cond_16

    move-object v6, v4

    goto :goto_7

    :cond_16
    if-eqz v3, :cond_17

    const-string v0, "invalid pair apps shortcut intent"

    invoke-interface {v3, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_17
    :goto_7
    return-object v6

    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Failed requirement."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic toPairAppsShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/PackageSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;ZLum/c;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;
    .locals 6

    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_0

    const/4 p4, 0x0

    :cond_0
    move v4, p4

    and-int/lit8 p4, p6, 0x10

    if-eqz p4, :cond_1

    const/4 p5, 0x0

    :cond_1
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toPairAppsShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/PackageSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;ZLum/c;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object p0

    return-object p0
.end method

.method public static final toShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            "Landroid/content/Context;",
            "Lum/c;",
            ")",
            "Lcom/honeyspace/sdk/source/entity/ShortcutItem;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "<this>"

    move-object/from16 v3, p0

    invoke-static {v3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "context"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v2

    sget-object v4, Lcom/honeyspace/sdk/database/field/ItemType;->SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v2, v4, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_8

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    if-nez v2, :cond_2

    if-eqz v1, :cond_1

    const-string v0, "intent is null"

    invoke-interface {v1, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v4

    :cond_2
    sget-object v2, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v2, v0}, Lcom/honeyspace/common/utils/BnrUtils;->isFirstRestore(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v2

    sget-object v5, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v5

    if-ne v2, v5, :cond_4

    if-eqz v1, :cond_3

    const-string v0, "bind Shortcut failed by firstRestore fail"

    invoke-interface {v1, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-object v4

    :cond_4
    new-instance v2, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v6

    new-instance v7, Landroidx/lifecycle/MutableLiveData;

    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v8

    invoke-direct {v5, v0, v8}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-direct {v7, v5}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v8, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_5

    const-string v0, ""

    :cond_5
    move-object/from16 v19, v0

    sget-object v0, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v20

    const/16 v21, 0x0

    const v22, 0x9ff8

    const/16 v23, 0x0

    move-object v5, v2

    invoke-direct/range {v5 .. v23}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/PersistableBundle;ILkotlin/jvm/internal/f;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->isValid()Z

    move-result v0

    if-eqz v0, :cond_6

    move-object v4, v2

    goto :goto_1

    :cond_6
    if-eqz v1, :cond_7

    const-string v0, "invalid shortcut intent"

    invoke-interface {v1, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    :goto_1
    return-object v4

    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Failed requirement."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic toShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object p0

    return-object p0
.end method
