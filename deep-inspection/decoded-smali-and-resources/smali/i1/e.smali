.class public final Li1/e;
.super Landroidx/datastore/preferences/protobuf/z;
.source "SourceFile"


# static fields
.field private static final DEFAULT_INSTANCE:Li1/e;

.field private static volatile PARSER:Landroidx/datastore/preferences/protobuf/y0; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/datastore/preferences/protobuf/y0;"
        }
    .end annotation
.end field

.field public static final PREFERENCES_FIELD_NUMBER:I = 0x1


# instance fields
.field private preferences_:Landroidx/datastore/preferences/protobuf/o0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/datastore/preferences/protobuf/o0;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Li1/e;

    invoke-direct {v0}, Li1/e;-><init>()V

    sput-object v0, Li1/e;->DEFAULT_INSTANCE:Li1/e;

    const-class v1, Li1/e;

    invoke-static {v1, v0}, Landroidx/datastore/preferences/protobuf/z;->h(Ljava/lang/Class;Landroidx/datastore/preferences/protobuf/z;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/datastore/preferences/protobuf/z;-><init>()V

    sget-object v0, Landroidx/datastore/preferences/protobuf/o0;->h:Landroidx/datastore/preferences/protobuf/o0;

    iput-object v0, p0, Li1/e;->preferences_:Landroidx/datastore/preferences/protobuf/o0;

    return-void
.end method

.method public static synthetic i()Li1/e;
    .locals 1

    sget-object v0, Li1/e;->DEFAULT_INSTANCE:Li1/e;

    return-object v0
.end method

.method public static j(Li1/e;)Landroidx/datastore/preferences/protobuf/o0;
    .locals 2

    iget-object v0, p0, Li1/e;->preferences_:Landroidx/datastore/preferences/protobuf/o0;

    iget-boolean v1, v0, Landroidx/datastore/preferences/protobuf/o0;->e:Z

    if-nez v1, :cond_0

    invoke-virtual {v0}, Landroidx/datastore/preferences/protobuf/o0;->b()Landroidx/datastore/preferences/protobuf/o0;

    move-result-object v0

    iput-object v0, p0, Li1/e;->preferences_:Landroidx/datastore/preferences/protobuf/o0;

    :cond_0
    iget-object p0, p0, Li1/e;->preferences_:Landroidx/datastore/preferences/protobuf/o0;

    return-object p0
.end method

.method public static l()Li1/c;
    .locals 2

    sget-object v0, Li1/e;->DEFAULT_INSTANCE:Li1/e;

    sget-object v1, Landroidx/datastore/preferences/protobuf/y;->k:Landroidx/datastore/preferences/protobuf/y;

    invoke-virtual {v0, v1}, Li1/e;->d(Landroidx/datastore/preferences/protobuf/y;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/datastore/preferences/protobuf/w;

    check-cast v0, Li1/c;

    return-object v0
.end method

.method public static m(Ljava/io/FileInputStream;)Li1/e;
    .locals 4

    sget-object v0, Li1/e;->DEFAULT_INSTANCE:Li1/e;

    new-instance v1, Landroidx/datastore/preferences/protobuf/j;

    invoke-direct {v1, p0}, Landroidx/datastore/preferences/protobuf/j;-><init>(Ljava/io/FileInputStream;)V

    invoke-static {}, Landroidx/datastore/preferences/protobuf/q;->a()Landroidx/datastore/preferences/protobuf/q;

    move-result-object p0

    sget-object v2, Landroidx/datastore/preferences/protobuf/y;->j:Landroidx/datastore/preferences/protobuf/y;

    invoke-virtual {v0, v2}, Li1/e;->d(Landroidx/datastore/preferences/protobuf/y;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/datastore/preferences/protobuf/z;

    :try_start_0
    sget-object v2, Landroidx/datastore/preferences/protobuf/z0;->c:Landroidx/datastore/preferences/protobuf/z0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/datastore/preferences/protobuf/z0;->a(Ljava/lang/Class;)Landroidx/datastore/preferences/protobuf/d1;

    move-result-object v2

    iget-object v3, v1, Landroidx/datastore/preferences/protobuf/k;->d:Landroidx/datastore/preferences/protobuf/l;

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v3, Landroidx/datastore/preferences/protobuf/l;

    invoke-direct {v3, v1}, Landroidx/datastore/preferences/protobuf/l;-><init>(Landroidx/datastore/preferences/protobuf/k;)V

    :goto_0
    invoke-interface {v2, v0, v3, p0}, Landroidx/datastore/preferences/protobuf/d1;->a(Ljava/lang/Object;Landroidx/datastore/preferences/protobuf/c1;Landroidx/datastore/preferences/protobuf/q;)V

    invoke-interface {v2, v0}, Landroidx/datastore/preferences/protobuf/d1;->d(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v0}, Landroidx/datastore/preferences/protobuf/z;->g()Z

    move-result p0

    if-eqz p0, :cond_1

    check-cast v0, Li1/e;

    return-object v0

    :cond_1
    new-instance p0, Landroidx/datastore/preferences/protobuf/k1;

    invoke-direct {p0}, Landroidx/datastore/preferences/protobuf/k1;-><init>()V

    new-instance v0, Landroidx/datastore/preferences/protobuf/d0;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Landroidx/datastore/preferences/protobuf/d0;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    instance-of v0, v0, Landroidx/datastore/preferences/protobuf/d0;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    check-cast p0, Landroidx/datastore/preferences/protobuf/d0;

    throw p0

    :cond_2
    throw p0

    :catch_1
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    instance-of v0, v0, Landroidx/datastore/preferences/protobuf/d0;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    check-cast p0, Landroidx/datastore/preferences/protobuf/d0;

    throw p0

    :cond_3
    new-instance v0, Landroidx/datastore/preferences/protobuf/d0;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Landroidx/datastore/preferences/protobuf/d0;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final d(Landroidx/datastore/preferences/protobuf/y;)Ljava/lang/Object;
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    const/4 p1, 0x1

    packed-switch p0, :pswitch_data_0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_0
    sget-object p0, Li1/e;->PARSER:Landroidx/datastore/preferences/protobuf/y0;

    if-nez p0, :cond_1

    const-class p1, Li1/e;

    monitor-enter p1

    :try_start_0
    sget-object p0, Li1/e;->PARSER:Landroidx/datastore/preferences/protobuf/y0;

    if-nez p0, :cond_0

    new-instance p0, Landroidx/datastore/preferences/protobuf/x;

    invoke-direct {p0}, Landroidx/datastore/preferences/protobuf/x;-><init>()V

    sput-object p0, Li1/e;->PARSER:Landroidx/datastore/preferences/protobuf/y0;

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit p1

    goto :goto_2

    :goto_1
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_2
    return-object p0

    :pswitch_1
    sget-object p0, Li1/e;->DEFAULT_INSTANCE:Li1/e;

    return-object p0

    :pswitch_2
    new-instance p0, Li1/c;

    invoke-direct {p0}, Li1/c;-><init>()V

    return-object p0

    :pswitch_3
    new-instance p0, Li1/e;

    invoke-direct {p0}, Li1/e;-><init>()V

    return-object p0

    :pswitch_4
    const/4 p0, 0x2

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "preferences_"

    aput-object v1, p0, v0

    sget-object v0, Li1/d;->a:Landroidx/datastore/preferences/protobuf/n0;

    aput-object v0, p0, p1

    const-string p1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u00012"

    sget-object v0, Li1/e;->DEFAULT_INSTANCE:Li1/e;

    new-instance v1, Landroidx/datastore/preferences/protobuf/b1;

    invoke-direct {v1, v0, p1, p0}, Landroidx/datastore/preferences/protobuf/b1;-><init>(Landroidx/datastore/preferences/protobuf/z;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1

    :pswitch_5
    const/4 p0, 0x0

    return-object p0

    :pswitch_6
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final k()Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Li1/e;->preferences_:Landroidx/datastore/preferences/protobuf/o0;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method
