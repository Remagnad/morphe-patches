.class public final enum Lcom/honeyspace/sdk/HoneyScreen$Name;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/HoneyScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Name"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/HoneyScreen$Name;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/HoneyScreen$Name;

.field public static final enum APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

.field public static final enum FINDER:Lcom/honeyspace/sdk/HoneyScreen$Name;

.field public static final enum HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

.field public static final enum RECENTS:Lcom/honeyspace/sdk/HoneyScreen$Name;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/HoneyScreen$Name;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/honeyspace/sdk/HoneyScreen$Name;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/sdk/HoneyScreen$Name;->RECENTS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/sdk/HoneyScreen$Name;->FINDER:Lcom/honeyspace/sdk/HoneyScreen$Name;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/sdk/HoneyScreen$Name;

    const-string v1, "HOME"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/HoneyScreen$Name;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    new-instance v0, Lcom/honeyspace/sdk/HoneyScreen$Name;

    const-string v1, "APPS"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/HoneyScreen$Name;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    new-instance v0, Lcom/honeyspace/sdk/HoneyScreen$Name;

    const-string v1, "RECENTS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/HoneyScreen$Name;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyScreen$Name;->RECENTS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    new-instance v0, Lcom/honeyspace/sdk/HoneyScreen$Name;

    const-string v1, "FINDER"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/HoneyScreen$Name;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyScreen$Name;->FINDER:Lcom/honeyspace/sdk/HoneyScreen$Name;

    invoke-static {}, Lcom/honeyspace/sdk/HoneyScreen$Name;->$values()[Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/HoneyScreen$Name;->$VALUES:[Lcom/honeyspace/sdk/HoneyScreen$Name;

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

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneyScreen$Name;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/HoneyScreen$Name;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyScreen$Name;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/HoneyScreen$Name;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/HoneyScreen$Name;->$VALUES:[Lcom/honeyspace/sdk/HoneyScreen$Name;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/HoneyScreen$Name;

    return-object v0
.end method
