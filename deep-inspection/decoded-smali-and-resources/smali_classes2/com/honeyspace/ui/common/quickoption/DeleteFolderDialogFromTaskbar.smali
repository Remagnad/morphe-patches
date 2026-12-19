.class public final Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private configChecker:Lcom/honeyspace/common/utils/ConfigChecker;

.field private final context:Landroid/content/Context;

.field private final deleteFolderPopUp:Landroid/view/View;

.field private final honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field private final honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

.field private final itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

.field private final panelWindowConfigCallback:Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar$panelWindowConfigCallback$1;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Landroid/view/View;Landroid/view/WindowManager;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemInfo"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyPot"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowManager"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    iput-object p3, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p4, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p5, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p6, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->deleteFolderPopUp:Landroid/view/View;

    iput-object p7, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->windowManager:Landroid/view/WindowManager;

    new-instance p1, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar$panelWindowConfigCallback$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar$panelWindowConfigCallback$1;-><init>(Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->panelWindowConfigCallback:Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar$panelWindowConfigCallback$1;

    return-void
.end method

.method public static final synthetic access$closePopup(Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->closePopup()V

    return-void
.end method

.method public static final synthetic access$getConfigChecker$p(Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;)Lcom/honeyspace/common/utils/ConfigChecker;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->configChecker:Lcom/honeyspace/common/utils/ConfigChecker;

    return-object p0
.end method

.method public static final synthetic access$getHoneySharedData$p(Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;)Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method public static final synthetic access$getItemInfo$p(Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;)Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    return-object p0
.end method

.method private final closePopup()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->deleteFolderPopUp:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->deleteFolderPopUp:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->context:Landroid/content/Context;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->panelWindowConfigCallback:Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar$panelWindowConfigCallback$1;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    :cond_1
    return-void
.end method

.method private final deleteFolderFromTaskbar()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-interface {v1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isAppListItem()Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_3

    :cond_0
    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isLocked()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-interface {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p0

    instance-of v0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v0, :cond_1

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    :cond_1
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getRemoveLockedFolder()Lum/a;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar$deleteFolderFromTaskbar$1;

    invoke-direct {v4, p0, v1}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar$deleteFolderFromTaskbar$1;-><init>(Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x3

    const/4 v5, 0x0

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move v4, p0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_3
    :goto_0
    return-void
.end method

.method private final setBodyText(Landroid/view/View;)V
    .locals 1

    sget v0, Lcom/honeyspace/ui/common/R$id;->delete_folder_dialog_body_text:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$string;->quick_option_delete_folder_home_only_alert:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method private final setButtonView(Landroid/view/View;)V
    .locals 3

    sget v0, Lcom/honeyspace/ui/common/R$id;->delete_folder_dialog_negative_button:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/TextView;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    sget v0, Lcom/honeyspace/ui/common/R$id;->delete_folder_dialog_positive_button:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_2

    move-object v2, p1

    check-cast v2, Landroid/widget/TextView;

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/honeyspace/ui/common/R$color;->dialog_functional_confirm_text_color:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    return-void
.end method

.method private final setUpTitleView(Landroid/view/View;)V
    .locals 1

    sget v0, Lcom/honeyspace/ui/common/R$id;->delete_folder_dialog_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$string;->quick_option_delete_folder_alert_title:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    sget v0, Lcom/honeyspace/ui/common/R$id;->delete_folder_dialog_negative_button:I

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v0, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->closePopup()V

    goto :goto_2

    :cond_2
    :goto_1
    sget v0, Lcom/honeyspace/ui/common/R$id;->delete_folder_dialog_positive_button:I

    if-nez p1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v0, :cond_4

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->closePopup()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->deleteFolderFromTaskbar()V

    :cond_4
    :goto_2
    return-void
.end method

.method public final setUpViews(Landroid/view/View;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->setUpTitleView(Landroid/view/View;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->setBodyText(Landroid/view/View;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->setButtonView(Landroid/view/View;)V

    new-instance p1, Lcom/honeyspace/common/utils/ConfigChecker;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    const-string v1, "resources.configuration"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, v0}, Lcom/honeyspace/common/utils/ConfigChecker;-><init>(Landroid/content/res/Configuration;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->configChecker:Lcom/honeyspace/common/utils/ConfigChecker;

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->context:Landroid/content/Context;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar;->panelWindowConfigCallback:Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialogFromTaskbar$panelWindowConfigCallback$1;

    invoke-virtual {p1, p0}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    return-void
.end method
