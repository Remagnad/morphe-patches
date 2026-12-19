.class public final Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getMode$sdk_release(ZZ)Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;
    .locals 0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    sget-object p0, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;->ACCOUNT:Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    if-eqz p2, :cond_1

    sget-object p0, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;->DEVICE:Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    if-nez p2, :cond_2

    sget-object p0, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;->ORIGINAL:Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;

    goto :goto_0

    :cond_2
    if-nez p1, :cond_3

    if-nez p2, :cond_3

    sget-object p0, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;->UNAVAILABLE:Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;

    goto :goto_0

    :cond_3
    sget-object p0, Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;->UNAVAILABLE:Lcom/samsung/android/rubin/sdk/module/state/model/RunestoneOperationMode;

    :goto_0
    return-object p0
.end method
