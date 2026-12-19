.class public final enum Lha/r;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum e:Lha/r;

.field public static final enum h:Lha/r;

.field public static final enum i:Lha/r;

.field public static final enum j:Lha/r;

.field public static final enum k:Lha/r;

.field public static final synthetic l:[Lha/r;


# direct methods
.method public static constructor <clinit>()V
    .locals 11

    new-instance v0, Lha/r;

    const-string v1, "ONLY_DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lha/r;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lha/r;->e:Lha/r;

    new-instance v1, Lha/r;

    const-string v3, "EXCEPT_DEFAULT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lha/r;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lha/r;->h:Lha/r;

    new-instance v3, Lha/r;

    const-string v5, "ALL_BY_PAGE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lha/r;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lha/r;->i:Lha/r;

    new-instance v5, Lha/r;

    const-string v7, "ALL_AT_ONCE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lha/r;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lha/r;->j:Lha/r;

    new-instance v7, Lha/r;

    const-string v9, "ALL_AT_HOME"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lha/r;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lha/r;->k:Lha/r;

    const/4 v9, 0x5

    new-array v9, v9, [Lha/r;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lha/r;->l:[Lha/r;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lha/r;
    .locals 1

    const-class v0, Lha/r;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lha/r;

    return-object p0
.end method

.method public static values()[Lha/r;
    .locals 1

    sget-object v0, Lha/r;->l:[Lha/r;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lha/r;

    return-object v0
.end method
