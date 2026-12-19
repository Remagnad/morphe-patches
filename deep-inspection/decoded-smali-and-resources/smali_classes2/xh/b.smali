.class public final enum Lxh/b;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum e:Lxh/b;

.field public static final enum h:Lxh/b;

.field public static final enum i:Lxh/b;

.field public static final enum j:Lxh/b;

.field public static final enum k:Lxh/b;

.field public static final enum l:Lxh/b;

.field public static final enum m:Lxh/b;

.field public static final enum n:Lxh/b;

.field public static final enum o:Lxh/b;

.field public static final synthetic p:[Lxh/b;


# direct methods
.method public static constructor <clinit>()V
    .locals 16

    new-instance v0, Lxh/b;

    const-string v1, "AUTO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lxh/b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lxh/b;->e:Lxh/b;

    new-instance v1, Lxh/b;

    const-string v3, "ENGLISH"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lxh/b;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lxh/b;->h:Lxh/b;

    new-instance v3, Lxh/b;

    const-string v5, "FRENCH"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lxh/b;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lxh/b;->i:Lxh/b;

    new-instance v5, Lxh/b;

    const-string v7, "GERMAN"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lxh/b;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lxh/b;->j:Lxh/b;

    new-instance v7, Lxh/b;

    const-string v9, "ITALIAN"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lxh/b;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lxh/b;->k:Lxh/b;

    new-instance v9, Lxh/b;

    const-string v11, "SPANISH"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lxh/b;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lxh/b;->l:Lxh/b;

    new-instance v11, Lxh/b;

    const-string v13, "KOREAN"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lxh/b;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lxh/b;->m:Lxh/b;

    new-instance v13, Lxh/b;

    const-string v15, "CHINESE"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lxh/b;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lxh/b;->n:Lxh/b;

    new-instance v15, Lxh/b;

    const-string v14, "PORTUGUESE"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lxh/b;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lxh/b;->o:Lxh/b;

    const/16 v14, 0x9

    new-array v14, v14, [Lxh/b;

    aput-object v0, v14, v2

    aput-object v1, v14, v4

    aput-object v3, v14, v6

    aput-object v5, v14, v8

    aput-object v7, v14, v10

    const/4 v0, 0x5

    aput-object v9, v14, v0

    const/4 v0, 0x6

    aput-object v11, v14, v0

    const/4 v0, 0x7

    aput-object v13, v14, v0

    aput-object v15, v14, v12

    sput-object v14, Lxh/b;->p:[Lxh/b;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lxh/b;
    .locals 1

    const-class v0, Lxh/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lxh/b;

    return-object p0
.end method

.method public static values()[Lxh/b;
    .locals 1

    sget-object v0, Lxh/b;->p:[Lxh/b;

    invoke-virtual {v0}, [Lxh/b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lxh/b;

    return-object v0
.end method
