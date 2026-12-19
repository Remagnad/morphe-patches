.class public final enum Lnn/e0;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum h:Lnn/e0;

.field public static final enum i:Lnn/e0;

.field public static final enum j:Lnn/e0;

.field public static final enum k:Lnn/e0;

.field public static final enum l:Lnn/e0;

.field public static final synthetic m:[Lnn/e0;


# instance fields
.field public final e:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 12

    new-instance v0, Lnn/e0;

    const-string v1, "TLSv1.3"

    const-string v2, "TLS_1_3"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lnn/e0;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lnn/e0;->h:Lnn/e0;

    new-instance v1, Lnn/e0;

    const-string v2, "TLSv1.2"

    const-string v4, "TLS_1_2"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lnn/e0;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lnn/e0;->i:Lnn/e0;

    new-instance v2, Lnn/e0;

    const-string v4, "TLSv1.1"

    const-string v6, "TLS_1_1"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lnn/e0;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lnn/e0;->j:Lnn/e0;

    new-instance v4, Lnn/e0;

    const-string v6, "TLSv1"

    const-string v8, "TLS_1_0"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lnn/e0;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lnn/e0;->k:Lnn/e0;

    new-instance v6, Lnn/e0;

    const-string v8, "SSLv3"

    const-string v10, "SSL_3_0"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lnn/e0;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lnn/e0;->l:Lnn/e0;

    const/4 v8, 0x5

    new-array v8, v8, [Lnn/e0;

    aput-object v0, v8, v3

    aput-object v1, v8, v5

    aput-object v2, v8, v7

    aput-object v4, v8, v9

    aput-object v6, v8, v11

    sput-object v8, Lnn/e0;->m:[Lnn/e0;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lnn/e0;->e:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;)Lnn/e0;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "TLSv1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_1
    const-string v0, "SSLv3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_2
    const-string v0, "TLSv1.3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_3
    const-string v0, "TLSv1.2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_4
    const-string v0, "TLSv1.1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unexpected TLS version: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    sget-object p0, Lnn/e0;->k:Lnn/e0;

    return-object p0

    :pswitch_1
    sget-object p0, Lnn/e0;->l:Lnn/e0;

    return-object p0

    :pswitch_2
    sget-object p0, Lnn/e0;->h:Lnn/e0;

    return-object p0

    :pswitch_3
    sget-object p0, Lnn/e0;->i:Lnn/e0;

    return-object p0

    :pswitch_4
    sget-object p0, Lnn/e0;->j:Lnn/e0;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x1dfc3f27 -> :sswitch_4
        -0x1dfc3f26 -> :sswitch_3
        -0x1dfc3f25 -> :sswitch_2
        0x4b88569 -> :sswitch_1
        0x4c38896 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lnn/e0;
    .locals 1

    const-class v0, Lnn/e0;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lnn/e0;

    return-object p0
.end method

.method public static values()[Lnn/e0;
    .locals 1

    sget-object v0, Lnn/e0;->m:[Lnn/e0;

    invoke-virtual {v0}, [Lnn/e0;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnn/e0;

    return-object v0
.end method
