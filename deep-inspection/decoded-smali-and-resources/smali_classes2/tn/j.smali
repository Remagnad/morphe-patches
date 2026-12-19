.class public final Ltn/j;
.super Lon/a;
.source "SourceFile"


# instance fields
.field public final synthetic h:I

.field public final synthetic i:I

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ltn/u;


# direct methods
.method public synthetic constructor <init>(Ltn/u;Ljava/lang/String;[Ljava/lang/Object;ILjava/lang/Object;I)V
    .locals 0

    iput p6, p0, Ltn/j;->h:I

    iput-object p1, p0, Ltn/j;->k:Ltn/u;

    iput p4, p0, Ltn/j;->i:I

    iput-object p5, p0, Ltn/j;->j:Ljava/lang/Object;

    invoke-direct {p0, p2, p3}, Lon/a;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget v0, p0, Ltn/j;->h:I

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object v0, p0, Ltn/j;->k:Ltn/u;

    iget-object v0, v0, Ltn/u;->p:Lqh/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Ltn/j;->k:Ltn/u;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Ltn/j;->k:Ltn/u;

    iget-object v1, v1, Ltn/u;->y:Ljava/util/LinkedHashSet;

    iget p0, p0, Ltn/j;->i:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :pswitch_1
    iget-object v0, p0, Ltn/j;->k:Ltn/u;

    :try_start_1
    iget v1, p0, Ltn/j;->i:I

    iget-object p0, p0, Ltn/j;->j:Ljava/lang/Object;

    check-cast p0, Ltn/b;

    iget-object v2, v0, Ltn/u;->w:Ltn/a0;

    invoke-virtual {v2, v1, p0}, Ltn/a0;->c0(ILtn/b;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    invoke-virtual {v0}, Ltn/u;->U()V

    :goto_0
    return-void

    :goto_1
    iget-object v0, p0, Ltn/j;->k:Ltn/u;

    iget-object v0, v0, Ltn/u;->p:Lqh/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_2
    iget-object v0, p0, Ltn/j;->k:Ltn/u;

    iget-object v0, v0, Ltn/u;->w:Ltn/a0;

    iget v1, p0, Ltn/j;->i:I

    sget-object v2, Ltn/b;->m:Ltn/b;

    invoke-virtual {v0, v1, v2}, Ltn/a0;->c0(ILtn/b;)V

    iget-object v0, p0, Ltn/j;->k:Ltn/u;

    monitor-enter v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    :try_start_3
    iget-object v1, p0, Ltn/j;->k:Ltn/u;

    iget-object v1, v1, Ltn/u;->y:Ljava/util/LinkedHashSet;

    iget p0, p0, Ltn/j;->i:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v0

    goto :goto_2

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
