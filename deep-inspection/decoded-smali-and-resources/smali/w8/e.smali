.class public final Lw8/e;
.super Lf3/m;
.source "SourceFile"


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Lf3/d0;I)V
    .locals 0

    iput p3, p0, Lw8/e;->d:I

    iput-object p1, p0, Lw8/e;->e:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p2, p1}, Lf3/m;-><init>(Lf3/d0;I)V

    return-void
.end method


# virtual methods
.method public final e()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lw8/e;->d:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "INSERT OR REPLACE INTO `apps` (`packageName`,`userId`,`count`,`lastUpdate`,`id`) VALUES (?,?,?,?,nullif(?, 0))"

    return-object p0

    :pswitch_0
    const-string p0, "INSERT OR REPLACE INTO `item` (`id`,`container_id`,`type`,`position`,`component_name`,`user_id`,`label`,`color_index`,`options`,`intent`) VALUES (nullif(?, 0),?,?,?,?,?,?,?,?,?)"

    return-object p0

    :pswitch_1
    const-string p0, "INSERT OR REPLACE INTO `tasklock` (`lock_id`,`affinity_name`) VALUES (?,?)"

    return-object p0

    :pswitch_2
    const-string p0, "INSERT OR ABORT INTO `space` (`db_name`,`title`,`unique_key`,`package_name`) VALUES (?,?,?,?)"

    return-object p0

    :pswitch_3
    const-string p0, "INSERT OR REPLACE INTO `icon` (`component_name`,`profile_id`,`last_updated`,`version`,`icon`,`icon_color`,`label`,`system_state`,`theme`) VALUES (?,?,?,?,?,?,?,?,?)"

    return-object p0

    :pswitch_4
    const-string p0, "INSERT OR REPLACE INTO `denylist` (`component_name`,`icon`,`label`) VALUES (?,?,?)"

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

