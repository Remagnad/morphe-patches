.class public final Lw8/u;
.super Lf3/m;
.source "SourceFile"


# instance fields
.field public final synthetic d:I


# direct methods
.method public synthetic constructor <init>(Lf3/d0;I)V
    .locals 0

    iput p2, p0, Lw8/u;->d:I

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lf3/m;-><init>(Lf3/d0;I)V

    return-void
.end method


# virtual methods
.method public final e()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lw8/u;->d:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "INSERT OR REPLACE INTO `frontHome` (`component_name`,`item_type`,`is_preloaded_folder`,`folder_name`,`is_new_page_needed`,`is_replaceable`,`page_index`,`cell_x`,`cell_y`,`span_x`,`span_y`,`shortcut_title`,`shortcut_icon`,`result_state`) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?)"

    return-object p0

    :pswitch_0
    const-string p0, "INSERT OR REPLACE INTO `home` (`component_name`,`item_type`,`is_preloaded_folder`,`folder_name`,`is_new_page_needed`,`is_replaceable`,`page_index`,`cell_x`,`cell_y`,`span_x`,`span_y`,`shortcut_title`,`shortcut_icon`,`result_state`) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?)"

    return-object p0

    :pswitch_1
    const-string p0, "INSERT OR REPLACE INTO `apps` (`component_name`,`is_preloaded_folder`,`folder_name`,`page_index`,`result_state`) VALUES (?,?,?,?,?)"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final i(Lk3/j;Ljava/lang/Object;)V
    .locals 17

    move-object/from16 v0, p1

    move-object/from16 v4, p0

    iget v4, v4, Lw8/u;->d:I

    const/16 v5, 0xb

    const/16 v6, 0xa

    const/16 v7, 0x9

    const/16 v8, 0x8

    const/4 v9, 0x7

    const/4 v10, 0x6

    const/4 v11, 0x5

    const/4 v12, 0x4

    const/4 v13, 0x3

    const/4 v14, 0x2

    const/4 v15, 0x1

    packed-switch v4, :pswitch_data_0

    goto/16 :goto_6

    :pswitch_0
    move-object/from16 v4, p2

    check-cast v4, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getComponentName()Ljava/lang/String;

    move-result-object v16

    if-nez v16, :cond_0

    invoke-interface {v0, v15}, Lk3/g;->L(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getComponentName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v15, v1}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_0
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getItemType()I

    move-result v1

    int-to-long v2, v1

    invoke-interface {v0, v14, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->isPreloadedFolder()Z

    move-result v1

    int-to-long v1, v1

    invoke-interface {v0, v13, v1, v2}, Lk3/g;->x(IJ)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getFolderName()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-interface {v0, v12}, Lk3/g;->L(I)V

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getFolderName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v12, v1}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_1
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->isNewPageNeeded()Z

    move-result v1

    int-to-long v1, v1

    invoke-interface {v0, v11, v1, v2}, Lk3/g;->x(IJ)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->isReplaceable()Z

    move-result v1

    int-to-long v1, v1

    invoke-interface {v0, v10, v1, v2}, Lk3/g;->x(IJ)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getPageIndex()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {v0, v9, v1, v2}, Lk3/g;->x(IJ)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getCellX()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {v0, v8, v1, v2}, Lk3/g;->x(IJ)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getCellY()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {v0, v7, v1, v2}, Lk3/g;->x(IJ)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getSpanX()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {v0, v6, v1, v2}, Lk3/g;->x(IJ)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getSpanY()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {v0, v5, v1, v2}, Lk3/g;->x(IJ)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getShortcutTitle()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    const/16 v1, 0xc

    invoke-interface {v0, v1}, Lk3/g;->L(I)V

    goto :goto_2

    :cond_2
    const/16 v1, 0xc

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getShortcutTitle()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_2
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getShortcutIcon()[B

    move-result-object v1

    if-nez v1, :cond_3

    const/16 v1, 0xd

    invoke-interface {v0, v1}, Lk3/g;->L(I)V

    goto :goto_3

    :cond_3
    const/16 v1, 0xd

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getShortcutIcon()[B

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lk3/g;->B(I[B)V

    :goto_3
    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;->getResultState()Z

    move-result v1

    int-to-long v1, v1

    const/16 v3, 0xe

    invoke-interface {v0, v3, v1, v2}, Lk3/g;->x(IJ)V

    return-void

    :pswitch_1
    move-object/from16 v1, p2

    check-cast v1, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getComponentName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_4

    invoke-interface {v0, v15}, Lk3/g;->L(I)V

    goto :goto_4

    :cond_4
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getComponentName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v15, v2}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_4
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->isPreloadedFolder()Z

    move-result v2

    int-to-long v2, v2

    invoke-interface {v0, v14, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getFolderName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5

    invoke-interface {v0, v13}, Lk3/g;->L(I)V

    goto :goto_5

    :cond_5
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getFolderName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v13, v2}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_5
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getPageIndex()I

    move-result v2

    int-to-long v2, v2

    invoke-interface {v0, v12, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->getResultState()Z

    move-result v1

    int-to-long v1, v1

    invoke-interface {v0, v11, v1, v2}, Lk3/g;->x(IJ)V

    return-void

    :goto_6
    move-object/from16 v1, p2

    check-cast v1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getComponentName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_6

    invoke-interface {v0, v15}, Lk3/g;->L(I)V

    goto :goto_7

    :cond_6
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getComponentName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v15, v2}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_7
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getItemType()I

    move-result v2

    int-to-long v2, v2

    invoke-interface {v0, v14, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isPreloadedFolder()Z

    move-result v2

    int-to-long v2, v2

    invoke-interface {v0, v13, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getFolderName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_7

    invoke-interface {v0, v12}, Lk3/g;->L(I)V

    goto :goto_8

    :cond_7
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getFolderName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v12, v2}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_8
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isNewPageNeeded()Z

    move-result v2

    int-to-long v2, v2

    invoke-interface {v0, v11, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isReplaceable()Z

    move-result v2

    int-to-long v2, v2

    invoke-interface {v0, v10, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getPageIndex()I

    move-result v2

    int-to-long v2, v2

    invoke-interface {v0, v9, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getCellX()I

    move-result v2

    int-to-long v2, v2

    invoke-interface {v0, v8, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getCellY()I

    move-result v2

    int-to-long v2, v2

    invoke-interface {v0, v7, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getSpanX()I

    move-result v2

    int-to-long v2, v2

    invoke-interface {v0, v6, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getSpanY()I

    move-result v2

    int-to-long v2, v2

    invoke-interface {v0, v5, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getShortcutTitle()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_8

    const/16 v2, 0xc

    invoke-interface {v0, v2}, Lk3/g;->L(I)V

    goto :goto_9

    :cond_8
    const/16 v2, 0xc

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getShortcutTitle()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_9
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getShortcutIcon()[B

    move-result-object v2

    if-nez v2, :cond_9

    const/16 v2, 0xd

    invoke-interface {v0, v2}, Lk3/g;->L(I)V

    goto :goto_a

    :cond_9
    const/16 v2, 0xd

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getShortcutIcon()[B

    move-result-object v3

    invoke-interface {v0, v2, v3}, Lk3/g;->B(I[B)V

    :goto_a
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getResultState()Z

    move-result v1

    int-to-long v1, v1

    const/16 v3, 0xe

    invoke-interface {v0, v3, v1, v2}, Lk3/g;->x(IJ)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
