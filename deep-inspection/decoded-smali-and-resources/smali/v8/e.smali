.class public final Lv8/e;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lv8/i;

.field public final synthetic i:Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;


# direct methods
.method public synthetic constructor <init>(Lv8/i;Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;I)V
    .locals 0

    iput p3, p0, Lv8/e;->e:I

    iput-object p1, p0, Lv8/e;->h:Lv8/i;

    iput-object p2, p0, Lv8/e;->i:Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lv8/e;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 19
    :pswitch_0
    invoke-virtual {p0}, Lv8/e;->invoke()V

    return-object v0

    .line 20
    :goto_0
    invoke-virtual {p0}, Lv8/e;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 3

    iget v0, p0, Lv8/e;->e:I

    iget-object v1, p0, Lv8/e;->i:Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    iget-object p0, p0, Lv8/e;->h:Lv8/i;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    iget-object p0, p0, Lv8/i;->e:Lcom/honeyspace/data/db/SpaceDB;

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->s()Lw8/c0;

    move-result-object p0

    .line 3
    iget-object v0, p0, Lw8/c0;->a:Ljava/lang/Object;

    .line 4
    move-object v2, v0

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    .line 5
    invoke-virtual {v2}, Lf3/d0;->c()V

    .line 6
    :try_start_0
    iget-object p0, p0, Lw8/c0;->d:Ljava/lang/Object;

    check-cast p0, Lf3/m;

    invoke-virtual {p0, v1}, Lf3/m;->k(Ljava/lang/Object;)V

    .line 7
    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 8
    invoke-virtual {v2}, Lf3/d0;->l()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v2}, Lf3/d0;->l()V

    .line 9
    throw p0

    .line 10
    :goto_0
    iget-object p0, p0, Lv8/i;->e:Lcom/honeyspace/data/db/SpaceDB;

    .line 11
    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->s()Lw8/c0;

    move-result-object p0

    .line 12
    iget-object v0, p0, Lw8/c0;->a:Ljava/lang/Object;

    .line 13
    move-object v2, v0

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    .line 14
    invoke-virtual {v2}, Lf3/d0;->c()V

    .line 15
    :try_start_1
    iget-object p0, p0, Lw8/c0;->l:Ljava/lang/Object;

    check-cast p0, Lf3/m;

    invoke-virtual {p0, v1}, Lf3/m;->j(Ljava/lang/Object;)I

    .line 16
    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->p()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 17
    invoke-virtual {v2}, Lf3/d0;->l()V

    return-void

    :catchall_1
    move-exception p0

    invoke-virtual {v2}, Lf3/d0;->l()V

    .line 18
    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
