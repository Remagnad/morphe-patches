.class public final Lcom/samsung/android/rubin/sdk/module/state/observer/StateObserverKt;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final stateObserverModules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/samsung/android/rubin/sdk/module/state/observer/StateObserver;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/samsung/android/rubin/sdk/module/state/observer/V15StateObserver;

    invoke-static {v0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/state/observer/StateObserverKt;->stateObserverModules:Ljava/util/List;

    return-void
.end method

.method public static final getStateObserverModules()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/samsung/android/rubin/sdk/module/state/observer/StateObserver;",
            ">;>;"
        }
    .end annotation

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/state/observer/StateObserverKt;->stateObserverModules:Ljava/util/List;

    return-object v0
.end method
