.class public final enum Lug/a;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum h:Lug/a;

.field public static final enum i:Lug/a;

.field public static final enum j:Lug/a;

.field public static final enum k:Lug/a;

.field public static final synthetic l:[Lug/a;


# instance fields
.field public final e:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 9

    new-instance v0, Lug/a;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lug/a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lug/a;->h:Lug/a;

    new-instance v1, Lug/a;

    const-string v3, "TIME"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lug/a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lug/a;->i:Lug/a;

    new-instance v3, Lug/a;

    const-string v5, "PLACE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lug/a;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lug/a;->j:Lug/a;

    new-instance v5, Lug/a;

    const-string v7, "OCCASION"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lug/a;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lug/a;->k:Lug/a;

    const/4 v7, 0x4

    new-array v7, v7, [Lug/a;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lug/a;->l:[Lug/a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lug/a;->e:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lug/a;
    .locals 1

    const-class v0, Lug/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lug/a;

    return-object p0
.end method

.method public static values()[Lug/a;
    .locals 1

    sget-object v0, Lug/a;->l:[Lug/a;

    invoke-virtual {v0}, [Lug/a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lug/a;

    return-object v0
.end method
