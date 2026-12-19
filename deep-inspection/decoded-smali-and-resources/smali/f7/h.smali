.class public final enum Lf7/h;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum e:Lf7/h;

.field public static final enum h:Lf7/h;

.field public static final enum i:Lf7/h;

.field public static final enum j:Lf7/h;

.field public static final enum k:Lf7/h;

.field public static final enum l:Lf7/h;

.field public static final enum m:Lf7/h;

.field public static final synthetic n:[Lf7/h;


# direct methods
.method public static constructor <clinit>()V
    .locals 15

    new-instance v0, Lf7/h;

    const-string v1, "NOT_STARTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lf7/h;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lf7/h;->e:Lf7/h;

    new-instance v1, Lf7/h;

    const-string v3, "BIND_FAILED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lf7/h;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lf7/h;->h:Lf7/h;

    new-instance v3, Lf7/h;

    const-string v5, "BINDING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lf7/h;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lf7/h;->i:Lf7/h;

    new-instance v5, Lf7/h;

    const-string v7, "CONNECTED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lf7/h;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lf7/h;->j:Lf7/h;

    new-instance v7, Lf7/h;

    const-string v9, "DISCONNECTED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lf7/h;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lf7/h;->k:Lf7/h;

    new-instance v9, Lf7/h;

    const-string v11, "SERVICE_NOT_USABLE"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lf7/h;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lf7/h;->l:Lf7/h;

    new-instance v11, Lf7/h;

    const-string v13, "REBIND_REQUIRED"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lf7/h;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lf7/h;->m:Lf7/h;

    const/4 v13, 0x7

    new-array v13, v13, [Lf7/h;

    aput-object v0, v13, v2

    aput-object v1, v13, v4

    aput-object v3, v13, v6

    aput-object v5, v13, v8

    aput-object v7, v13, v10

    aput-object v9, v13, v12

    aput-object v11, v13, v14

    sput-object v13, Lf7/h;->n:[Lf7/h;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lf7/h;
    .locals 1

    const-class v0, Lf7/h;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lf7/h;

    return-object p0
.end method

.method public static values()[Lf7/h;
    .locals 1

    sget-object v0, Lf7/h;->n:[Lf7/h;

    invoke-virtual {v0}, [Lf7/h;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lf7/h;

    return-object v0
.end method
