.class public final enum Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

.field public static final enum FINISH_REFRESHING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

.field public static final enum REFRESHING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

.field public static final enum UNKNOWN:Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;


# direct methods
.method private static final synthetic $values()[Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    const/4 v1, 0x0

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;->REFRESHING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;->FINISH_REFRESHING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;->UNKNOWN:Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    const-string v1, "REFRESHING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;->REFRESHING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    const-string v1, "FINISH_REFRESHING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;->FINISH_REFRESHING:Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;->UNKNOWN:Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    invoke-static {}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;->$values()[Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;->$VALUES:[Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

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

.method public static valueOf(Ljava/lang/String;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;
    .locals 1

    const-class v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    return-object p0
.end method

.method public static values()[Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;->$VALUES:[Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingState;

    return-object v0
.end method
