.class public interface abstract Lcom/honeyspace/sdk/source/PackageSource;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/PackageSource$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/sdk/source/PackageSource$Companion;

.field public static final PROFILE_UNLOCKED:Ljava/lang/String; = "PROFILE_UNLOCKED"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/PackageSource$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/PackageSource$Companion;

    sput-object v0, Lcom/honeyspace/sdk/source/PackageSource;->Companion:Lcom/honeyspace/sdk/source/PackageSource$Companion;

    return-void
.end method


# virtual methods
.method public abstract getActivityList()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getPackageUpdateEvent()Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/sdk/source/entity/PackageOperation;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getShortCutMap()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            "Ljava/util/List<",
            "Landroid/content/pm/LauncherActivityInfo;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract getWidgetMap()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            "Ljava/util/List<",
            "Landroid/appwidget/AppWidgetProviderInfo;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract isAppOnSdcard(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z
.end method

.method public abstract isComponentExist(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z
.end method

.method public abstract isExistWorkProfile()Z
.end method

.method public abstract isInvalidWidget(Ljava/lang/String;Landroid/os/UserHandle;Z)Z
.end method

.method public abstract isSafeMode()Z
.end method

.method public abstract updateWidgetMap()V
.end method
