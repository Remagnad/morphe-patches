.class public final Lw8/m;
.super Lf3/m;
.source "SourceFile"


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Lw8/o;


# direct methods
.method public synthetic constructor <init>(Lw8/o;Lcom/honeyspace/data/db/IconDB;I)V
    .locals 0

    iput p3, p0, Lw8/m;->d:I

    iput-object p1, p0, Lw8/m;->e:Lw8/o;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lf3/m;-><init>(Lf3/d0;I)V

    return-void
.end method


# virtual methods
.method public final e()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lw8/m;->d:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "UPDATE OR ABORT `icon` SET `component_name` = ?,`profile_id` = ?,`last_updated` = ?,`version` = ?,`icon` = ?,`icon_color` = ?,`label` = ?,`system_state` = ?,`theme` = ? WHERE `component_name` = ? AND `profile_id` = ?"

    return-object p0

    :pswitch_0
    const-string p0, "DELETE FROM `icon` WHERE `component_name` = ? AND `profile_id` = ?"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic i(Lk3/j;Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Lw8/m;->d:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p2, Lcom/honeyspace/sdk/database/entity/IconData;

    invoke-virtual {p0, p1, p2}, Lw8/m;->m(Lk3/j;Lcom/honeyspace/sdk/database/entity/IconData;)V

    return-void

    :goto_0
    check-cast p2, Lcom/honeyspace/sdk/database/entity/IconData;

    invoke-virtual {p0, p1, p2}, Lw8/m;->m(Lk3/j;Lcom/honeyspace/sdk/database/entity/IconData;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final m(Lk3/j;Lcom/honeyspace/sdk/database/entity/IconData;)V
    .locals 4

    iget v0, p0, Lw8/m;->d:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getComponentName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    invoke-interface {p1, v2}, Lk3/g;->L(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getComponentName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v2, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getProfileId()I

    move-result p0

    int-to-long v2, p0

    invoke-interface {p1, v1, v2, v3}, Lk3/g;->x(IJ)V

    return-void

    :goto_1
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getComponentName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-interface {p1, v2}, Lk3/g;->L(I)V

    goto :goto_2

    :cond_1
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getComponentName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v2, v0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_2
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getProfileId()I

    move-result v0

    int-to-long v2, v0

    invoke-interface {p1, v1, v2, v3}, Lk3/g;->x(IJ)V

    const/4 v0, 0x3

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getLastUpdated()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lk3/g;->x(IJ)V

    const/4 v0, 0x4

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getVersion()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lk3/g;->x(IJ)V

    iget-object p0, p0, Lw8/m;->e:Lw8/o;

    iget-object p0, p0, Lw8/o;->c:Loc/a;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Loc/a;->B(Landroid/graphics/Bitmap;)[B

    move-result-object p0

    const/4 v0, 0x5

    if-nez p0, :cond_2

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_3

    :cond_2
    invoke-interface {p1, v0, p0}, Lk3/g;->B(I[B)V

    :goto_3
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getIconColor()I

    move-result p0

    int-to-long v0, p0

    const/4 p0, 0x6

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getLabel()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x7

    if-nez p0, :cond_3

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_4

    :cond_3
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getLabel()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_4
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getSystemState()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x8

    if-nez p0, :cond_4

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_5

    :cond_4
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getSystemState()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_5
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getTheme()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x9

    if-nez p0, :cond_5

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_6

    :cond_5
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getTheme()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_6
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getComponentName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xa

    if-nez p0, :cond_6

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_7

    :cond_6
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getComponentName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_7
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/IconData;->getProfileId()I

    move-result p0

    int-to-long v0, p0

    const/16 p0, 0xb

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
