.class public final enum Li8/t;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum e:Li8/t;

.field public static final enum h:Li8/t;

.field public static final enum i:Li8/t;

.field public static final synthetic j:[Li8/t;


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    new-instance v0, Li8/t;

    const-string v1, "PORT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Li8/t;-><init>(Ljava/lang/String;I)V

    sput-object v0, Li8/t;->e:Li8/t;

    new-instance v1, Li8/t;

    const-string v3, "LAND"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Li8/t;-><init>(Ljava/lang/String;I)V

    sput-object v1, Li8/t;->h:Li8/t;

    new-instance v3, Li8/t;

    const-string v5, "SQUARE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Li8/t;-><init>(Ljava/lang/String;I)V

    sput-object v3, Li8/t;->i:Li8/t;

    const/4 v5, 0x3

    new-array v5, v5, [Li8/t;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Li8/t;->j:[Li8/t;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Li8/t;
    .locals 1

    const-class v0, Li8/t;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Li8/t;

    return-object p0
.end method

.method public static values()[Li8/t;
    .locals 1

    sget-object v0, Li8/t;->j:[Li8/t;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Li8/t;

    return-object v0
.end method
