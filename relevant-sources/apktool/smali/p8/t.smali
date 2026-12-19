.class public final Lp8/t;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Leb/w0;Landroid/content/Context;Leb/q0;)V
    .locals 1

    const/4 v0, 0x7

    iput v0, p0, Lp8/t;->e:I

    .line 1
    iput-object p1, p0, Lp8/t;->i:Ljava/lang/Object;

    iput-object p2, p0, Lp8/t;->h:Ljava/lang/Object;

    iput-object p3, p0, Lp8/t;->j:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 2
    iput p3, p0, Lp8/t;->e:I

    iput-object p1, p0, Lp8/t;->h:Ljava/lang/Object;

    iput-object p2, p0, Lp8/t;->i:Ljava/lang/Object;

    iput-object p4, p0, Lp8/t;->j:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 10

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lp8/t;->e:I

    iget-object v2, p0, Lp8/t;->j:Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lp8/t;->i:Ljava/lang/Object;

    iget-object v5, p0, Lp8/t;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_4

    .line 98
    :pswitch_0
    invoke-virtual {p0}, Lp8/t;->invoke()V

    return-object v0

    .line 99
    :pswitch_1
    invoke-virtual {p0}, Lp8/t;->invoke()V

    return-object v0

    .line 100
    :pswitch_2
    invoke-virtual {p0}, Lp8/t;->invoke()V

    return-object v0

    .line 101
    :pswitch_3
    invoke-virtual {p0}, Lp8/t;->invoke()V

    return-object v0

    .line 102
    :pswitch_4
    invoke-virtual {p0}, Lp8/t;->invoke()V

    return-object v0

    .line 103
    :pswitch_5
    invoke-virtual {p0}, Lp8/t;->invoke()V

    return-object v0

    .line 104
    :pswitch_6
    invoke-virtual {p0}, Lp8/t;->invoke()V

    return-object v0

    .line 105
    :pswitch_7
    invoke-virtual {p0}, Lp8/t;->invoke()V

    return-object v0

    .line 106
    :pswitch_8
    invoke-virtual {p0}, Lp8/t;->invoke()V

    return-object v0

    .line 107
    :pswitch_9
    check-cast v5, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconSupplier()Lx0/h;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    .line 108
    check-cast v4, Leb/o0;

    check-cast v2, Lbb/g;

    .line 109
    iget-object v0, v2, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    invoke-virtual {v5}, Lcom/honeyspace/ui/common/iconview/IconView;->getRtlMode()Z

    move-result v2

    .line 111
    invoke-virtual {v4}, Leb/o0;->n()Lhb/i0;

    move-result-object v6

    .line 112
    invoke-virtual {v6, v0}, Lhb/i0;->G(Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    .line 113
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 114
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcb/n;

    .line 115
    invoke-virtual {v8}, Lcb/n;->e()I

    move-result v8

    sget-object v9, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getMaxCountInPreview()I

    move-result v9

    if-ge v8, v9, :cond_2

    const/4 v8, 0x1

    goto :goto_2

    :cond_2
    move v8, v3

    :goto_2
    if-eqz v8, :cond_1

    .line 116
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 117
    :cond_3
    new-instance v0, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v6, v3}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 118
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 119
    check-cast v6, Lcb/n;

    .line 120
    iget-object v7, v4, Leb/o0;->o:Leb/d4;

    if-eqz v7, :cond_4

    .line 121
    invoke-virtual {v4}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v8

    .line 122
    invoke-virtual {v4}, Leb/o0;->n()Lhb/i0;

    move-result-object v9

    invoke-virtual {v9}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/model/FolderStyle;->getIconSize()I

    move-result v9

    .line 123
    invoke-virtual {v7, v8, v6, v9}, Leb/d4;->a(Landroid/content/Context;Lcb/n;I)V

    .line 124
    invoke-virtual {v4, v6, v2}, Leb/o0;->i(Lcb/n;Z)Lcom/honeyspace/ui/common/iconview/FolderIconInfo;

    move-result-object v6

    .line 125
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_4
    const-string p0, "previewIconApplier"

    .line 126
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    .line 127
    :cond_5
    invoke-virtual {v4}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/model/FolderStyle;->getIconSize()I

    move-result v1

    .line 128
    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->densityDpi:I

    .line 129
    invoke-virtual {p0, v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->createIconBitmap(Ljava/util/List;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 130
    :pswitch_a
    invoke-virtual {p0}, Lp8/t;->invoke()V

    return-object v0

    .line 131
    :pswitch_b
    invoke-virtual {p0}, Lp8/t;->invoke()V

    return-object v0

    .line 132
    :pswitch_c
    invoke-virtual {p0}, Lp8/t;->invoke()V

    return-object v0

    .line 133
    :pswitch_d
    invoke-virtual {p0}, Lp8/t;->invoke()V

    return-object v0

    .line 134
    :pswitch_e
    invoke-virtual {p0}, Lp8/t;->invoke()V

    return-object v0

    .line 135
    :pswitch_f
    new-instance p0, Lp8/j;

    .line 136
    move-object v1, v5

    check-cast v1, Landroid/content/Context;

    .line 137
    check-cast v4, Lp8/w;

    .line 138
    iget-object v5, v4, Lp8/y;->i:Ljava/util/HashMap;

    .line 139
    new-instance v6, Lp8/s;

    invoke-direct {v6, v3, v4}, Lp8/s;-><init>(ILp8/w;)V

    .line 140
    invoke-virtual {v4}, Lp8/w;->g()Lq8/g;

    move-result-object v7

    .line 141
    iget-object v8, v4, Lp8/w;->j:Lcom/honeyspace/common/plugin/HPlugInAutoBackup;

    .line 142
    move-object v9, v2

    check-cast v9, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-object v0, p0

    move-object v2, v5

    move-object v3, v6

    move-object v4, v7

    move-object v5, v8

    move-object v6, v9

    .line 143
    invoke-direct/range {v0 .. v6}, Lp8/j;-><init>(Landroid/content/Context;Ljava/util/HashMap;Lp8/s;Lq8/g;Lcom/honeyspace/common/plugin/HPlugInAutoBackup;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    return-object p0

    .line 144
    :goto_4
    check-cast v5, Ljn/o0;

    check-cast v4, Lgn/a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p0, "deserializer"

    .line 145
    invoke-static {v4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    check-cast v5, Lln/a;

    .line 147
    invoke-static {v5, v4}, Lt5/f;->j(Lkn/h;Lgn/a;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 25

    move-object/from16 v0, p0

    iget v1, v0, Lp8/t;->e:I

    const-string v2, "dropToExistFolder notifyFolderItemsChanged doOnEnd"

    const-string v3, "view"

    const-string v4, " - "

    const/4 v5, 0x0

    iget-object v6, v0, Lp8/t;->j:Ljava/lang/Object;

    iget-object v7, v0, Lp8/t;->i:Ljava/lang/Object;

    iget-object v0, v0, Lp8/t;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_3

    .line 1
    :pswitch_1
    check-cast v0, Lhj/m0;

    .line 2
    iget-object v0, v0, Lhj/m0;->o:Lni/a;

    if-eqz v0, :cond_0

    .line 3
    check-cast v0, Lhj/h;

    iget-object v0, v0, Lhj/h;->a:Lkotlin/jvm/internal/k;

    if-eqz v0, :cond_0

    check-cast v7, Lcom/honeyspace/ui/common/iconview/IconView;

    check-cast v6, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    .line 4
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v7, v6, v1}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void

    .line 5
    :pswitch_2
    move-object v8, v0

    check-cast v8, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    check-cast v7, Llf/i0;

    invoke-virtual {v7}, Llf/i0;->d()I

    move-result v9

    invoke-virtual {v7}, Llf/i0;->e()I

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0xc

    const/4 v14, 0x0

    invoke-static/range {v8 .. v14}, Lcom/honeyspace/ui/common/CellLayout;->removeItem$default(Lcom/honeyspace/ui/common/CellLayout;IIIIILjava/lang/Object;)V

    .line 6
    check-cast v6, Lof/n2;

    .line 7
    iget-object v0, v6, Lof/n2;->A:Ljava/util/ArrayList;

    .line 8
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 9
    invoke-virtual {v7}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    .line 10
    invoke-virtual {v6, v0}, Lof/n2;->g(I)Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 11
    iget-object v3, v6, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-static {v3, v0, v2, v1, v5}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    :cond_1
    return-void

    .line 12
    :pswitch_3
    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 13
    check-cast v7, Ljava/util/List;

    .line 14
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 15
    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_0

    .line 16
    :cond_2
    check-cast v6, Lcom/honeyspace/ui/common/iconview/IconView;

    instance-of v0, v6, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v0, :cond_3

    move-object v5, v6

    check-cast v5, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    :cond_3
    if-eqz v5, :cond_4

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/iconview/FolderIconView;->doOnIconDropEnd()V

    :cond_4
    return-void

    .line 17
    :pswitch_4
    check-cast v0, Lic/o;

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 18
    check-cast v7, Ljava/util/List;

    .line 19
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 20
    invoke-static {v2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_1

    .line 21
    :cond_5
    check-cast v6, Lcom/honeyspace/ui/common/iconview/IconView;

    instance-of v1, v6, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v1, :cond_6

    check-cast v6, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    goto :goto_2

    :cond_6
    move-object v6, v5

    :goto_2
    if-eqz v6, :cond_7

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/iconview/FolderIconView;->doOnIconDropEnd()V

    .line 22
    :cond_7
    iget-object v0, v0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    .line 23
    sget v1, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->w:I

    .line 24
    invoke-virtual {v0, v5}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->B(Lum/a;)V

    return-void

    .line 25
    :pswitch_5
    check-cast v0, Lhc/v2;

    .line 26
    iget-object v1, v0, Lhc/v2;->h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    .line 27
    invoke-interface {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->close()V

    .line 28
    check-cast v7, Landroid/view/View;

    invoke-static {v7, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lyc/g;

    .line 29
    invoke-virtual {v0, v7, v6}, Lhc/v2;->a(Landroid/view/View;Lyc/g;)V

    return-void

    .line 30
    :pswitch_6
    check-cast v0, Lhc/h0;

    check-cast v7, Landroid/view/View;

    invoke-static {v7, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lfc/i;

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-virtual {v6}, Lfc/i;->c()I

    move-result v2

    .line 31
    invoke-virtual {v0, v7, v1, v2}, Lhc/h0;->m(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;I)V

    return-void

    .line 32
    :pswitch_7
    check-cast v0, Leb/r2;

    check-cast v7, Landroid/view/View;

    check-cast v6, Lcb/n;

    .line 33
    invoke-virtual {v0, v7, v6}, Leb/r2;->e(Landroid/view/View;Lcb/n;)V

    return-void

    .line 34
    :pswitch_8
    check-cast v7, Leb/w0;

    const-string v1, "unregister component callbacks"

    invoke-static {v7, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 35
    check-cast v0, Landroid/content/Context;

    check-cast v6, Leb/q0;

    invoke-virtual {v0, v6}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    return-void

    .line 36
    :pswitch_9
    check-cast v0, Lka/y1;

    check-cast v7, Lkotlin/jvm/internal/v;

    iget-boolean v1, v7, Lkotlin/jvm/internal/v;->e:Z

    check-cast v6, Lkotlin/jvm/internal/v;

    iget-boolean v2, v6, Lkotlin/jvm/internal/v;->e:Z

    invoke-static {v0, v1, v2}, Lka/y1;->f(Lka/y1;ZZ)V

    return-void

    .line 37
    :pswitch_a
    check-cast v0, Lv8/i;

    .line 38
    iget-object v8, v0, Lv8/i;->j:Landroid/content/Context;

    .line 39
    iget-object v9, v0, Lv8/i;->h:Lkotlinx/coroutines/CoroutineScope;

    .line 40
    check-cast v7, Ljava/lang/String;

    const-string v1, "delete multiDisplayPosition : "

    const-string v2, "}"

    .line 41
    invoke-static {v1, v7, v2}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    const/16 v12, 0x8

    const/4 v13, 0x0

    move-object v7, v0

    .line 42
    invoke-static/range {v7 .. v13}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    .line 43
    iget-object v0, v0, Lv8/i;->e:Lcom/honeyspace/data/db/SpaceDB;

    .line 44
    invoke-virtual {v0}, Lcom/honeyspace/data/db/SpaceDB;->s()Lw8/c0;

    move-result-object v0

    check-cast v6, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    .line 45
    iget-object v1, v0, Lw8/c0;->a:Ljava/lang/Object;

    .line 46
    move-object v2, v1

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    .line 47
    invoke-virtual {v2}, Lf3/d0;->c()V

    .line 48
    :try_start_0
    iget-object v0, v0, Lw8/c0;->i:Ljava/lang/Object;

    check-cast v0, Lf3/m;

    invoke-virtual {v0, v6}, Lf3/m;->j(Ljava/lang/Object;)I

    .line 49
    check-cast v1, Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    invoke-virtual {v2}, Lf3/d0;->l()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {v2}, Lf3/d0;->l()V

    .line 51
    throw v0

    .line 52
    :pswitch_b
    check-cast v0, Lv8/i;

    .line 53
    iget-object v1, v0, Lv8/i;->j:Landroid/content/Context;

    .line 54
    iget-object v5, v0, Lv8/i;->h:Lkotlinx/coroutines/CoroutineScope;

    .line 55
    check-cast v7, Ljava/lang/String;

    move-object v2, v6

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "delete item group : "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/16 v8, 0x8

    const/4 v9, 0x0

    move-object v3, v0

    move-object v4, v1

    .line 56
    invoke-static/range {v3 .. v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    .line 57
    iget-object v0, v0, Lv8/i;->e:Lcom/honeyspace/data/db/SpaceDB;

    .line 58
    invoke-virtual {v0}, Lcom/honeyspace/data/db/SpaceDB;->s()Lw8/c0;

    move-result-object v0

    .line 59
    iget-object v1, v0, Lw8/c0;->a:Ljava/lang/Object;

    .line 60
    move-object v3, v1

    check-cast v3, Lf3/d0;

    invoke-virtual {v3}, Lf3/d0;->b()V

    .line 61
    invoke-virtual {v3}, Lf3/d0;->c()V

    .line 62
    :try_start_1
    iget-object v0, v0, Lw8/c0;->h:Ljava/lang/Object;

    check-cast v0, Lf3/m;

    invoke-virtual {v0, v2}, Lf3/m;->j(Ljava/lang/Object;)I

    .line 63
    check-cast v1, Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->p()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 64
    invoke-virtual {v3}, Lf3/d0;->l()V

    return-void

    :catchall_1
    move-exception v0

    invoke-virtual {v3}, Lf3/d0;->l()V

    .line 65
    throw v0

    .line 66
    :pswitch_c
    check-cast v0, Lv8/i;

    .line 67
    iget-object v5, v0, Lv8/i;->j:Landroid/content/Context;

    .line 68
    iget-object v1, v0, Lv8/i;->h:Lkotlinx/coroutines/CoroutineScope;

    .line 69
    check-cast v7, Ljava/lang/String;

    move-object v2, v6

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "delete item : "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/16 v9, 0x8

    const/4 v10, 0x0

    move-object v4, v0

    move-object v6, v1

    .line 70
    invoke-static/range {v4 .. v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    .line 71
    iget-object v0, v0, Lv8/i;->e:Lcom/honeyspace/data/db/SpaceDB;

    .line 72
    invoke-virtual {v0}, Lcom/honeyspace/data/db/SpaceDB;->s()Lw8/c0;

    move-result-object v0

    .line 73
    iget-object v1, v0, Lw8/c0;->a:Ljava/lang/Object;

    .line 74
    move-object v3, v1

    check-cast v3, Lf3/d0;

    invoke-virtual {v3}, Lf3/d0;->b()V

    .line 75
    invoke-virtual {v3}, Lf3/d0;->c()V

    .line 76
    :try_start_2
    iget-object v0, v0, Lw8/c0;->g:Ljava/lang/Object;

    check-cast v0, Lf3/m;

    invoke-virtual {v0, v2}, Lf3/m;->j(Ljava/lang/Object;)I

    .line 77
    check-cast v1, Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->p()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 78
    invoke-virtual {v3}, Lf3/d0;->l()V

    return-void

    :catchall_2
    move-exception v0

    invoke-virtual {v3}, Lf3/d0;->l()V

    .line 79
    throw v0

    .line 80
    :pswitch_d
    check-cast v0, Lcom/honeyspace/core/repository/h1;

    const-string v1, "unregister callback"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 81
    check-cast v7, Landroid/content/pm/LauncherApps;

    check-cast v6, Lcom/honeyspace/core/repository/f1;

    invoke-virtual {v7, v6}, Landroid/content/pm/LauncherApps;->unregisterCallback(Landroid/content/pm/LauncherApps$Callback;)V

    return-void

    .line 82
    :goto_3
    sget-object v8, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    .line 83
    check-cast v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    .line 84
    iget-object v9, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->e:Landroid/content/Context;

    .line 85
    move-object v10, v7

    check-cast v10, Landroid/view/View;

    .line 86
    move-object v11, v6

    check-cast v11, [I

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/16 v14, 0x10

    const/4 v15, 0x0

    .line 87
    invoke-static/range {v8 .. v15}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->show$default(Lcom/honeyspace/common/utils/OverlayAppsHelper;Landroid/content/Context;Landroid/view/View;[IIIILjava/lang/Object;)V

    .line 88
    sget-object v16, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    .line 89
    sget-object v1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v1

    if-eqz v1, :cond_8

    sget-boolean v1, Lki/c;->a:Z

    invoke-static {}, Lki/b;->a()Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "EG_201_S1"

    goto :goto_4

    :cond_8
    const-string v1, "EG_201"

    :goto_4
    move-object/from16 v17, v1

    const-string v18, "EG_2012"

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1c

    const/16 v24, 0x0

    .line 90
    invoke-static/range {v16 .. v24}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent$default(Lcom/honeyspace/common/log/SALoggingUtils;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;ILjava/lang/Object;)V

    .line 91
    sget-object v1, Lpf/a1;->j:Lpf/a1;

    .line 92
    iput-object v1, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->V:Lum/a;

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
