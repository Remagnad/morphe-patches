.class public final enum Lcom/honeyspace/sdk/database/field/ContainerType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/database/field/ContainerType$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/database/field/ContainerType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/database/field/ContainerType;

.field public static final Companion:Lcom/honeyspace/sdk/database/field/ContainerType$Companion;

.field public static final enum FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

.field public static final enum ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

.field public static final enum STACK_WIDGET:Lcom/honeyspace/sdk/database/field/ContainerType;

.field public static final enum UNDEFINED:Lcom/honeyspace/sdk/database/field/ContainerType;


# instance fields
.field private final value:I


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/database/field/ContainerType;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/honeyspace/sdk/database/field/ContainerType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/database/field/ContainerType;->UNDEFINED:Lcom/honeyspace/sdk/database/field/ContainerType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/sdk/database/field/ContainerType;->STACK_WIDGET:Lcom/honeyspace/sdk/database/field/ContainerType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/sdk/database/field/ContainerType;

    const/4 v1, -0x1

    const-string v2, "UNDEFINED"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/honeyspace/sdk/database/field/ContainerType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->UNDEFINED:Lcom/honeyspace/sdk/database/field/ContainerType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/ContainerType;

    const-string v1, "ITEM_GROUP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/honeyspace/sdk/database/field/ContainerType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/ContainerType;

    const-string v1, "FOLDER"

    const/4 v3, 0x2

    invoke-direct {v0, v1, v3, v2}, Lcom/honeyspace/sdk/database/field/ContainerType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/ContainerType;

    const-string v1, "STACK_WIDGET"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v3}, Lcom/honeyspace/sdk/database/field/ContainerType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->STACK_WIDGET:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-static {}, Lcom/honeyspace/sdk/database/field/ContainerType;->$values()[Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->$VALUES:[Lcom/honeyspace/sdk/database/field/ContainerType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/ContainerType$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/sdk/database/field/ContainerType$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->Companion:Lcom/honeyspace/sdk/database/field/ContainerType$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/honeyspace/sdk/database/field/ContainerType;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/ContainerType;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/database/field/ContainerType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/database/field/ContainerType;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->$VALUES:[Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/database/field/ContainerType;

    return-object v0
.end method


# virtual methods
.method public final getValue()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/field/ContainerType;->value:I

    return p0
.end method
