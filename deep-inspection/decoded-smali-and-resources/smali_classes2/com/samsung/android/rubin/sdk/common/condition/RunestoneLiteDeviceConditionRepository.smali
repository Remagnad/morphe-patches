.class public final Lcom/samsung/android/rubin/sdk/common/condition/RunestoneLiteDeviceConditionRepository;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/rubin/sdk/common/condition/RunestoneLiteConditionRepository;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isLiteVersion(Landroid/content/Context;)Z
    .locals 0

    const-string p0, "ctx"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/samsung/android/rubin/sdk/common/condition/RunestoneLiteConditionKt;->isDeviceInitialVersionAboveUpsideCakeOS()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1}, Lcom/samsung/android/rubin/sdk/common/condition/RunestoneLiteConditionKt;->isTotalMemoryBelow3GB(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
