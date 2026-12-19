.class public final enum Lcd/b;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum e:Lcd/b;

.field public static final enum h:Lcd/b;

.field public static final synthetic i:[Lcd/b;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcd/b;

    const-string v1, "PHONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcd/b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcd/b;->e:Lcd/b;

    new-instance v1, Lcd/b;

    const-string v3, "TABLET"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcd/b;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcd/b;->h:Lcd/b;

    const/4 v3, 0x2

    new-array v3, v3, [Lcd/b;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcd/b;->i:[Lcd/b;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcd/b;
    .locals 1

    const-class v0, Lcd/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcd/b;

    return-object p0
.end method

.method public static values()[Lcd/b;
    .locals 1

    sget-object v0, Lcd/b;->i:[Lcd/b;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcd/b;

    return-object v0
.end method
