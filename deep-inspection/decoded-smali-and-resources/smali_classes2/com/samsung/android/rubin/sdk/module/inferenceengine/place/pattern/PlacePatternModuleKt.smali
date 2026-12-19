.class public final Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/pattern/PlacePatternModuleKt;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final placePatternModules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/pattern/PlacePatternModule;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/pattern/V10PlacePatternModule;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-class v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/pattern/V22PlacePatternModule;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-class v2, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/pattern/V30PlacePatternModule;

    aput-object v2, v0, v1

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/pattern/PlacePatternModuleKt;->placePatternModules:Ljava/util/List;

    return-void
.end method

.method public static final getPlacePatternModules()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/pattern/PlacePatternModule;",
            ">;>;"
        }
    .end annotation

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/pattern/PlacePatternModuleKt;->placePatternModules:Ljava/util/List;

    return-object v0
.end method
