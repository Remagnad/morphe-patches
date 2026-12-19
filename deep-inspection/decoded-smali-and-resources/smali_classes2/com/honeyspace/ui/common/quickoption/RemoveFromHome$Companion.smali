.class public final Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$isSmartSwitchRestoredItem(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;Lcom/honeyspace/sdk/source/entity/BaseItem;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;->isSmartSwitchRestoredItem(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result p0

    return p0
.end method

.method private final isSmartSwitchRestoredItem(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z
    .locals 2

    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_2

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/entity/IconState;

    sget-object p1, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    if-eq p0, p1, :cond_1

    sget-object p1, Lcom/honeyspace/sdk/source/entity/IconState;->SCLOUD_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    if-eq p0, p1, :cond_1

    sget-object p1, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isDenyIconState(Lcom/honeyspace/sdk/source/entity/IconState;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :cond_1
    :goto_0
    return v0

    :cond_2
    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    if-eqz p0, :cond_5

    check-cast p1, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getRestored()I

    move-result p0

    sget-object p1, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p1

    if-eq p0, p1, :cond_4

    sget-object p1, Lcom/honeyspace/sdk/source/entity/IconState;->SCLOUD_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p1

    if-eq p0, p1, :cond_4

    sget-object p1, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isDenyIconState(I)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_1

    :cond_3
    move v0, v1

    :cond_4
    :goto_1
    return v0

    :cond_5
    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/StackedWidgetItem;

    if-eqz p0, :cond_8

    check-cast p1, Lcom/honeyspace/sdk/source/entity/StackedWidgetItem;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/StackedWidgetItem;->getRestored()I

    move-result p0

    sget-object p1, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p1

    if-eq p0, p1, :cond_7

    sget-object p1, Lcom/honeyspace/sdk/source/entity/IconState;->SCLOUD_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p1

    if-eq p0, p1, :cond_7

    sget-object p1, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isDenyIconState(I)Z

    move-result p0

    if-eqz p0, :cond_6

    goto :goto_2

    :cond_6
    move v0, v1

    :cond_7
    :goto_2
    return v0

    :cond_8
    return v1
.end method


# virtual methods
.method public final getREMOVE_FROM_HOME()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;
    .locals 0

    invoke-static {}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->access$getREMOVE_FROM_HOME$cp()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object p0

    return-object p0
.end method
