.class public final Lcom/samsung/android/rubin/sdk/module/generalpreference/lr/insertion/GeneralLRInsertionKt;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final insertionModules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/samsung/android/rubin/sdk/module/generalpreference/lr/insertion/GeneralLRInsertion;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/samsung/android/rubin/sdk/module/generalpreference/lr/insertion/V30GeneralLRInsertion;

    invoke-static {v0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/generalpreference/lr/insertion/GeneralLRInsertionKt;->insertionModules:Ljava/util/List;

    return-void
.end method

.method public static final getInsertionModules()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/samsung/android/rubin/sdk/module/generalpreference/lr/insertion/GeneralLRInsertion;",
            ">;>;"
        }
    .end annotation

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/generalpreference/lr/insertion/GeneralLRInsertionKt;->insertionModules:Ljava/util/List;

    return-object v0
.end method
