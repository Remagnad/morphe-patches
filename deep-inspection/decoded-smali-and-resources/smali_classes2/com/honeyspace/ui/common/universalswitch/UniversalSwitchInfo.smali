.class public final Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final action:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

.field private final anchorInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

.field private final appScreenViewTypeSupplier:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final componentName:Landroid/content/ComponentName;

.field private final honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field private final itemType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/ComponentName;Ljava/lang/String;Lum/a;Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;",
            "Landroid/content/ComponentName;",
            "Ljava/lang/String;",
            "Lum/a;",
            "Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            ")V"
        }
    .end annotation

    const-string v0, "anchorInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appScreenViewTypeSupplier"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "action"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyPot"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->anchorInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    iput-object p2, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->componentName:Landroid/content/ComponentName;

    iput-object p3, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->itemType:Ljava/lang/String;

    iput-object p4, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->appScreenViewTypeSupplier:Lum/a;

    iput-object p5, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->action:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    iput-object p6, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/ComponentName;Ljava/lang/String;Lum/a;Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/ui/common/entity/HoneyPot;ILjava/lang/Object;)Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->anchorInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->componentName:Landroid/content/ComponentName;

    :cond_1
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->itemType:Ljava/lang/String;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->appScreenViewTypeSupplier:Lum/a;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->action:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    :cond_4
    move-object v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-object p6, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    :cond_5
    move-object v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->copy(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/ComponentName;Ljava/lang/String;Lum/a;Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/ui/common/entity/HoneyPot;)Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->anchorInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    return-object p0
.end method

.method public final component2()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->componentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final component3()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->itemType:Ljava/lang/String;

    return-object p0
.end method

.method public final component4()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->appScreenViewTypeSupplier:Lum/a;

    return-object p0
.end method

.method public final component5()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->action:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    return-object p0
.end method

.method public final component6()Lcom/honeyspace/ui/common/entity/HoneyPot;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    return-object p0
.end method

.method public final copy(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/ComponentName;Ljava/lang/String;Lum/a;Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/ui/common/entity/HoneyPot;)Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;",
            "Landroid/content/ComponentName;",
            "Ljava/lang/String;",
            "Lum/a;",
            "Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            ")",
            "Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;"
        }
    .end annotation

    const-string p0, "anchorInfo"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "appScreenViewTypeSupplier"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "action"

    invoke-static {p5, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "honeyPot"

    invoke-static {p6, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;-><init>(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/ComponentName;Ljava/lang/String;Lum/a;Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    iget-object v1, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->anchorInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    iget-object v3, p1, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->anchorInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->componentName:Landroid/content/ComponentName;

    iget-object v3, p1, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->componentName:Landroid/content/ComponentName;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->itemType:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->itemType:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->appScreenViewTypeSupplier:Lum/a;

    iget-object v3, p1, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->appScreenViewTypeSupplier:Lum/a;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->action:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    iget-object v3, p1, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->action:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iget-object p1, p1, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->action:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    return-object p0
.end method

.method public final getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->anchorInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    return-object p0
.end method

.method public final getAppScreenViewTypeSupplier()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->appScreenViewTypeSupplier:Lum/a;

    return-object p0
.end method

.method public final getComponentName()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->componentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final getHoneyPot()Lcom/honeyspace/ui/common/entity/HoneyPot;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    return-object p0
.end method

.method public final getItemType()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->itemType:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->anchorInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->componentName:Landroid/content/ComponentName;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Landroid/content/ComponentName;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->itemType:Ljava/lang/String;

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->appScreenViewTypeSupplier:Lum/a;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->action:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->anchorInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    iget-object v1, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->componentName:Landroid/content/ComponentName;

    iget-object v2, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->itemType:Ljava/lang/String;

    iget-object v3, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->appScreenViewTypeSupplier:Lum/a;

    iget-object v4, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->action:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    iget-object p0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "UniversalSwitchInfo(anchorInfo="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", componentName="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", itemType="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", appScreenViewTypeSupplier="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", action="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", honeyPot="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
