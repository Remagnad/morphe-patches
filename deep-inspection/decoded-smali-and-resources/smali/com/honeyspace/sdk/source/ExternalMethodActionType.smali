.class public final enum Lcom/honeyspace/sdk/source/ExternalMethodActionType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/source/ExternalMethodActionType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/source/ExternalMethodActionType;

.field public static final enum ADD_ITEM:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

.field public static final enum REMOVE_PAGE:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

.field public static final enum REMOVE_SHORTCUT:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

.field public static final enum REMOVE_WIDGET:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

.field public static final enum REPLACE_ITEM:Lcom/honeyspace/sdk/source/ExternalMethodActionType;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/source/ExternalMethodActionType;
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->ADD_ITEM:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->REMOVE_SHORTCUT:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->REMOVE_WIDGET:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->REPLACE_ITEM:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->REMOVE_PAGE:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    const-string v1, "ADD_ITEM"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/ExternalMethodActionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->ADD_ITEM:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    new-instance v0, Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    const-string v1, "REMOVE_SHORTCUT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/ExternalMethodActionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->REMOVE_SHORTCUT:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    new-instance v0, Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    const-string v1, "REMOVE_WIDGET"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/ExternalMethodActionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->REMOVE_WIDGET:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    new-instance v0, Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    const-string v1, "REPLACE_ITEM"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/ExternalMethodActionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->REPLACE_ITEM:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    new-instance v0, Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    const-string v1, "REMOVE_PAGE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/ExternalMethodActionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->REMOVE_PAGE:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    invoke-static {}, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->$values()[Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->$VALUES:[Lcom/honeyspace/sdk/source/ExternalMethodActionType;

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

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/source/ExternalMethodActionType;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/source/ExternalMethodActionType;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->$VALUES:[Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    return-object v0
.end method
