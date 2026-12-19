.class public interface abstract Lcom/samsung/android/rubin/sdk/common/SupportedRunestoneApi;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/rubin/sdk/common/SupportedRunestoneApi$Companion;,
        Lcom/samsung/android/rubin/sdk/common/SupportedRunestoneApi$WhenMappings;,
        Lcom/samsung/android/rubin/sdk/common/SupportedRunestoneApi$DefaultImpls;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/samsung/android/rubin/sdk/common/SupportedRunestoneApi$Companion;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/samsung/android/rubin/sdk/common/SupportedRunestoneApi$Companion;->$$INSTANCE:Lcom/samsung/android/rubin/sdk/common/SupportedRunestoneApi$Companion;

    sput-object v0, Lcom/samsung/android/rubin/sdk/common/SupportedRunestoneApi;->Companion:Lcom/samsung/android/rubin/sdk/common/SupportedRunestoneApi$Companion;

    return-void
.end method


# virtual methods
.method public abstract getModules()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end method

.method public abstract isChinaSupported()Z
.end method

.method public abstract isFeatureSupportDeviceRunestone()Z
.end method

.method public abstract isFullySupported()Z
.end method

.method public abstract isPartiallySupported()Z
.end method

.method public abstract isRunestoneLiteSupported()Z
.end method

.method public abstract isTurnedOn()Z
.end method
