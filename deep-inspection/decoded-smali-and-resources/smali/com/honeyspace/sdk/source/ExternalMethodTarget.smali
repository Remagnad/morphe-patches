.class public final enum Lcom/honeyspace/sdk/source/ExternalMethodTarget;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/source/ExternalMethodTarget;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/source/ExternalMethodTarget;

.field public static final enum APPLIST:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

.field public static final enum FOLDER:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

.field public static final enum HOTSEAT:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

.field public static final enum WORKSPACE:Lcom/honeyspace/sdk/source/ExternalMethodTarget;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/source/ExternalMethodTarget;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->WORKSPACE:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->APPLIST:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->HOTSEAT:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->FOLDER:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    const-string v1, "WORKSPACE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/ExternalMethodTarget;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->WORKSPACE:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    new-instance v0, Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    const-string v1, "APPLIST"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/ExternalMethodTarget;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->APPLIST:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    new-instance v0, Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    const-string v1, "HOTSEAT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/ExternalMethodTarget;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->HOTSEAT:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    new-instance v0, Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    const-string v1, "FOLDER"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/ExternalMethodTarget;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->FOLDER:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    invoke-static {}, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->$values()[Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->$VALUES:[Lcom/honeyspace/sdk/source/ExternalMethodTarget;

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

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/source/ExternalMethodTarget;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/source/ExternalMethodTarget;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->$VALUES:[Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    return-object v0
.end method
