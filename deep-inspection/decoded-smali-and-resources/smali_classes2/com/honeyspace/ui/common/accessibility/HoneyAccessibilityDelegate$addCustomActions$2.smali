.class final Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->addCustomActions(Lcom/honeyspace/ui/common/iconview/IconView;Landroid/view/accessibility/AccessibilityNodeInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic $info:Landroid/view/accessibility/AccessibilityNodeInfo;

.field final synthetic $usInfo:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

.field final synthetic this$0:Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;Landroid/view/accessibility/AccessibilityNodeInfo;Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;->$usInfo:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    iput-object p2, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;->$info:Landroid/view/accessibility/AccessibilityNodeInfo;

    iput-object p3, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;->this$0:Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;->invoke(Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;)V
    .locals 1

    .line 2
    sget-object v0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->Companion:Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;->getREMOVE_FROM_HOME()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3
    iget-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;->$usInfo:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isItemInFolder()Z

    move-result p1

    if-nez p1, :cond_3

    .line 4
    iget-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;->$info:Landroid/view/accessibility/AccessibilityNodeInfo;

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;->this$0:Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;

    invoke-static {p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->access$getActions$p(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)Ljava/util/Map;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->INSTANCE:Lcom/honeyspace/ui/common/accessibility/CustomAction;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getREMOVE_FROM_HOME()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto/16 :goto_0

    .line 5
    :cond_0
    sget-object v0, Lcom/honeyspace/ui/common/quickoption/AddToHome;->Companion:Lcom/honeyspace/ui/common/quickoption/AddToHome$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/AddToHome$Companion;->getADD_TO_HOME()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 6
    iget-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;->this$0:Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p1

    const-string v0, "pref_lock_screen_layout"

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->get(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 7
    iget-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;->$info:Landroid/view/accessibility/AccessibilityNodeInfo;

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;->this$0:Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;

    invoke-static {p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->access$getActions$p(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)Ljava/util/Map;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->INSTANCE:Lcom/honeyspace/ui/common/accessibility/CustomAction;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getADD_TO_HOME_SCREEN()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto :goto_0

    .line 8
    :cond_1
    sget-object v0, Lcom/honeyspace/ui/common/quickoption/Disable;->Companion:Lcom/honeyspace/ui/common/quickoption/Disable$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/Disable$Companion;->getDISABLE()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;->$info:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 9
    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;->this$0:Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;

    invoke-static {p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->access$getActions$p(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)Ljava/util/Map;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->INSTANCE:Lcom/honeyspace/ui/common/accessibility/CustomAction;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getDISABLE()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 10
    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto :goto_0

    .line 11
    :cond_2
    sget-object v0, Lcom/honeyspace/ui/common/quickoption/Uninstall;->Companion:Lcom/honeyspace/ui/common/quickoption/Uninstall$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/Uninstall$Companion;->getUNINSTALL()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;->$info:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 12
    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;->this$0:Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;

    invoke-static {p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->access$getActions$p(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)Ljava/util/Map;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->INSTANCE:Lcom/honeyspace/ui/common/accessibility/CustomAction;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getUNINSTALL()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 13
    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    :cond_3
    :goto_0
    return-void
.end method
