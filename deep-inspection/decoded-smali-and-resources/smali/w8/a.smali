.class public final Lw8/a;
.super Lf3/m;
.source "SourceFile"


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Lw8/d;


# direct methods
.method public synthetic constructor <init>(Lw8/d;Lf3/d0;I)V
    .locals 0

    iput p3, p0, Lw8/a;->d:I

    iput-object p1, p0, Lw8/a;->e:Lw8/d;

    const/4 p1, 0x1

    invoke-direct {p0, p2, p1}, Lf3/m;-><init>(Lf3/d0;I)V

    return-void
.end method


# virtual methods
.method public final e()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lw8/a;->d:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "INSERT OR ABORT INTO `multi_display_position` (`id`,`item_id`,`display_type`,`container_type`,`container_id`,`position_x`,`position_y`,`rank`) VALUES (?,?,?,?,?,?,?,?)"

    return-object p0

    :pswitch_0
    const-string p0, "INSERT OR ABORT INTO `item` (`id`,`type`,`title`,`intent`,`component`,`app_widget_id`,`icon`,`icon_package`,`icon_resource`,`options`,`color`,`profile_id`,`restored`,`hidden`,`spanX`,`spanY`,`rank`,`item_position`,`position_x`,`position_y`,`container_type`,`container_id`,`alpha`,`scale`,`angle`,`reference_package_name`,`extend_style`) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)"

    return-object p0

    :pswitch_1
    const-string p0, "INSERT OR ABORT INTO `item_group` (`id`,`type`,`container_id`,`item_group_position`,`grid_x`,`grid_y`,`rank`,`display_type`,`background`,`arrangement`,`alpha`,`scale`,`angle`,`reference_package_name`,`extend_style`) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final i(Lk3/j;Ljava/lang/Object;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v7, v0, Lw8/a;->d:I

    const/16 v8, 0xa

    const/16 v9, 0x9

    const/16 v10, 0x8

    const/4 v11, 0x7

    const/4 v12, 0x6

    const/4 v13, 0x5

    const/4 v14, 0x4

    iget-object v0, v0, Lw8/a;->e:Lw8/d;

    const/4 v15, 0x3

    const/4 v2, 0x2

    const/4 v6, 0x1

    packed-switch v7, :pswitch_data_0

    goto/16 :goto_b

    :pswitch_0
    move-object/from16 v7, p2

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v3

    int-to-long v4, v3

    invoke-interface {v1, v6, v4, v5}, Lk3/g;->x(IJ)V

    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "value"

    invoke-static {v4, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    invoke-interface {v1, v2}, Lk3/g;->L(I)V

    goto :goto_0

    :cond_0
    invoke-interface {v1, v2, v4}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_0
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-interface {v1, v15}, Lk3/g;->L(I)V

    goto :goto_1

    :cond_1
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v15, v2}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_1
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    invoke-interface {v1, v14}, Lk3/g;->L(I)V

    goto :goto_2

    :cond_2
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v14, v2}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_2
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    invoke-interface {v1, v13}, Lk3/g;->L(I)V

    goto :goto_3

    :cond_3
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v13, v2}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_3
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getAppWidgetId()I

    move-result v2

    int-to-long v4, v2

    invoke-interface {v1, v12, v4, v5}, Lk3/g;->x(IJ)V

    iget-object v2, v0, Lw8/d;->f:Ljava/lang/Object;

    check-cast v2, Loc/a;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4}, Loc/a;->B(Landroid/graphics/Bitmap;)[B

    move-result-object v2

    if-nez v2, :cond_4

    invoke-interface {v1, v11}, Lk3/g;->L(I)V

    goto :goto_4

    :cond_4
    invoke-interface {v1, v11, v2}, Lk3/g;->B(I[B)V

    :goto_4
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIconPackage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5

    invoke-interface {v1, v10}, Lk3/g;->L(I)V

    goto :goto_5

    :cond_5
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIconPackage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v10, v2}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_5
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIconResource()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_6

    invoke-interface {v1, v9}, Lk3/g;->L(I)V

    goto :goto_6

    :cond_6
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIconResource()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v9, v2}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_6
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getOptions()I

    move-result v2

    int-to-long v4, v2

    invoke-interface {v1, v8, v4, v5}, Lk3/g;->x(IJ)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getColor()I

    move-result v2

    int-to-long v4, v2

    const/16 v2, 0xb

    invoke-interface {v1, v2, v4, v5}, Lk3/g;->x(IJ)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v2

    int-to-long v4, v2

    const/16 v2, 0xc

    invoke-interface {v1, v2, v4, v5}, Lk3/g;->x(IJ)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v2

    int-to-long v4, v2

    const/16 v2, 0xd

    invoke-interface {v1, v2, v4, v5}, Lk3/g;->x(IJ)V

    iget-object v2, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v2, Lw8/y;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/field/HiddenType;->getValue()I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0xe

    invoke-interface {v1, v4, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanX()I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0xf

    invoke-interface {v1, v4, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanY()I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x10

    invoke-interface {v1, v4, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x11

    invoke-interface {v1, v4, v2, v3}, Lk3/g;->x(IJ)V

    iget-object v2, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v2, Lw8/y;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionData()Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lw8/y;->c(Lcom/honeyspace/sdk/HoneyPositionData;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x12

    invoke-interface {v1, v3, v2}, Lk3/g;->i(ILjava/lang/String;)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x13

    invoke-interface {v1, v4, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x14

    invoke-interface {v1, v4, v2, v3}, Lk3/g;->x(IJ)V

    iget-object v0, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v0, Lw8/y;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Lw8/y;->a(Lcom/honeyspace/sdk/database/field/ContainerType;)I

    move-result v0

    const/16 v2, 0x15

    int-to-long v3, v0

    invoke-interface {v1, v2, v3, v4}, Lk3/g;->x(IJ)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v0

    int-to-long v2, v0

    const/16 v0, 0x16

    invoke-interface {v1, v0, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getAlpha()F

    move-result v0

    float-to-double v2, v0

    const/16 v0, 0x17

    invoke-interface {v1, v0, v2, v3}, Lk3/g;->p(ID)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getScale()F

    move-result v0

    float-to-double v2, v0

    const/16 v0, 0x18

    invoke-interface {v1, v0, v2, v3}, Lk3/g;->p(ID)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getAngle()F

    move-result v0

    float-to-double v2, v0

    const/16 v0, 0x19

    invoke-interface {v1, v0, v2, v3}, Lk3/g;->p(ID)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRefPackageName()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x1a

    if-nez v0, :cond_7

    invoke-interface {v1, v2}, Lk3/g;->L(I)V

    goto :goto_7

    :cond_7
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRefPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_7
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getExtendStyle()I

    move-result v0

    int-to-long v2, v0

    const/16 v0, 0x1b

    invoke-interface {v1, v0, v2, v3}, Lk3/g;->x(IJ)V

    return-void

    :pswitch_1
    move-object/from16 v3, p2

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v4

    int-to-long v4, v4

    invoke-interface {v1, v6, v4, v5}, Lk3/g;->x(IJ)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getType()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_8

    invoke-interface {v1, v2}, Lk3/g;->L(I)V

    goto :goto_8

    :cond_8
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_8
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v2

    int-to-long v4, v2

    invoke-interface {v1, v15, v4, v5}, Lk3/g;->x(IJ)V

    iget-object v2, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v2, Lw8/y;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getPositionData()Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4}, Lw8/y;->c(Lcom/honeyspace/sdk/HoneyPositionData;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v14, v2}, Lk3/g;->i(ILjava/lang/String;)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getGridX()I

    move-result v2

    int-to-long v4, v2

    invoke-interface {v1, v13, v4, v5}, Lk3/g;->x(IJ)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getGridY()I

    move-result v2

    int-to-long v4, v2

    invoke-interface {v1, v12, v4, v5}, Lk3/g;->x(IJ)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v2

    int-to-long v4, v2

    invoke-interface {v1, v11, v4, v5}, Lk3/g;->x(IJ)V

    iget-object v2, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v2, Lw8/y;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4}, Lw8/y;->b(Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v2

    int-to-long v4, v2

    invoke-interface {v1, v10, v4, v5}, Lk3/g;->x(IJ)V

    iget-object v0, v0, Lw8/d;->f:Ljava/lang/Object;

    check-cast v0, Loc/a;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getBackground()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Loc/a;->B(Landroid/graphics/Bitmap;)[B

    move-result-object v0

    if-nez v0, :cond_9

    invoke-interface {v1, v9}, Lk3/g;->L(I)V

    goto :goto_9

    :cond_9
    invoke-interface {v1, v9, v0}, Lk3/g;->B(I[B)V

    :goto_9
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getArrangement()I

    move-result v0

    int-to-long v4, v0

    invoke-interface {v1, v8, v4, v5}, Lk3/g;->x(IJ)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getAlpha()F

    move-result v0

    float-to-double v4, v0

    const/16 v0, 0xb

    invoke-interface {v1, v0, v4, v5}, Lk3/g;->p(ID)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getScale()F

    move-result v0

    float-to-double v4, v0

    const/16 v0, 0xc

    invoke-interface {v1, v0, v4, v5}, Lk3/g;->p(ID)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getAngle()F

    move-result v0

    float-to-double v4, v0

    const/16 v0, 0xd

    invoke-interface {v1, v0, v4, v5}, Lk3/g;->p(ID)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRefPackageName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_a

    const/16 v0, 0xe

    invoke-interface {v1, v0}, Lk3/g;->L(I)V

    goto :goto_a

    :cond_a
    const/16 v0, 0xe

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRefPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_a
    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getExtendStyle()I

    move-result v0

    int-to-long v2, v0

    const/16 v0, 0xf

    invoke-interface {v1, v0, v2, v3}, Lk3/g;->x(IJ)V

    return-void

    :goto_b
    move-object/from16 v3, p2

    check-cast v3, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getId()I

    move-result v4

    int-to-long v4, v4

    invoke-interface {v1, v6, v4, v5}, Lk3/g;->x(IJ)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getItemId()I

    move-result v4

    int-to-long v4, v4

    invoke-interface {v1, v2, v4, v5}, Lk3/g;->x(IJ)V

    iget-object v2, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v2, Lw8/y;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4}, Lw8/y;->b(Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v2

    int-to-long v4, v2

    invoke-interface {v1, v15, v4, v5}, Lk3/g;->x(IJ)V

    iget-object v0, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v0, Lw8/y;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Lw8/y;->a(Lcom/honeyspace/sdk/database/field/ContainerType;)I

    move-result v0

    int-to-long v4, v0

    invoke-interface {v1, v14, v4, v5}, Lk3/g;->x(IJ)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerId()I

    move-result v0

    int-to-long v4, v0

    invoke-interface {v1, v13, v4, v5}, Lk3/g;->x(IJ)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getPositionX()I

    move-result v0

    int-to-long v4, v0

    invoke-interface {v1, v12, v4, v5}, Lk3/g;->x(IJ)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getPositionY()I

    move-result v0

    int-to-long v4, v0

    invoke-interface {v1, v11, v4, v5}, Lk3/g;->x(IJ)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getRank()I

    move-result v0

    int-to-long v2, v0

    invoke-interface {v1, v10, v2, v3}, Lk3/g;->x(IJ)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
