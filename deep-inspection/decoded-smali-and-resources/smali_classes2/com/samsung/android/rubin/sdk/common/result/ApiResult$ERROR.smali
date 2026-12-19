.class public final Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;
.super Lcom/samsung/android/rubin/sdk/common/result/ApiResult;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/common/result/ApiResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ERROR"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ResponseData:",
        "Ljava/lang/Object;",
        "ResultCode:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/samsung/android/rubin/sdk/common/result/ApiResult<",
        "TResponseData;TResultCode;>;"
    }
.end annotation


# instance fields
.field private final code:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TResultCode;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResultCode;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult;-><init>(Ljava/lang/Object;Lkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;->code:Ljava/lang/Object;

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;Ljava/lang/Object;ILjava/lang/Object;)Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;->getCode()Ljava/lang/Object;

    move-result-object p1

    :cond_0
    invoke-virtual {p0, p1}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;->copy(Ljava/lang/Object;)Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TResultCode;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;->getCode()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final copy(Ljava/lang/Object;)Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResultCode;)",
            "Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR<",
            "TResponseData;TResultCode;>;"
        }
    .end annotation

    new-instance p0, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;

    invoke-direct {p0, p1}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;-><init>(Ljava/lang/Object;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;

    invoke-virtual {p0}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;->getCode()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;->getCode()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public getCode()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TResultCode;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;->code:Ljava/lang/Object;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    invoke-virtual {p0}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;->getCode()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;->getCode()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    :goto_0
    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ERROR : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;->getCode()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
