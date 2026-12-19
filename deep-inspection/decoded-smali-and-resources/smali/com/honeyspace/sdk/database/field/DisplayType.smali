.class public final enum Lcom/honeyspace/sdk/database/field/DisplayType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/database/field/DisplayType$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/database/field/DisplayType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/database/field/DisplayType;

.field public static final enum COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public static final Companion:Lcom/honeyspace/sdk/database/field/DisplayType$Companion;

.field public static final enum MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;


# instance fields
.field private final value:I


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/database/field/DisplayType;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/sdk/database/field/DisplayType;

    const-string v1, "MAIN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/honeyspace/sdk/database/field/DisplayType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/DisplayType;

    const-string v1, "COVER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/honeyspace/sdk/database/field/DisplayType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-static {}, Lcom/honeyspace/sdk/database/field/DisplayType;->$values()[Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->$VALUES:[Lcom/honeyspace/sdk/database/field/DisplayType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/DisplayType$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/sdk/database/field/DisplayType$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->Companion:Lcom/honeyspace/sdk/database/field/DisplayType$Companion;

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

    iput p3, p0, Lcom/honeyspace/sdk/database/field/DisplayType;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/DisplayType;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/database/field/DisplayType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/database/field/DisplayType;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->$VALUES:[Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/database/field/DisplayType;

    return-object v0
.end method


# virtual methods
.method public final getValue()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/field/DisplayType;->value:I

    return p0
.end method
