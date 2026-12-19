.class public final Lcom/samsung/android/rubin/sdk/module/inferenceengine/apppreference/countryapp/CountryAppModuleKt;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final countryAppModules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/samsung/android/rubin/sdk/module/inferenceengine/apppreference/countryapp/CountryAppModule;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/apppreference/countryapp/V25CountryAppModule;

    invoke-static {v0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/apppreference/countryapp/CountryAppModuleKt;->countryAppModules:Ljava/util/List;

    return-void
.end method

.method public static final getCountryAppModules()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/samsung/android/rubin/sdk/module/inferenceengine/apppreference/countryapp/CountryAppModule;",
            ">;>;"
        }
    .end annotation

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/apppreference/countryapp/CountryAppModuleKt;->countryAppModules:Ljava/util/List;

    return-object v0
.end method
