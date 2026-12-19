.class public final synthetic La4/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/content/Context;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p4, p0, La4/k;->a:I

    iput-object p1, p0, La4/k;->b:Landroid/content/Context;

    iput-object p2, p0, La4/k;->c:Ljava/lang/Object;

    iput-object p3, p0, La4/k;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 11

    iget v0, p0, La4/k;->a:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_f

    :pswitch_0
    iget-object v0, p0, La4/k;->c:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, La4/k;->d:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object p0, p0, La4/k;->b:Landroid/content/Context;

    invoke-static {p0, v0, v1}, La4/o;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)La4/b0;

    move-result-object p0

    return-object p0

    :pswitch_1
    iget-object v0, p0, La4/k;->b:Landroid/content/Context;

    iget-object v1, p0, La4/k;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object p0, p0, La4/k;->d:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    sget-object v2, Lk9/a;->h:Lj4/d;

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-nez v2, :cond_3

    const-class v5, Lj4/d;

    monitor-enter v5

    :try_start_0
    sget-object v2, Lk9/a;->h:Lj4/d;

    if-nez v2, :cond_2

    new-instance v2, Lj4/d;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget-object v6, Lk9/a;->i:Lj4/c;

    if-nez v6, :cond_1

    const-class v6, Lj4/c;

    monitor-enter v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget-object v7, Lk9/a;->i:Lj4/c;

    if-nez v7, :cond_0

    new-instance v7, Lj4/c;

    new-instance v8, Lt5/e;

    invoke-direct {v8, v0, v3}, Lt5/e;-><init>(Landroid/content/Context;I)V

    invoke-direct {v7, v4, v8}, Lj4/c;-><init>(ILjava/lang/Object;)V

    sput-object v7, Lk9/a;->i:Lj4/c;

    :cond_0
    monitor-exit v6

    move-object v6, v7

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0

    :cond_1
    :goto_0
    new-instance v0, Loc/a;

    invoke-direct {v0}, Loc/a;-><init>()V

    invoke-direct {v2, v6, v0}, Lj4/d;-><init>(Lj4/c;Loc/a;)V

    sput-object v2, Lk9/a;->h:Lj4/d;

    :cond_2
    monitor-exit v5

    goto :goto_1

    :catchall_1
    move-exception p0

    monitor-exit v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    :cond_3
    :goto_1
    sget-object v0, Lj4/b;->i:Lj4/b;

    const/4 v5, 0x0

    if-nez p0, :cond_4

    goto/16 :goto_6

    :cond_4
    iget-object v6, v2, Lj4/d;->a:Lj4/c;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_3
    new-instance v7, Ljava/io/File;

    invoke-virtual {v6}, Lj4/c;->i()Ljava/io/File;

    move-result-object v8

    sget-object v9, Lj4/b;->h:Lj4/b;

    invoke-static {v1, v9, v4}, Lj4/c;->g(Ljava/lang/String;Lj4/b;Z)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v7, v8, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_2

    :cond_5
    new-instance v7, Ljava/io/File;

    invoke-virtual {v6}, Lj4/c;->i()Ljava/io/File;

    move-result-object v6

    invoke-static {v1, v0, v4}, Lj4/c;->g(Ljava/lang/String;Lj4/b;Z)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v6, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_6

    goto :goto_2

    :cond_6
    move-object v7, v5

    :goto_2
    if-nez v7, :cond_7

    goto :goto_3

    :cond_7
    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_0

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    const-string v10, ".zip"

    invoke-virtual {v8, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    move-object v9, v0

    :cond_8
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    invoke-static {}, Lm4/b;->a()V

    new-instance v7, Landroid/util/Pair;

    invoke-direct {v7, v9, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_4

    :catch_0
    :goto_3
    move-object v7, v5

    :goto_4
    if-nez v7, :cond_9

    goto :goto_6

    :cond_9
    iget-object v6, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Lj4/b;

    iget-object v7, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Ljava/io/InputStream;

    if-ne v6, v0, :cond_a

    new-instance v0, Ljava/util/zip/ZipInputStream;

    invoke-direct {v0, v7}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-static {v0, v1}, La4/o;->f(Ljava/util/zip/ZipInputStream;Ljava/lang/String;)La4/b0;

    move-result-object v0

    goto :goto_5

    :cond_a
    invoke-static {v7, v1}, La4/o;->c(Ljava/io/InputStream;Ljava/lang/String;)La4/b0;

    move-result-object v0

    :goto_5
    iget-object v0, v0, La4/b0;->a:Ljava/lang/Object;

    if-eqz v0, :cond_b

    check-cast v0, La4/j;

    goto :goto_7

    :cond_b
    :goto_6
    move-object v0, v5

    :goto_7
    if-eqz v0, :cond_c

    new-instance v1, La4/b0;

    invoke-direct {v1, v0}, La4/b0;-><init>(La4/j;)V

    goto :goto_c

    :cond_c
    invoke-static {}, Lm4/b;->a()V

    const-string v0, "LottieFetchResult close failed "

    invoke-static {}, Lm4/b;->a()V

    :try_start_4
    iget-object v6, v2, Lj4/d;->b:Loc/a;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Loc/a;->p(Ljava/lang/String;)Lj4/a;

    move-result-object v5
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    iget-object v6, v5, Lj4/a;->e:Ljava/net/HttpURLConnection;

    :try_start_5
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v7

    div-int/lit8 v7, v7, 0x64
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-ne v7, v3, :cond_d

    const/4 v4, 0x1

    goto :goto_8

    :catchall_2
    move-exception p0

    goto :goto_d

    :catch_1
    move-exception v1

    goto :goto_a

    :catch_2
    :cond_d
    :goto_8
    if-eqz v4, :cond_e

    :try_start_6
    invoke-virtual {v6}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-virtual {v6}, Ljava/net/URLConnection;->getContentType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v1, v3, v4, p0}, Lj4/d;->a(Ljava/lang/String;Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;)La4/b0;

    move-result-object v1

    invoke-static {}, Lm4/b;->a()V

    goto :goto_9

    :cond_e
    new-instance v1, La4/b0;

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v5}, Lj4/a;->N()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, La4/b0;-><init>(Ljava/lang/Throwable;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :goto_9
    :try_start_7
    invoke-virtual {v5}, Lj4/a;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_c

    :catch_3
    move-exception v2

    invoke-static {v0, v2}, Lm4/b;->c(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    :goto_a
    :try_start_8
    new-instance v2, La4/b0;

    invoke-direct {v2, v1}, La4/b0;-><init>(Ljava/lang/Throwable;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-eqz v5, :cond_f

    :try_start_9
    invoke-virtual {v5}, Lj4/a;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_4

    goto :goto_b

    :catch_4
    move-exception v1

    invoke-static {v0, v1}, Lm4/b;->c(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_f
    :goto_b
    move-object v1, v2

    :goto_c
    if-eqz p0, :cond_10

    iget-object v0, v1, La4/b0;->a:Ljava/lang/Object;

    if-eqz v0, :cond_10

    sget-object v2, Lf4/g;->b:Lf4/g;

    check-cast v0, La4/j;

    iget-object v2, v2, Lf4/g;->a:Landroidx/collection/e;

    invoke-virtual {v2, p0, v0}, Landroidx/collection/e;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    return-object v1

    :goto_d
    if-eqz v5, :cond_11

    :try_start_a
    invoke-virtual {v5}, Lj4/a;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5

    goto :goto_e

    :catch_5
    move-exception v1

    invoke-static {v0, v1}, Lm4/b;->c(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_11
    :goto_e
    throw p0

    :goto_f
    iget-object v0, p0, La4/k;->b:Landroid/content/Context;

    check-cast v0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;

    iget-object v1, p0, La4/k;->c:Ljava/lang/Object;

    check-cast v1, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;

    iget-object p0, p0, La4/k;->d:Ljava/lang/Object;

    check-cast p0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;

    invoke-static {v0, v1, p0}, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;->a(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$SandboxContext;Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
