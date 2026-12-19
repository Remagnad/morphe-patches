.class public final enum Lcom/honeyspace/common/postposition/PostPositionActionType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/common/postposition/PostPositionActionType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/common/postposition/PostPositionActionType;

.field public static final enum ADDED_INTO_FOLDER:Lcom/honeyspace/common/postposition/PostPositionActionType;

.field public static final enum ADD_APP_ITEM:Lcom/honeyspace/common/postposition/PostPositionActionType;

.field public static final enum FOLDER_CREATED:Lcom/honeyspace/common/postposition/PostPositionActionType;

.field public static final enum NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/common/postposition/PostPositionActionType;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/honeyspace/common/postposition/PostPositionActionType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/common/postposition/PostPositionActionType;->NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/common/postposition/PostPositionActionType;->ADD_APP_ITEM:Lcom/honeyspace/common/postposition/PostPositionActionType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/common/postposition/PostPositionActionType;->FOLDER_CREATED:Lcom/honeyspace/common/postposition/PostPositionActionType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/common/postposition/PostPositionActionType;->ADDED_INTO_FOLDER:Lcom/honeyspace/common/postposition/PostPositionActionType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/common/postposition/PostPositionActionType;

    const-string v1, "NO_ACTION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/postposition/PostPositionActionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/postposition/PostPositionActionType;->NO_ACTION:Lcom/honeyspace/common/postposition/PostPositionActionType;

    new-instance v0, Lcom/honeyspace/common/postposition/PostPositionActionType;

    const-string v1, "ADD_APP_ITEM"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/postposition/PostPositionActionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/postposition/PostPositionActionType;->ADD_APP_ITEM:Lcom/honeyspace/common/postposition/PostPositionActionType;

    new-instance v0, Lcom/honeyspace/common/postposition/PostPositionActionType;

    const-string v1, "FOLDER_CREATED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/postposition/PostPositionActionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/postposition/PostPositionActionType;->FOLDER_CREATED:Lcom/honeyspace/common/postposition/PostPositionActionType;

    new-instance v0, Lcom/honeyspace/common/postposition/PostPositionActionType;

    const-string v1, "ADDED_INTO_FOLDER"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/postposition/PostPositionActionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/postposition/PostPositionActionType;->ADDED_INTO_FOLDER:Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-static {}, Lcom/honeyspace/common/postposition/PostPositionActionType;->$values()[Lcom/honeyspace/common/postposition/PostPositionActionType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/common/postposition/PostPositionActionType;->$VALUES:[Lcom/honeyspace/common/postposition/PostPositionActionType;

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

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/common/postposition/PostPositionActionType;
    .locals 1

    const-class v0, Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/postposition/PostPositionActionType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/common/postposition/PostPositionActionType;
    .locals 1

    sget-object v0, Lcom/honeyspace/common/postposition/PostPositionActionType;->$VALUES:[Lcom/honeyspace/common/postposition/PostPositionActionType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/common/postposition/PostPositionActionType;

    return-object v0
.end method
