.class public abstract Lnn/c0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract N()Lxn/h;
.end method

.method public final U()Ljava/lang/String;
    .locals 2

    move-object v0, p0

    check-cast v0, Lnn/b0;

    iget-object v0, v0, Lnn/b0;->i:Lxn/h;

    :try_start_0
    check-cast p0, Lnn/b0;

    iget v1, p0, Lnn/b0;->e:I

    iget-object p0, p0, Lnn/b0;->j:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lnn/r;

    goto :goto_1

    :goto_0
    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    :try_start_1
    invoke-static {p0}, Lnn/r;->a(Ljava/lang/String;)Lnn/r;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    :cond_0
    move-object p0, v1

    :goto_1
    if-eqz p0, :cond_1

    :try_start_2
    sget-object v1, Lon/c;->i:Ljava/nio/charset/Charset;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    iget-object p0, p0, Lnn/r;->b:Ljava/lang/String;

    if-eqz p0, :cond_2

    invoke-static {p0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :cond_1
    :try_start_4
    sget-object v1, Lon/c;->i:Ljava/nio/charset/Charset;

    :catch_1
    :cond_2
    :goto_2
    invoke-static {v0, v1}, Lon/c;->b(Lxn/h;Ljava/nio/charset/Charset;)Ljava/nio/charset/Charset;

    move-result-object p0

    invoke-interface {v0, p0}, Lxn/h;->E(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    invoke-static {v0}, Lon/c;->d(Ljava/io/Closeable;)V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-static {v0}, Lon/c;->d(Ljava/io/Closeable;)V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final close()V
    .locals 0

    invoke-virtual {p0}, Lnn/c0;->N()Lxn/h;

    move-result-object p0

    invoke-static {p0}, Lon/c;->d(Ljava/io/Closeable;)V

    return-void
.end method
