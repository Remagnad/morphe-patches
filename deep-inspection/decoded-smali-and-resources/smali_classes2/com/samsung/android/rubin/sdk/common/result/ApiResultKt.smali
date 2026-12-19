.class public final Lcom/samsung/android/rubin/sdk/common/result/ApiResultKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final notSupportedError(Lcom/samsung/android/rubin/sdk/common/result/RunestoneApiResultCode;)Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<ResponseData:",
            "Ljava/lang/Object;",
            "ResultCode:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/samsung/android/rubin/sdk/common/result/RunestoneApiResultCode<",
            "TResultCode;>;)",
            "Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR<",
            "TResponseData;TResultCode;>;"
        }
    .end annotation

    const-string v0, "targetCode"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;

    invoke-interface {p0}, Lcom/samsung/android/rubin/sdk/common/result/RunestoneApiResultCode;->getResultNotSupportedRunestoneVersion()Ljava/lang/Object;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/samsung/android/rubin/sdk/common/result/ApiResult$ERROR;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method
