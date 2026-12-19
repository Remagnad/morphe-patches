.class public final Lw8/b0;
.super Lf3/m;
.source "SourceFile"


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Lw8/c0;


# direct methods
.method public synthetic constructor <init>(Lw8/c0;Lf3/d0;I)V
    .locals 0

    iput p3, p0, Lw8/b0;->d:I

    iput-object p1, p0, Lw8/b0;->e:Lw8/c0;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lf3/m;-><init>(Lf3/d0;I)V

    return-void
.end method


# virtual methods
.method public final e()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lw8/b0;->d:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "UPDATE OR ABORT `multi_display_position` SET `id` = ?,`item_id` = ?,`display_type` = ?,`container_type` = ?,`container_id` = ?,`position_x` = ?,`position_y` = ?,`rank` = ? WHERE `id` = ?"

    return-object p0

    :pswitch_0
    const-string p0, "UPDATE OR ABORT `item_group` SET `id` = ?,`type` = ?,`container_id` = ?,`item_group_position` = ?,`grid_x` = ?,`grid_y` = ?,`rank` = ?,`display_type` = ?,`background` = ?,`arrangement` = ?,`alpha` = ?,`scale` = ?,`angle` = ?,`reference_package_name` = ?,`extend_style` = ? WHERE `id` = ?"

    return-object p0

    :pswitch_1
    const-string p0, "UPDATE OR ABORT `item` SET `id` = ?,`type` = ?,`title` = ?,`intent` = ?,`component` = ?,`app_widget_id` = ?,`icon` = ?,`icon_package` = ?,`icon_resource` = ?,`options` = ?,`color` = ?,`profile_id` = ?,`restored` = ?,`hidden` = ?,`spanX` = ?,`spanY` = ?,`rank` = ?,`item_position` = ?,`position_x` = ?,`position_y` = ?,`container_type` = ?,`container_id` = ?,`alpha` = ?,`scale` = ?,`angle` = ?,`reference_package_name` = ?,`extend_style` = ? WHERE `id` = ?"

    return-object p0

    :pswitch_2
    const-string p0, "DELETE FROM `multi_display_position` WHERE `id` = ?"

    return-object p0

    :pswitch_3
    const-string p0, "DELETE FROM `item_group` WHERE `id` = ?"

    return-object p0

    :pswitch_4
    const-string p0, "DELETE FROM `item` WHERE `id` = ?"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic i(Lk3/j;Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Lw8/b0;->d:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {p0, p1, p2}, Lw8/b0;->n(Lk3/j;Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    return-void

    :pswitch_1
    check-cast p2, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {p0, p1, p2}, Lw8/b0;->m(Lk3/j;Lcom/honeyspace/sdk/database/entity/ItemData;)V

    return-void

    :pswitch_2
    check-cast p2, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-virtual {p0, p1, p2}, Lw8/b0;->o(Lk3/j;Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    return-void

    :pswitch_3
    check-cast p2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {p0, p1, p2}, Lw8/b0;->n(Lk3/j;Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    return-void

    :pswitch_4
    check-cast p2, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {p0, p1, p2}, Lw8/b0;->m(Lk3/j;Lcom/honeyspace/sdk/database/entity/ItemData;)V

    return-void

    :goto_0
    check-cast p2, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-virtual {p0, p1, p2}, Lw8/b0;->o(Lk3/j;Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final m(Lk3/j;Lcom/honeyspace/sdk/database/entity/ItemData;)V
    .locals 4

    iget v0, p0, Lw8/b0;->d:I

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result p0

    int-to-long v2, p0

    invoke-interface {p1, v1, v2, v3}, Lk3/g;->x(IJ)V

    return-void

    :goto_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v0

    int-to-long v2, v0

    invoke-interface {p1, v1, v2, v3}, Lk3/g;->x(IJ)V

    iget-object p0, p0, Lw8/b0;->e:Lw8/c0;

    iget-object v0, p0, Lw8/c0;->e:Ljava/lang/Object;

    check-cast v0, Lw8/y;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "value"

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    if-nez v1, :cond_0

    invoke-interface {p1, v2}, Lk3/g;->L(I)V

    goto :goto_1

    :cond_0
    invoke-interface {p1, v2, v1}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_1
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    if-nez v1, :cond_1

    invoke-interface {p1, v2}, Lk3/g;->L(I)V

    goto :goto_2

    :cond_1
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v2, v1}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_2
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    if-nez v1, :cond_2

    invoke-interface {p1, v2}, Lk3/g;->L(I)V

    goto :goto_3

    :cond_2
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v2, v1}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_3
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    if-nez v1, :cond_3

    invoke-interface {p1, v2}, Lk3/g;->L(I)V

    goto :goto_4

    :cond_3
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v2, v1}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_4
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getAppWidgetId()I

    move-result v1

    int-to-long v1, v1

    const/4 v3, 0x6

    invoke-interface {p1, v3, v1, v2}, Lk3/g;->x(IJ)V

    iget-object v1, p0, Lw8/c0;->f:Ljava/lang/Object;

    check-cast v1, Loc/a;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Loc/a;->B(Landroid/graphics/Bitmap;)[B

    move-result-object v1

    const/4 v2, 0x7

    if-nez v1, :cond_4

    invoke-interface {p1, v2}, Lk3/g;->L(I)V

    goto :goto_5

    :cond_4
    invoke-interface {p1, v2, v1}, Lk3/g;->B(I[B)V

    :goto_5
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIconPackage()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x8

    if-nez v1, :cond_5

    invoke-interface {p1, v2}, Lk3/g;->L(I)V

    goto :goto_6

    :cond_5
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIconPackage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v2, v1}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_6
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIconResource()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x9

    if-nez v1, :cond_6

    invoke-interface {p1, v2}, Lk3/g;->L(I)V

    goto :goto_7

    :cond_6
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIconResource()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v2, v1}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_7
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getOptions()I

    move-result v1

    int-to-long v1, v1

    const/16 v3, 0xa

    invoke-interface {p1, v3, v1, v2}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getColor()I

    move-result v1

    int-to-long v1, v1

    const/16 v3, 0xb

    invoke-interface {p1, v3, v1, v2}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v1

    int-to-long v1, v1

    const/16 v3, 0xc

    invoke-interface {p1, v3, v1, v2}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v1

    int-to-long v1, v1

    const/16 v3, 0xd

    invoke-interface {p1, v3, v1, v2}, Lk3/g;->x(IJ)V

    iget-object p0, p0, Lw8/c0;->e:Ljava/lang/Object;

    check-cast p0, Lw8/y;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/field/HiddenType;->getValue()I

    move-result v0

    const/16 v1, 0xe

    int-to-long v2, v0

    invoke-interface {p1, v1, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanX()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0xf

    invoke-interface {p1, v2, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanY()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x10

    invoke-interface {p1, v2, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x11

    invoke-interface {p1, v2, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionData()Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lw8/y;->c(Lcom/honeyspace/sdk/HoneyPositionData;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x12

    invoke-interface {p1, v1, v0}, Lk3/g;->i(ILjava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x13

    invoke-interface {p1, v2, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x14

    invoke-interface {p1, v2, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lw8/y;->a(Lcom/honeyspace/sdk/database/field/ContainerType;)I

    move-result p0

    const/16 v0, 0x15

    int-to-long v1, p0

    invoke-interface {p1, v0, v1, v2}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result p0

    int-to-long v0, p0

    const/16 p0, 0x16

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getAlpha()F

    move-result p0

    float-to-double v0, p0

    const/16 p0, 0x17

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->p(ID)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getScale()F

    move-result p0

    float-to-double v0, p0

    const/16 p0, 0x18

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->p(ID)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getAngle()F

    move-result p0

    float-to-double v0, p0

    const/16 p0, 0x19

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->p(ID)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRefPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x1a

    if-nez p0, :cond_7

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_8

    :cond_7
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRefPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_8
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getExtendStyle()I

    move-result p0

    int-to-long v0, p0

    const/16 p0, 0x1b

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result p0

    int-to-long v0, p0

    const/16 p0, 0x1c

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final n(Lk3/j;Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V
    .locals 4

    iget v0, p0, Lw8/b0;->d:I

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p0

    int-to-long v2, p0

    invoke-interface {p1, v1, v2, v3}, Lk3/g;->x(IJ)V

    return-void

    :goto_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v0

    int-to-long v2, v0

    invoke-interface {p1, v1, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getType()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    if-nez v0, :cond_0

    invoke-interface {p1, v1}, Lk3/g;->L(I)V

    goto :goto_1

    :cond_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_1
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x3

    invoke-interface {p1, v2, v0, v1}, Lk3/g;->x(IJ)V

    iget-object p0, p0, Lw8/b0;->e:Lw8/c0;

    iget-object v0, p0, Lw8/c0;->e:Ljava/lang/Object;

    check-cast v0, Lw8/y;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getPositionData()Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lw8/y;->c(Lcom/honeyspace/sdk/HoneyPositionData;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    invoke-interface {p1, v1, v0}, Lk3/g;->i(ILjava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getGridX()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x5

    invoke-interface {p1, v2, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getGridY()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x6

    invoke-interface {p1, v2, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x7

    invoke-interface {p1, v2, v0, v1}, Lk3/g;->x(IJ)V

    iget-object v0, p0, Lw8/c0;->e:Ljava/lang/Object;

    check-cast v0, Lw8/y;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lw8/y;->b(Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v0

    const/16 v1, 0x8

    int-to-long v2, v0

    invoke-interface {p1, v1, v2, v3}, Lk3/g;->x(IJ)V

    iget-object p0, p0, Lw8/c0;->f:Ljava/lang/Object;

    check-cast p0, Loc/a;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getBackground()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Loc/a;->B(Landroid/graphics/Bitmap;)[B

    move-result-object p0

    const/16 v0, 0x9

    if-nez p0, :cond_1

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_2

    :cond_1
    invoke-interface {p1, v0, p0}, Lk3/g;->B(I[B)V

    :goto_2
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getArrangement()I

    move-result p0

    int-to-long v0, p0

    const/16 p0, 0xa

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getAlpha()F

    move-result p0

    float-to-double v0, p0

    const/16 p0, 0xb

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->p(ID)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getScale()F

    move-result p0

    float-to-double v0, p0

    const/16 p0, 0xc

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->p(ID)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getAngle()F

    move-result p0

    float-to-double v0, p0

    const/16 p0, 0xd

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->p(ID)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRefPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xe

    if-nez p0, :cond_2

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_3

    :cond_2
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRefPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_3
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getExtendStyle()I

    move-result p0

    int-to-long v0, p0

    const/16 p0, 0xf

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p0

    int-to-long v0, p0

    const/16 p0, 0x10

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final o(Lk3/j;Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V
    .locals 4

    iget v0, p0, Lw8/b0;->d:I

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getId()I

    move-result p0

    int-to-long v2, p0

    invoke-interface {p1, v1, v2, v3}, Lk3/g;->x(IJ)V

    return-void

    :goto_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getId()I

    move-result v0

    int-to-long v2, v0

    invoke-interface {p1, v1, v2, v3}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getItemId()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x2

    invoke-interface {p1, v2, v0, v1}, Lk3/g;->x(IJ)V

    iget-object p0, p0, Lw8/b0;->e:Lw8/c0;

    iget-object v0, p0, Lw8/c0;->e:Ljava/lang/Object;

    check-cast v0, Lw8/y;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lw8/y;->b(Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v0

    const/4 v1, 0x3

    int-to-long v2, v0

    invoke-interface {p1, v1, v2, v3}, Lk3/g;->x(IJ)V

    iget-object p0, p0, Lw8/c0;->e:Ljava/lang/Object;

    check-cast p0, Lw8/y;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lw8/y;->a(Lcom/honeyspace/sdk/database/field/ContainerType;)I

    move-result p0

    const/4 v0, 0x4

    int-to-long v1, p0

    invoke-interface {p1, v0, v1, v2}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerId()I

    move-result p0

    int-to-long v0, p0

    const/4 p0, 0x5

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getPositionX()I

    move-result p0

    int-to-long v0, p0

    const/4 p0, 0x6

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getPositionY()I

    move-result p0

    int-to-long v0, p0

    const/4 p0, 0x7

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getRank()I

    move-result p0

    int-to-long v0, p0

    const/16 p0, 0x8

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getId()I

    move-result p0

    int-to-long v0, p0

    const/16 p0, 0x9

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method
