.class public final enum Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

.field public static final enum BEFORE_DRIVING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

.field public static final enum CANCEL_DRIVING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

.field public static final enum DRIVING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

.field public static final enum FINISH_DRIVING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

.field public static final enum PARKING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

.field public static final enum UNKNOWN:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;


# direct methods
.method private static final synthetic $values()[Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;
    .locals 3

    const/4 v0, 0x6

    new-array v0, v0, [Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    const/4 v1, 0x0

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->BEFORE_DRIVING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->DRIVING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->FINISH_DRIVING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->PARKING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->CANCEL_DRIVING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->UNKNOWN:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    const-string v1, "BEFORE_DRIVING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->BEFORE_DRIVING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    const-string v1, "DRIVING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->DRIVING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    const-string v1, "FINISH_DRIVING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->FINISH_DRIVING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    const-string v1, "PARKING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->PARKING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    const-string v1, "CANCEL_DRIVING"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->CANCEL_DRIVING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->UNKNOWN:Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    invoke-static {}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->$values()[Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->$VALUES:[Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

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

.method public static valueOf(Ljava/lang/String;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;
    .locals 1

    const-class v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    return-object p0
.end method

.method public static values()[Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;->$VALUES:[Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/android/rubin/sdk/module/inferenceengine/driving/model/DrivingState;

    return-object v0
.end method
