.class public final enum Ltn/b;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum h:Ltn/b;

.field public static final enum i:Ltn/b;

.field public static final enum j:Ltn/b;

.field public static final enum k:Ltn/b;

.field public static final enum l:Ltn/b;

.field public static final enum m:Ltn/b;

.field public static final synthetic n:[Ltn/b;


# instance fields
.field public final e:I


# direct methods
.method public static constructor <clinit>()V
    .locals 16

    new-instance v0, Ltn/b;

    const-string v1, "NO_ERROR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Ltn/b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ltn/b;->h:Ltn/b;

    new-instance v1, Ltn/b;

    const-string v3, "PROTOCOL_ERROR"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Ltn/b;-><init>(Ljava/lang/String;II)V

    sput-object v1, Ltn/b;->i:Ltn/b;

    new-instance v3, Ltn/b;

    const-string v5, "INTERNAL_ERROR"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Ltn/b;-><init>(Ljava/lang/String;II)V

    sput-object v3, Ltn/b;->j:Ltn/b;

    new-instance v5, Ltn/b;

    const-string v7, "FLOW_CONTROL_ERROR"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Ltn/b;-><init>(Ljava/lang/String;II)V

    sput-object v5, Ltn/b;->k:Ltn/b;

    new-instance v7, Ltn/b;

    const-string v9, "REFUSED_STREAM"

    const/4 v10, 0x4

    const/4 v11, 0x7

    invoke-direct {v7, v9, v10, v11}, Ltn/b;-><init>(Ljava/lang/String;II)V

    sput-object v7, Ltn/b;->l:Ltn/b;

    new-instance v9, Ltn/b;

    const-string v12, "CANCEL"

    const/4 v13, 0x5

    const/16 v14, 0x8

    invoke-direct {v9, v12, v13, v14}, Ltn/b;-><init>(Ljava/lang/String;II)V

    sput-object v9, Ltn/b;->m:Ltn/b;

    new-instance v12, Ltn/b;

    const-string v15, "COMPRESSION_ERROR"

    const/4 v13, 0x6

    const/16 v10, 0x9

    invoke-direct {v12, v15, v13, v10}, Ltn/b;-><init>(Ljava/lang/String;II)V

    new-instance v15, Ltn/b;

    const-string v13, "CONNECT_ERROR"

    const/16 v8, 0xa

    invoke-direct {v15, v13, v11, v8}, Ltn/b;-><init>(Ljava/lang/String;II)V

    new-instance v13, Ltn/b;

    const-string v11, "ENHANCE_YOUR_CALM"

    const/16 v6, 0xb

    invoke-direct {v13, v11, v14, v6}, Ltn/b;-><init>(Ljava/lang/String;II)V

    new-instance v11, Ltn/b;

    const-string v14, "INADEQUATE_SECURITY"

    const/16 v4, 0xc

    invoke-direct {v11, v14, v10, v4}, Ltn/b;-><init>(Ljava/lang/String;II)V

    new-instance v4, Ltn/b;

    const-string v14, "HTTP_1_1_REQUIRED"

    const/16 v10, 0xd

    invoke-direct {v4, v14, v8, v10}, Ltn/b;-><init>(Ljava/lang/String;II)V

    new-array v6, v6, [Ltn/b;

    aput-object v0, v6, v2

    const/4 v0, 0x1

    aput-object v1, v6, v0

    const/4 v0, 0x2

    aput-object v3, v6, v0

    const/4 v0, 0x3

    aput-object v5, v6, v0

    const/4 v0, 0x4

    aput-object v7, v6, v0

    const/4 v0, 0x5

    aput-object v9, v6, v0

    const/4 v0, 0x6

    aput-object v12, v6, v0

    const/4 v0, 0x7

    aput-object v15, v6, v0

    const/16 v0, 0x8

    aput-object v13, v6, v0

    const/16 v0, 0x9

    aput-object v11, v6, v0

    aput-object v4, v6, v8

    sput-object v6, Ltn/b;->n:[Ltn/b;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Ltn/b;->e:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ltn/b;
    .locals 1

    const-class v0, Ltn/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ltn/b;

    return-object p0
.end method

.method public static values()[Ltn/b;
    .locals 1

    sget-object v0, Ltn/b;->n:[Ltn/b;

    invoke-virtual {v0}, [Ltn/b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ltn/b;

    return-object v0
.end method
