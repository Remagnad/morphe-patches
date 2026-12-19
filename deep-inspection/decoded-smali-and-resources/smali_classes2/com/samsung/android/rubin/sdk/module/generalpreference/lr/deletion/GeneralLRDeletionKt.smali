.class public final Lcom/samsung/android/rubin/sdk/module/generalpreference/lr/deletion/GeneralLRDeletionKt;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final deletionModules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/samsung/android/rubin/sdk/module/generalpreference/lr/deletion/GeneralLRDeletion;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/samsung/android/rubin/sdk/module/generalpreference/lr/deletion/V30GeneralLRDeletion;

    invoke-static {v0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/generalpreference/lr/deletion/GeneralLRDeletionKt;->deletionModules:Ljava/util/List;

    return-void
.end method

.method public static final getDeletionModules()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/samsung/android/rubin/sdk/module/generalpreference/lr/deletion/GeneralLRDeletion;",
            ">;>;"
        }
    .end annotation

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/generalpreference/lr/deletion/GeneralLRDeletionKt;->deletionModules:Ljava/util/List;

    return-object v0
.end method
