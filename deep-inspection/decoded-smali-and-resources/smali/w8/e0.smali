.class public final Lw8/e0;
.super Lf3/m;
.source "SourceFile"


# instance fields
.field public final synthetic d:I


# direct methods
.method public synthetic constructor <init>(Lf3/d0;I)V
    .locals 0

    iput p2, p0, Lw8/e0;->d:I

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lf3/m;-><init>(Lf3/d0;I)V

    return-void
.end method


# virtual methods
.method public final e()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lw8/e0;->d:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "UPDATE OR ABORT `space` SET `db_name` = ?,`title` = ?,`unique_key` = ?,`package_name` = ? WHERE `db_name` = ?"

    return-object p0

    :pswitch_0
    const-string p0, "DELETE FROM `space` WHERE `db_name` = ?"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic i(Lk3/j;Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Lw8/e0;->d:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p2, Lcom/honeyspace/sdk/database/entity/SpaceData;

    invoke-virtual {p0, p1, p2}, Lw8/e0;->m(Lk3/j;Lcom/honeyspace/sdk/database/entity/SpaceData;)V

    return-void

    :goto_0
    check-cast p2, Lcom/honeyspace/sdk/database/entity/SpaceData;

    invoke-virtual {p0, p1, p2}, Lw8/e0;->m(Lk3/j;Lcom/honeyspace/sdk/database/entity/SpaceData;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final m(Lk3/j;Lcom/honeyspace/sdk/database/entity/SpaceData;)V
    .locals 1

    iget p0, p0, Lw8/e0;->d:I

    const/4 v0, 0x1

    packed-switch p0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getDbName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getDbName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_0
    return-void

    :goto_1
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getDbName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_2

    :cond_1
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getDbName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_2
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getTitle()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x2

    if-nez p0, :cond_2

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_3

    :cond_2
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getTitle()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_3
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getUniqueKey()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x3

    if-nez p0, :cond_3

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_4

    :cond_3
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getUniqueKey()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_4
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x4

    if-nez p0, :cond_4

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_5

    :cond_4
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_5
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getDbName()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x5

    if-nez p0, :cond_5

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_6

    :cond_5
    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getDbName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_6
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
