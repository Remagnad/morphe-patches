.class public abstract enum Lq7/u;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements Lp7/d;


# static fields
.field public static final enum e:Lq7/t;

.field public static final synthetic h:[Lq7/u;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lq7/s;

    invoke-direct {v0}, Lq7/s;-><init>()V

    new-instance v1, Lq7/t;

    invoke-direct {v1}, Lq7/t;-><init>()V

    sput-object v1, Lq7/u;->e:Lq7/t;

    const/4 v2, 0x2

    new-array v2, v2, [Lq7/u;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    sput-object v2, Lq7/u;->h:[Lq7/u;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lq7/u;
    .locals 1

    const-class v0, Lq7/u;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lq7/u;

    return-object p0
.end method

.method public static values()[Lq7/u;
    .locals 1

    sget-object v0, Lq7/u;->h:[Lq7/u;

    invoke-virtual {v0}, [Lq7/u;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lq7/u;

    return-object v0
.end method
