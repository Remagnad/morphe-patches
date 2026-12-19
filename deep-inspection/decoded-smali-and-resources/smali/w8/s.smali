.class public final Lw8/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

.field public final synthetic c:Lw8/x;


# direct methods
.method public synthetic constructor <init>(Lw8/x;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;I)V
    .locals 0

    iput p3, p0, Lw8/s;->a:I

    iput-object p1, p0, Lw8/s;->c:Lw8/x;

    iput-object p2, p0, Lw8/s;->b:Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Lmm/n;
    .locals 3

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lw8/s;->a:I

    iget-object v2, p0, Lw8/s;->b:Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    iget-object p0, p0, Lw8/s;->c:Lw8/x;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v1, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->c()V

    :try_start_0
    iget-object p0, p0, Lw8/x;->d:Lw8/u;

    invoke-virtual {p0, v2}, Lf3/m;->k(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Lf3/d0;->l()V

    return-object v0

    :catchall_0
    move-exception p0

    invoke-virtual {v1}, Lf3/d0;->l()V

    throw p0

    :goto_0
    iget-object v1, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->c()V

    :try_start_1
    iget-object p0, p0, Lw8/x;->g:Lw8/w;

    invoke-virtual {p0, v2}, Lf3/m;->j(Ljava/lang/Object;)I

    invoke-virtual {v1}, Lf3/d0;->p()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-virtual {v1}, Lf3/d0;->l()V

    return-object v0

    :catchall_1
    move-exception p0

    invoke-virtual {v1}, Lf3/d0;->l()V

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic call()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lw8/s;->a:I

    sget-object v1, Lmm/n;->a:Lmm/n;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lw8/s;->a()Lmm/n;

    return-object v1

    :goto_0
    invoke-virtual {p0}, Lw8/s;->a()Lmm/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
