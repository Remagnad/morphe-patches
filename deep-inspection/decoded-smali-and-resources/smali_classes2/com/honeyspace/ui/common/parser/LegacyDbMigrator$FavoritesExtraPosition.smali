.class final enum Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/parser/LegacyDbMigrator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FavoritesExtraPosition"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

.field public static final enum CELL_X:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

.field public static final enum CELL_Y:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

.field public static final enum CONTAINER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

.field public static final enum ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

.field public static final enum ITEM_TYPE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

.field public static final enum RANK:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

.field public static final enum SCREEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;


# instance fields
.field private final key:Ljava/lang/String;

.field private final type:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;
    .locals 3

    const/4 v0, 0x7

    new-array v0, v0, [Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->CONTAINER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->SCREEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->CELL_X:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->CELL_Y:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->RANK:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->ITEM_TYPE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    sget-object v1, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;->INTEGER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;

    const-string v2, "ID"

    const/4 v3, 0x0

    const-string v4, "_id"

    invoke-direct {v0, v2, v3, v4, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    const/4 v2, 0x1

    const-string v3, "container"

    const-string v4, "CONTAINER"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->CONTAINER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    const/4 v2, 0x2

    const-string v3, "screen"

    const-string v4, "SCREEN"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->SCREEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    const/4 v2, 0x3

    const-string v3, "cellX"

    const-string v4, "CELL_X"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->CELL_X:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    const/4 v2, 0x4

    const-string v3, "cellY"

    const-string v4, "CELL_Y"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->CELL_Y:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    const/4 v2, 0x5

    const-string v3, "rank"

    const-string v4, "RANK"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->RANK:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    const/4 v2, 0x6

    const-string v3, "itemType"

    const-string v4, "ITEM_TYPE"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->ITEM_TYPE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    invoke-static {}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->$values()[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->$VALUES:[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->key:Ljava/lang/String;

    iput-object p4, p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->type:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;
    .locals 1

    const-class v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->$VALUES:[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;

    return-object v0
.end method


# virtual methods
.method public final getKey()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->key:Ljava/lang/String;

    return-object p0
.end method

.method public final getType()Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FavoritesExtraPosition;->type:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;

    return-object p0
.end method
