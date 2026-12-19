.class public final enum Lnn/u;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum h:Lnn/u;

.field public static final enum i:Lnn/u;

.field public static final enum j:Lnn/u;

.field public static final enum k:Lnn/u;

.field public static final enum l:Lnn/u;

.field public static final enum m:Lnn/u;

.field public static final synthetic n:[Lnn/u;


# instance fields
.field public final e:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 14

    new-instance v0, Lnn/u;

    const-string v1, "http/1.0"

    const-string v2, "HTTP_1_0"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lnn/u;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lnn/u;->h:Lnn/u;

    new-instance v1, Lnn/u;

    const-string v2, "http/1.1"

    const-string v4, "HTTP_1_1"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lnn/u;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lnn/u;->i:Lnn/u;

    new-instance v2, Lnn/u;

    const-string v4, "spdy/3.1"

    const-string v6, "SPDY_3"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lnn/u;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lnn/u;->j:Lnn/u;

    new-instance v4, Lnn/u;

    const-string v6, "h2"

    const-string v8, "HTTP_2"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lnn/u;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lnn/u;->k:Lnn/u;

    new-instance v6, Lnn/u;

    const-string v8, "h2_prior_knowledge"

    const-string v10, "H2_PRIOR_KNOWLEDGE"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lnn/u;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lnn/u;->l:Lnn/u;

    new-instance v8, Lnn/u;

    const-string v10, "quic"

    const-string v12, "QUIC"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lnn/u;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v8, Lnn/u;->m:Lnn/u;

    const/4 v10, 0x6

    new-array v10, v10, [Lnn/u;

    aput-object v0, v10, v3

    aput-object v1, v10, v5

    aput-object v2, v10, v7

    aput-object v4, v10, v9

    aput-object v6, v10, v11

    aput-object v8, v10, v13

    sput-object v10, Lnn/u;->n:[Lnn/u;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lnn/u;->e:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;)Lnn/u;
    .locals 2

    const-string v0, "http/1.0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lnn/u;->h:Lnn/u;

    return-object p0

    :cond_0
    const-string v0, "http/1.1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lnn/u;->i:Lnn/u;

    return-object p0

    :cond_1
    const-string v0, "h2_prior_knowledge"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object p0, Lnn/u;->l:Lnn/u;

    return-object p0

    :cond_2
    const-string v0, "h2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object p0, Lnn/u;->k:Lnn/u;

    return-object p0

    :cond_3
    const-string v0, "spdy/3.1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object p0, Lnn/u;->j:Lnn/u;

    return-object p0

    :cond_4
    const-string v0, "quic"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object p0, Lnn/u;->m:Lnn/u;

    return-object p0

    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Unexpected protocol: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static valueOf(Ljava/lang/String;)Lnn/u;
    .locals 1

    const-class v0, Lnn/u;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lnn/u;

    return-object p0
.end method

.method public static values()[Lnn/u;
    .locals 1

    sget-object v0, Lnn/u;->n:[Lnn/u;

    invoke-virtual {v0}, [Lnn/u;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnn/u;

    return-object v0
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lnn/u;->e:Ljava/lang/String;

    return-object p0
.end method
