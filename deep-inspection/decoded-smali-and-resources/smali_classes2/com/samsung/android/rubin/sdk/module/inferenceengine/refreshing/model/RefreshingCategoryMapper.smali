.class public final Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingCategoryMapper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/rubin/sdk/common/ContractMapperInterface;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/samsung/android/rubin/sdk/common/ContractMapperInterface<",
        "Ljava/lang/String;",
        "Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingCategory;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isEnableToBundle()Z
    .locals 0

    invoke-static {p0}, Lcom/samsung/android/rubin/sdk/common/ContractMapperInterface$DefaultImpls;->isEnableToBundle(Lcom/samsung/android/rubin/sdk/common/ContractMapperInterface;)Z

    move-result p0

    return p0
.end method

.method public map(Ljava/lang/String;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingCategory;
    .locals 0

    const-string p0, "from"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    sget-object p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingCategory;->UNKNOWN:Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingCategory;

    .line 3
    :try_start_0
    invoke-static {p1}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingCategory;->valueOf(Ljava/lang/String;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingCategory;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method public bridge synthetic map(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingCategoryMapper;->map(Ljava/lang/String;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/refreshing/model/RefreshingCategory;

    move-result-object p0

    return-object p0
.end method
