.class public final enum Lcom/honeyspace/sdk/source/BadgeType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/source/BadgeType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/source/BadgeType;

.field public static final enum DOT:Lcom/honeyspace/sdk/source/BadgeType;

.field public static final enum NONE:Lcom/honeyspace/sdk/source/BadgeType;

.field public static final enum NUMBER:Lcom/honeyspace/sdk/source/BadgeType;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/source/BadgeType;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/honeyspace/sdk/source/BadgeType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/source/BadgeType;->NONE:Lcom/honeyspace/sdk/source/BadgeType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/source/BadgeType;->NUMBER:Lcom/honeyspace/sdk/source/BadgeType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/sdk/source/BadgeType;->DOT:Lcom/honeyspace/sdk/source/BadgeType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/sdk/source/BadgeType;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/BadgeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/BadgeType;->NONE:Lcom/honeyspace/sdk/source/BadgeType;

    new-instance v0, Lcom/honeyspace/sdk/source/BadgeType;

    const-string v1, "NUMBER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/BadgeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/BadgeType;->NUMBER:Lcom/honeyspace/sdk/source/BadgeType;

    new-instance v0, Lcom/honeyspace/sdk/source/BadgeType;

    const-string v1, "DOT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/BadgeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/BadgeType;->DOT:Lcom/honeyspace/sdk/source/BadgeType;

    invoke-static {}, Lcom/honeyspace/sdk/source/BadgeType;->$values()[Lcom/honeyspace/sdk/source/BadgeType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/BadgeType;->$VALUES:[Lcom/honeyspace/sdk/source/BadgeType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/source/BadgeType;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/source/BadgeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/BadgeType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/source/BadgeType;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/BadgeType;->$VALUES:[Lcom/honeyspace/sdk/source/BadgeType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/source/BadgeType;

    return-object v0
.end method
