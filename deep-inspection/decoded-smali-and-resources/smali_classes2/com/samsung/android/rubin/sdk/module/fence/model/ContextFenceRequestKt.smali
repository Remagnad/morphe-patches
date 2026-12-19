.class public final Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceRequestKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final toOriginalModel(Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceRequest;)Lcom/samsung/android/rubin/fence/ContextFenceRequest;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/samsung/android/rubin/fence/ContextFenceRequest;

    invoke-virtual {p0}, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceRequest;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/samsung/android/rubin/fence/ContextFenceRequest;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/samsung/android/rubin/fence/ContextFenceRequest;->getContextConditions()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {p0}, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceRequest;->getContextConditions()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public static final toSdkModel(Lcom/samsung/android/rubin/fence/ContextFenceRequest;)Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceRequest;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceRequest;

    invoke-virtual {p0}, Lcom/samsung/android/rubin/fence/ContextFenceRequest;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/samsung/android/rubin/fence/ContextFenceRequest;->getContextConditions()Ljava/util/ArrayList;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceRequest;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-object v0
.end method
