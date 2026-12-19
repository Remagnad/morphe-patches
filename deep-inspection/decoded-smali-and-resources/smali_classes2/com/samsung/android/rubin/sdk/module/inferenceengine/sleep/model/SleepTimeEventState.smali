.class public final enum Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

.field public static final enum BEFORE_BEDTIME:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

.field public static final enum BEFORE_WAKEUP_TIME:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

.field public static final Companion:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState$Companion;

.field public static final enum PROBABLY_ASLEEP:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

.field public static final enum UNKNOWN:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;


# instance fields
.field private final contractValue:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    const/4 v1, 0x0

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;->BEFORE_BEDTIME:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;->PROBABLY_ASLEEP:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;->BEFORE_WAKEUP_TIME:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;->UNKNOWN:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    const-string v1, "BEFORE_BEDTIME"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;->BEFORE_BEDTIME:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    const-string v1, "PROBABLY_ASLEEP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v1}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;->PROBABLY_ASLEEP:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    const-string v1, "BEFORE_WAKEUP_TIME"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v1}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;->BEFORE_WAKEUP_TIME:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v1}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;->UNKNOWN:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    invoke-static {}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;->$values()[Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;->$VALUES:[Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;->Companion:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;->contractValue:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;
    .locals 1

    const-class v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    return-object p0
.end method

.method public static values()[Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;->$VALUES:[Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;

    return-object v0
.end method


# virtual methods
.method public final getContractValue$sdk_release()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/SleepTimeEventState;->contractValue:Ljava/lang/String;

    return-object p0
.end method
