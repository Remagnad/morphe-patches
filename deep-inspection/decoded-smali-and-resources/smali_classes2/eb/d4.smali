.class public final Leb/d4;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final b:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field public final c:Lcom/honeyspace/sdk/source/AppTimerDataSource;

.field public final d:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1

    const-string v0, "honeyPotScope"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leb/d4;->a:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p2, p0, Leb/d4;->b:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object p3, p0, Leb/d4;->c:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iput-object p4, p0, Leb/d4;->d:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lcb/n;I)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move/from16 v4, p3

    const-string v1, "context"

    invoke-static {v12, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "folderItem"

    invoke-static {v13, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v1, v13, Lcb/j;

    const/4 v14, 0x0

    const/4 v15, 0x1

    if-eqz v1, :cond_3

    move-object v0, v13

    check-cast v0, Lcb/j;

    sget-object v1, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->isAttachable()Lum/c;

    move-result-object v2

    iget-object v0, v0, Lcb/j;->e:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-interface {v2, v3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v1, v12, v2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->getIcon(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_1

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_ICON_CACHE()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIconBySoftwareConfig(Landroid/graphics/Bitmap;)V

    :cond_0
    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v5, "context.resources"

    invoke-static {v3, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v5, v3, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v5}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_1
    sget-object v1, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->INSTANCE:Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v1, v12, v2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->create(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    move-result-object v1

    if-eqz v1, :cond_5

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_ICON_CACHE()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconBySoftwareConfig()Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v1, v2, v4}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get(Landroid/graphics/Bitmap;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const/4 v3, 0x7

    invoke-static {v2, v14, v14, v3}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3}, Lcom/honeyspace/common/utils/BitmapExtensionKt;->copyWithConfig(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIconBySoftwareConfig(Landroid/graphics/Bitmap;)V

    :cond_2
    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v1, v2, v4}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_0

    :cond_3
    instance-of v1, v13, Lcb/l;

    iget-object v11, v0, Leb/d4;->a:Lcom/honeyspace/sdk/HoneySystemSource;

    if-eqz v1, :cond_4

    move-object v0, v13

    check-cast v0, Lcb/l;

    iget-object v1, v0, Lcb/l;->e:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v8

    new-instance v9, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;

    iget-object v2, v0, Lcb/l;->e:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-interface {v11}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v3

    const/4 v5, 0x0

    const/16 v6, 0x10

    const/4 v7, 0x0

    move-object v0, v9

    move-object/from16 v1, p1

    move/from16 v4, p3

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;ILandroid/view/View;ILkotlin/jvm/internal/f;)V

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;->get()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    instance-of v1, v13, Lcb/k;

    if-eqz v1, :cond_5

    move-object v1, v13

    check-cast v1, Lcb/k;

    sget-object v2, Lcom/honeyspace/sdk/source/entity/ShortcutKey;->Companion:Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;

    iget-object v10, v1, Lcb/k;->e:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;->getShortcutKey(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/honeyspace/sdk/source/entity/ShortcutKey;

    move-result-object v3

    if-eqz v3, :cond_5

    new-instance v9, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    iget-object v5, v0, Leb/d4;->b:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v6, v0, Leb/d4;->a:Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v7, v0, Leb/d4;->d:Lkotlinx/coroutines/CoroutineScope;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/graphics/drawable/Drawable;

    const/16 v16, 0x0

    const/16 v17, 0x80

    const/16 v18, 0x0

    move-object v1, v9

    move-object/from16 v2, p1

    move/from16 v4, p3

    move-object v14, v9

    move-object/from16 v9, v16

    move-object/from16 p3, v10

    move/from16 v10, v17

    move-object/from16 v19, v11

    move-object/from16 v11, v18

    invoke-direct/range {v1 .. v11}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ShortcutKey;ILcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineScope;Landroid/graphics/drawable/Drawable;Landroid/view/View;ILkotlin/jvm/internal/f;)V

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v14, v15, v2, v1, v2}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->updateIcon$default(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;ZLcom/honeyspace/sdk/source/entity/IconItem;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v14}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->get()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v1, v0, Leb/d4;->c:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v0, v0, Leb/d4;->b:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    move-object/from16 v3, p3

    move-object/from16 v2, v19

    invoke-virtual {v3, v0, v2, v1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->updateIconState(Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;)V

    :cond_5
    :goto_0
    invoke-virtual/range {p2 .. p2}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_ICON_CACHE()Z

    move-result v1

    if-nez v1, :cond_7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconState;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconState;->needToShowGrayIcon()Z

    move-result v1

    if-ne v1, v15, :cond_6

    move v1, v15

    goto :goto_1

    :cond_6
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v20, v1

    check-cast v20, Landroid/graphics/drawable/Drawable;

    if-eqz v20, :cond_7

    sget-object v19, Lcom/honeyspace/ui/common/util/BitmapUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/BitmapUtils;

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x6

    const/16 v24, 0x0

    invoke-static/range {v19 .. v24}, Lcom/honeyspace/ui/common/util/BitmapUtils;->convertToGrayBitmap$default(Lcom/honeyspace/ui/common/util/BitmapUtils;Landroid/graphics/drawable/Drawable;IIILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-interface {v7, v1}, Lcom/honeyspace/sdk/source/entity/IconItem;->setIconBySoftwareConfig(Landroid/graphics/Bitmap;)V

    :cond_7
    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_ICON_CACHE()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconState;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconState;->needToShowRestoredIcon()Z

    move-result v0

    if-ne v0, v15, :cond_8

    move v14, v15

    goto :goto_2

    :cond_8
    const/4 v14, 0x0

    :goto_2
    if-eqz v14, :cond_9

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_9

    sget-object v0, Lcom/honeyspace/ui/common/util/BitmapUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/BitmapUtils;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v6, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/ui/common/util/BitmapUtils;->convertToDimBitmap$default(Lcom/honeyspace/ui/common/util/BitmapUtils;Landroid/content/Context;Landroid/graphics/drawable/Drawable;IIILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-interface {v7, v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->setIconBySoftwareConfig(Landroid/graphics/Bitmap;)V

    :cond_9
    return-void
.end method
