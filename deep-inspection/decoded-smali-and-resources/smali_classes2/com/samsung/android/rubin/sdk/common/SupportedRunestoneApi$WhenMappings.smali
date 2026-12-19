.class public final synthetic Lcom/samsung/android/rubin/sdk/common/SupportedRunestoneApi$WhenMappings;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/common/SupportedRunestoneApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "WhenMappings"
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;->values()[Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;->ACCOUNT:Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v1, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;->ORIGINAL:Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v1, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;->DEVICE:Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    sput-object v0, Lcom/samsung/android/rubin/sdk/common/SupportedRunestoneApi$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method
