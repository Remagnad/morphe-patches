.class public interface abstract Lcom/samsung/android/rubin/sdk/common/result/RunestoneApiResultCode;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/rubin/sdk/common/result/RunestoneApiResultCode$Companion;,
        Lcom/samsung/android/rubin/sdk/common/result/RunestoneApiResultCode$WhenMappings;,
        Lcom/samsung/android/rubin/sdk/common/result/RunestoneApiResultCode$DefaultImpls;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final Companion:Lcom/samsung/android/rubin/sdk/common/result/RunestoneApiResultCode$Companion;

.field public static final NOT_RUNESTONE_API_RETURN:I = -0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/common/result/RunestoneApiResultCode$Companion;->$$INSTANCE:Lcom/samsung/android/rubin/sdk/common/result/RunestoneApiResultCode$Companion;

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/result/RunestoneApiResultCode;->Companion:Lcom/samsung/android/rubin/sdk/common/result/RunestoneApiResultCode$Companion;

    return-void
.end method


# virtual methods
.method public abstract fromContractCode(I)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation
.end method

.method public abstract getResultNotAllowedPackage()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public abstract getResultNotDefinedError()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public abstract getResultNotSupportedRunestoneVersion()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public abstract getResultRunestoneNotAvailable()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public abstract getResultSuccess()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public abstract mapToCode(Lcom/samsung/android/rubin/sdk/common/result/CommonCode;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/samsung/android/rubin/sdk/common/result/CommonCode;",
            ")TT;"
        }
    .end annotation
.end method

.method public abstract toApiResult(I)Lcom/samsung/android/rubin/sdk/common/result/ApiResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/samsung/android/rubin/sdk/common/result/ApiResult<",
            "Lmm/n;",
            "TT;>;"
        }
    .end annotation
.end method
