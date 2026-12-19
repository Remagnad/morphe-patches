.class public final enum Lag/b;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum h:Lag/b;

.field public static final synthetic i:[Lag/b;


# instance fields
.field public final e:I


# direct methods
.method public static constructor <clinit>()V
    .locals 12

    new-instance v0, Lag/b;

    const-string v1, "NO_ACTION"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lag/b;-><init>(Ljava/lang/String;II)V

    new-instance v1, Lag/b;

    const-string v4, "POSITIVE_IMPLICIT"

    const/4 v5, 0x2

    invoke-direct {v1, v4, v3, v5}, Lag/b;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lag/b;->h:Lag/b;

    new-instance v4, Lag/b;

    const-string v6, "POSITIVE_EXPLICIT"

    const/4 v7, 0x3

    invoke-direct {v4, v6, v5, v7}, Lag/b;-><init>(Ljava/lang/String;II)V

    new-instance v6, Lag/b;

    const-string v8, "NEGATIVE_IMPLICIT"

    const/4 v9, 0x4

    invoke-direct {v6, v8, v7, v9}, Lag/b;-><init>(Ljava/lang/String;II)V

    new-instance v8, Lag/b;

    const-string v10, "NEGATIVE_EXPLICIT"

    const/4 v11, 0x5

    invoke-direct {v8, v10, v9, v11}, Lag/b;-><init>(Ljava/lang/String;II)V

    new-array v10, v11, [Lag/b;

    aput-object v0, v10, v2

    aput-object v1, v10, v3

    aput-object v4, v10, v5

    aput-object v6, v10, v7

    aput-object v8, v10, v9

    sput-object v10, Lag/b;->i:[Lag/b;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lag/b;->e:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lag/b;
    .locals 1

    const-class v0, Lag/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lag/b;

    return-object p0
.end method

.method public static values()[Lag/b;
    .locals 1

    sget-object v0, Lag/b;->i:[Lag/b;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lag/b;

    return-object v0
.end method
