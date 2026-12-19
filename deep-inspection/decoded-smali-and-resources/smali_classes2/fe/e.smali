.class public final Lfe/e;
.super Lf3/m;
.source "SourceFile"


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Lf3/d0;I)V
    .locals 0

    iput p3, p0, Lfe/e;->d:I

    iput-object p1, p0, Lfe/e;->e:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lf3/m;-><init>(Lf3/d0;I)V

    return-void
.end method


# virtual methods
.method public final e()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lfe/e;->d:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "UPDATE OR ABORT `apps` SET `packageName` = ?,`userId` = ?,`count` = ?,`lastUpdate` = ?,`id` = ? WHERE `id` = ?"

    return-object p0

    :pswitch_0
    const-string p0, "UPDATE OR ABORT `item` SET `id` = ?,`container_id` = ?,`type` = ?,`position` = ?,`component_name` = ?,`user_id` = ?,`label` = ?,`color_index` = ?,`options` = ?,`intent` = ? WHERE `id` = ?"

    return-object p0

    :pswitch_1
    const-string p0, "DELETE FROM `tasklock` WHERE `lock_id` = ?"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final i(Lk3/j;Ljava/lang/Object;)V
    .locals 8

    iget p0, p0, Lfe/e;->d:I

    const/4 v0, 0x6

    const/4 v1, 0x5

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    packed-switch p0, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    check-cast p2, Lui/i;

    iget p0, p2, Lui/i;->a:I

    int-to-long v6, p0

    invoke-interface {p1, v5, v6, v7}, Lk3/g;->x(IJ)V

    iget p0, p2, Lui/i;->b:I

    int-to-long v5, p0

    invoke-interface {p1, v4, v5, v6}, Lk3/g;->x(IJ)V

    iget p0, p2, Lui/i;->c:I

    int-to-long v4, p0

    invoke-interface {p1, v3, v4, v5}, Lk3/g;->x(IJ)V

    iget p0, p2, Lui/i;->d:I

    int-to-long v3, p0

    invoke-interface {p1, v2, v3, v4}, Lk3/g;->x(IJ)V

    iget-object p0, p2, Lui/i;->e:Ljava/lang/String;

    if-nez p0, :cond_0

    invoke-interface {p1, v1}, Lk3/g;->L(I)V

    goto :goto_0

    :cond_0
    invoke-interface {p1, v1, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_0
    iget p0, p2, Lui/i;->f:I

    int-to-long v1, p0

    invoke-interface {p1, v0, v1, v2}, Lk3/g;->x(IJ)V

    iget-object p0, p2, Lui/i;->g:Ljava/lang/String;

    const/4 v0, 0x7

    if-nez p0, :cond_1

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_1

    :cond_1
    invoke-interface {p1, v0, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_1
    iget p0, p2, Lui/i;->h:I

    int-to-long v0, p0

    const/16 p0, 0x8

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    iget p0, p2, Lui/i;->i:I

    int-to-long v0, p0

    const/16 p0, 0x9

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    iget-object p0, p2, Lui/i;->j:Ljava/lang/String;

    const/16 v0, 0xa

    if-nez p0, :cond_2

    invoke-interface {p1, v0}, Lk3/g;->L(I)V

    goto :goto_2

    :cond_2
    invoke-interface {p1, v0, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_2
    iget p0, p2, Lui/i;->a:I

    int-to-long v0, p0

    const/16 p0, 0xb

    invoke-interface {p1, p0, v0, v1}, Lk3/g;->x(IJ)V

    return-void

    :pswitch_1
    check-cast p2, Lee/c;

    iget-object p0, p2, Lee/c;->a:Ljava/lang/String;

    if-nez p0, :cond_3

    invoke-interface {p1, v5}, Lk3/g;->L(I)V

    goto :goto_3

    :cond_3
    invoke-interface {p1, v5, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_3
    return-void

    :goto_4
    check-cast p2, Lmk/c;

    iget-object p0, p2, Lmk/c;->a:Ljava/lang/String;

    if-nez p0, :cond_4

    invoke-interface {p1, v5}, Lk3/g;->L(I)V

    goto :goto_5

    :cond_4
    invoke-interface {p1, v5, p0}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_5
    iget p0, p2, Lmk/c;->b:I

    int-to-long v5, p0

    invoke-interface {p1, v4, v5, v6}, Lk3/g;->x(IJ)V

    iget p0, p2, Lmk/c;->c:I

    int-to-long v4, p0

    invoke-interface {p1, v3, v4, v5}, Lk3/g;->x(IJ)V

    iget-wide v3, p2, Lmk/c;->d:J

    invoke-interface {p1, v2, v3, v4}, Lk3/g;->x(IJ)V

    iget-wide v2, p2, Lmk/c;->e:J

    invoke-interface {p1, v1, v2, v3}, Lk3/g;->x(IJ)V

    iget-wide v1, p2, Lmk/c;->e:J

    invoke-interface {p1, v0, v1, v2}, Lk3/g;->x(IJ)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
