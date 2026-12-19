.class public final enum Leb/a4;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final synthetic h:[Leb/a4;


# instance fields
.field public final e:Ltm/a;


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Leb/a4;

    sget-object v1, Leb/v3;->s:Leb/v3;

    const-string v2, "TOP"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Leb/a4;-><init>(Ljava/lang/String;ILtm/a;)V

    new-instance v1, Leb/a4;

    sget-object v2, Leb/r3;->s:Leb/r3;

    const-string v4, "BOTTOM"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Leb/a4;-><init>(Ljava/lang/String;ILtm/a;)V

    const/4 v2, 0x2

    new-array v2, v2, [Leb/a4;

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    sput-object v2, Leb/a4;->h:[Leb/a4;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILtm/a;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Leb/a4;->e:Ltm/a;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Leb/a4;
    .locals 1

    const-class v0, Leb/a4;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Leb/a4;

    return-object p0
.end method

.method public static values()[Leb/a4;
    .locals 1

    sget-object v0, Leb/a4;->h:[Leb/a4;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Leb/a4;

    return-object v0
.end method
