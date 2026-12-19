.class public final Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "QuickOptionInfo"
.end annotation


# instance fields
.field private final deepShortcutList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/pm/ShortcutInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field private final itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

.field private final itemView:Landroid/view/View;

.field private final label:Ljava/lang/String;

.field private final notification:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Ljava/util/List;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            "Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/content/pm/ShortcutInfo;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/service/notification/StatusBarNotification;",
            ">;)V"
        }
    .end annotation

    const-string v0, "honeyPot"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemInfo"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemView"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deepShortcutList"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "notification"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->label:Ljava/lang/String;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    iput-object p4, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemView:Landroid/view/View;

    iput-object p5, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->deepShortcutList:Ljava/util/List;

    iput-object p6, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->notification:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;Ljava/lang/String;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Ljava/util/List;Ljava/util/List;ILjava/lang/Object;)Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->label:Ljava/lang/String;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    :cond_1
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemView:Landroid/view/View;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->deepShortcutList:Ljava/util/List;

    :cond_4
    move-object v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-object p6, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->notification:Ljava/util/List;

    :cond_5
    move-object v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->copy(Ljava/lang/String;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Ljava/util/List;Ljava/util/List;)Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->label:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Lcom/honeyspace/ui/common/entity/HoneyPot;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    return-object p0
.end method

.method public final component3()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    return-object p0
.end method

.method public final component4()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemView:Landroid/view/View;

    return-object p0
.end method

.method public final component5()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ShortcutInfo;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->deepShortcutList:Ljava/util/List;

    return-object p0
.end method

.method public final component6()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->notification:Ljava/util/List;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Ljava/util/List;Ljava/util/List;)Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            "Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/content/pm/ShortcutInfo;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/service/notification/StatusBarNotification;",
            ">;)",
            "Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;"
        }
    .end annotation

    const-string p0, "honeyPot"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "itemInfo"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "itemView"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "deepShortcutList"

    invoke-static {p5, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "notification"

    invoke-static {p6, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;-><init>(Ljava/lang/String;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Ljava/util/List;Ljava/util/List;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->label:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->label:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iget-object v3, p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    iget-object v3, p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemView:Landroid/view/View;

    iget-object v3, p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemView:Landroid/view/View;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->deepShortcutList:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->deepShortcutList:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->notification:Ljava/util/List;

    iget-object p1, p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->notification:Ljava/util/List;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getDeepShortcutList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ShortcutInfo;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->deepShortcutList:Ljava/util/List;

    return-object p0
.end method

.method public final getHoneyPot()Lcom/honeyspace/ui/common/entity/HoneyPot;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    return-object p0
.end method

.method public final getItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    return-object p0
.end method

.method public final getItemView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemView:Landroid/view/View;

    return-object p0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->label:Ljava/lang/String;

    return-object p0
.end method

.method public final getNotification()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/service/notification/StatusBarNotification;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->notification:Ljava/util/List;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->label:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->deepShortcutList:Ljava/util/List;

    const/16 v2, 0x1f

    invoke-static {v0, v1, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->notification:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->label:Ljava/lang/String;

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->itemView:Landroid/view/View;

    iget-object v4, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->deepShortcutList:Ljava/util/List;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->notification:Ljava/util/List;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "QuickOptionInfo(label="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", honeyPot="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", itemInfo="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", itemView="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", deepShortcutList="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", notification="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