.method public final i(Lk3/j;Ljava/lang/Object;)V
    .locals 12

    iget v0, p0, Lw8/e;->d:I

    const/16 v1, 0x9

    const/16 v2, 0x8

    const/4 v3, 0x7

    const/4 v4, 0x6

    iget-object p0, p0, Lw8/e;->e:Ljava/lang/Object;

    const/4 v5, 0x5

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_11

    :pswitch_0
    check-cast p2, Lui/i;

    iget p0, p2, Lui/i;->a:I

    int-to-long v10, p0

    invoke-interface {p1, v9, v10, v11}, Lk3/g;->x(IJ)V

    iget p0, p2, Lui/i;->b:I

    int-to-long v9, p0

    invoke-interface {p1, v8, v9, v10}, Lk3/g;->x(IJ)V

    iget p0, p2, Lui/i;->c:I

    int-to-long v8, p0

    invoke-interface {p1, v7, v8, v9}, Lk3/g;->x(IJ)V

    iget p0, p2, Lui/i;->d:I

    int-to-long v7, p0

    invoke-interface {p1, v6, v7, v8}, Lk3/g;->x(IJ)V

    iget-object p0, p2, Lui/i;->e:Ljava/lang/String;

    if-nez p0, :cond_0

    invoke-interface {p1, v5}, Lk3/g;->L(I)V

    goto :goto_0

    :cond_0
    invoke-interface {p1, v5, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_0
    iget p0, p2, Lui/i;->f:I

    int-to-long v5, p0

    invoke-interface {p1, v4, v5, v6}, Lk3/g;->x(IJ)V

    iget-object p0, p2, Lui/i;->g:Ljava/lang/String;

    if-nez p0, :cond_1

    invoke-interface {p1, v3}, Lk3/g;->L(I)V

    goto :goto_1

    :cond_1
    invoke-interface {p1, v3, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_1
    iget p0, p2, Lui/i;->h:I

    int-to-long v3, p0

    invoke-interface {p1, v2, v3, v4}, Lk3/g;->x(IJ)V

    iget p0, p2, Lui/i;->i:I

    int-to-long v2, p0

    invoke-interface {p1, v1, v2, v3}, Lk3/g;->x(IJ)V

    iget-object p0, p2, Lui/i;->j:Ljava/lang/String;

    const/16 p2, 0xa

    if-nez p0, :cond_2

    invoke-interface {p1, p2}, Lk3/g;->L(I)V

    goto :goto_2

    :cond_2
    invoke-interface {p1, p2, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_2
    return-void

    :pswitch_1
    check-cast p2, Lee/c;

    iget-object p0, p2, Lee/c;->a:Ljava/lang/String;

    if-nez p0, :cond_3

    invoke-interface {p1, v9}, Lk3/g;->L(I)V

    goto :goto_3

    :cond_3
    invoke-interface {p1, v9, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_3
    iget-object p0, p2, Lee/c;->b:Ljava/lang/String;

    if-nez p0, :cond_4

    invoke-interface {p1, v8}, Lk3/g;->L(I)V

    goto :goto_4

    :cond_4
    invoke-interface {p1, v8, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_4
    return-void

    :pswitch_2
    check-cast p2, Lcom/honeyspace/sdk/database/entity/SpaceData;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getDbName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_5

    invoke-interface {p1, v9}, Lk3/g;->L(I)V

    goto :goto_5

    :cond_5
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getDbName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v9, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_5
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getTitle()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_6

    invoke-interface {p1, v8}, Lk3/g;->L(I)V

    goto :goto_6

    :cond_6
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getTitle()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v8, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_6
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getUniqueKey()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_7

    invoke-interface {p1, v7}, Lk3/g;->L(I)V

    goto :goto_7

    :cond_7
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getUniqueKey()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v7, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_7
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getPackageName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_8

    invoke-interface {p1, v6}, Lk3/g;->L(I)V

    goto :goto_8

    :cond_8
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v6, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_8
    return-void

    :pswitch_3
    check-cast p2, Lcom/honeyspace/sdk/database/entity/IconData;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getComponentName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    invoke-interface {p1, v9}, Lk3/g;->L(I)V

    goto :goto_9

    :cond_9
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getComponentName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v9, v0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_9
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getProfileId()I

    move-result v0

    int-to-long v9, v0

    invoke-interface {p1, v8, v9, v10}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getLastUpdated()J

    move-result-wide v8

    invoke-interface {p1, v7, v8, v9}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getVersion()J

    move-result-wide v7

    invoke-interface {p1, v6, v7, v8}, Lk3/g;->x(IJ)V

    check-cast p0, Lw8/o;

    iget-object p0, p0, Lw8/o;->c:Loc/a;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Loc/a;->B(Landroid/graphics/Bitmap;)[B

    move-result-object p0

    if-nez p0, :cond_a

    invoke-interface {p1, v5}, Lk3/g;->L(I)V

    goto :goto_a

    :cond_a
    invoke-interface {p1, v5, p0}, Lk3/g;->B(I[B)V

    :goto_a
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getIconColor()I

    move-result p0

    int-to-long v5, p0

    invoke-interface {p1, v4, v5, v6}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getLabel()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_b

    invoke-interface {p1, v3}, Lk3/g;->L(I)V

    goto :goto_b

    :cond_b
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getLabel()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v3, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_b
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getSystemState()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_c

    invoke-interface {p1, v2}, Lk3/g;->L(I)V

    goto :goto_c

    :cond_c
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getSystemState()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v2, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_c
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getTheme()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_d

    invoke-interface {p1, v1}, Lk3/g;->L(I)V

    goto :goto_d

    :cond_d
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getTheme()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v1, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_d
    return-void

    :pswitch_4
    check-cast p2, Lcom/honeyspace/sdk/database/entity/DenyIconData;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/DenyIconData;->getComponentName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    invoke-interface {p1, v9}, Lk3/g;->L(I)V

    goto :goto_e

    :cond_e
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/DenyIconData;->getComponentName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v9, v0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_e
    check-cast p0, Lw8/h;

    iget-object p0, p0, Lw8/h;->j:Ljava/lang/Object;

    check-cast p0, Loc/a;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/DenyIconData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Loc/a;->B(Landroid/graphics/Bitmap;)[B

    move-result-object p0

    if-nez p0, :cond_f

    invoke-interface {p1, v8}, Lk3/g;->L(I)V

    goto :goto_f

    :cond_f
    invoke-interface {p1, v8, p0}, Lk3/g;->B(I[B)V

    :goto_f
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/DenyIconData;->getLabel()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_10

    invoke-interface {p1, v7}, Lk3/g;->L(I)V

    goto :goto_10

    :cond_10
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/DenyIconData;->getLabel()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v7, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_10
    return-void

    :goto_11
    check-cast p2, Lmk/c;

    iget-object p0, p2, Lmk/c;->a:Ljava/lang/String;

    if-nez p0, :cond_11

    invoke-interface {p1, v9}, Lk3/g;->L(I)V

    goto :goto_12

    :cond_11
    invoke-interface {p1, v9, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_12
    iget p0, p2, Lmk/c;->b:I

    int-to-long v0, p0

    invoke-interface {p1, v8, v0, v1}, Lk3/g;->x(IJ)V

    iget p0, p2, Lmk/c;->c:I

    int-to-long v0, p0

    invoke-interface {p1, v7, v0, v1}, Lk3/g;->x(IJ)V

    iget-wide v0, p2, Lmk/c;->d:J

    invoke-interface {p1, v6, v0, v1}, Lk3/g;->x(IJ)V

    iget-wide v0, p2, Lmk/c;->e:J

    invoke-interface {p1, v5, v0, v1}, Lk3/g;->x(IJ)V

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
