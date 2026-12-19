.class public final enum Lcom/honeyspace/sdk/database/field/HiddenType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/database/field/HiddenType$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/database/field/HiddenType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/database/field/HiddenType;

.field public static final Companion:Lcom/honeyspace/sdk/database/field/HiddenType$Companion;

.field public static final enum GAME:Lcom/honeyspace/sdk/database/field/HiddenType;

.field public static final enum TSS:Lcom/honeyspace/sdk/database/field/HiddenType;

.field public static final enum UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

.field public static final enum USER:Lcom/honeyspace/sdk/database/field/HiddenType;

.field public static final enum USER_AND_GAME:Lcom/honeyspace/sdk/database/field/HiddenType;

.field public static final enum XML:Lcom/honeyspace/sdk/database/field/HiddenType;


# instance fields
.field private final value:I


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/database/field/HiddenType;
    .locals 3

    const/4 v0, 0x6

    new-array v0, v0, [Lcom/honeyspace/sdk/database/field/HiddenType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/database/field/HiddenType;->XML:Lcom/honeyspace/sdk/database/field/HiddenType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/sdk/database/field/HiddenType;->USER:Lcom/honeyspace/sdk/database/field/HiddenType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/sdk/database/field/HiddenType;->GAME:Lcom/honeyspace/sdk/database/field/HiddenType;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/sdk/database/field/HiddenType;->USER_AND_GAME:Lcom/honeyspace/sdk/database/field/HiddenType;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/honeyspace/sdk/database/field/HiddenType;->TSS:Lcom/honeyspace/sdk/database/field/HiddenType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/sdk/database/field/HiddenType;

    const-string v1, "UNHIDDEN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/honeyspace/sdk/database/field/HiddenType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/HiddenType;

    const-string v1, "XML"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/honeyspace/sdk/database/field/HiddenType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/HiddenType;->XML:Lcom/honeyspace/sdk/database/field/HiddenType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/HiddenType;

    const-string v1, "USER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/honeyspace/sdk/database/field/HiddenType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/HiddenType;->USER:Lcom/honeyspace/sdk/database/field/HiddenType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/HiddenType;

    const-string v1, "GAME"

    const/4 v2, 0x3

    const/4 v3, 0x4

    invoke-direct {v0, v1, v2, v3}, Lcom/honeyspace/sdk/database/field/HiddenType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/HiddenType;->GAME:Lcom/honeyspace/sdk/database/field/HiddenType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/HiddenType;

    const-string v1, "USER_AND_GAME"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v3, v2}, Lcom/honeyspace/sdk/database/field/HiddenType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/HiddenType;->USER_AND_GAME:Lcom/honeyspace/sdk/database/field/HiddenType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/HiddenType;

    const/4 v1, 0x5

    const/16 v2, 0x8

    const-string v3, "TSS"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/database/field/HiddenType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/HiddenType;->TSS:Lcom/honeyspace/sdk/database/field/HiddenType;

    invoke-static {}, Lcom/honeyspace/sdk/database/field/HiddenType;->$values()[Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/database/field/HiddenType;->$VALUES:[Lcom/honeyspace/sdk/database/field/HiddenType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/HiddenType$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/sdk/database/field/HiddenType$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/HiddenType;->Companion:Lcom/honeyspace/sdk/database/field/HiddenType$Companion;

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

    iput p3, p0, Lcom/honeyspace/sdk/database/field/HiddenType;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/HiddenType;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/database/field/HiddenType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/database/field/HiddenType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/database/field/HiddenType;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/database/field/HiddenType;->$VALUES:[Lcom/honeyspace/sdk/database/field/HiddenType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/database/field/HiddenType;

    return-object v0
.end method


# virtual methods
.method public final getValue()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/field/HiddenType;->value:I

    return p0
.end method
