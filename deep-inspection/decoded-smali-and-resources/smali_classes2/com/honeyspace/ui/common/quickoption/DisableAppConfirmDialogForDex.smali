.class public final Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private configChecker:Lcom/honeyspace/common/utils/ConfigChecker;

.field private final context:Landroid/content/Context;

.field private final itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

.field private label:Ljava/lang/String;

.field private final panelWindowConfigCallback:Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex$panelWindowConfigCallback$1;

.field private final popupView:Landroid/view/View;

.field private final windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Landroid/view/WindowManager;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemInfo"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowManager"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    iput-object p3, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->popupView:Landroid/view/View;

    iput-object p4, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->windowManager:Landroid/view/WindowManager;

    new-instance p1, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex$panelWindowConfigCallback$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex$panelWindowConfigCallback$1;-><init>(Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->panelWindowConfigCallback:Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex$panelWindowConfigCallback$1;

    return-void
.end method

.method public static final synthetic access$closePopup(Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->closePopup()V

    return-void
.end method

.method public static final synthetic access$getConfigChecker$p(Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;)Lcom/honeyspace/common/utils/ConfigChecker;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->configChecker:Lcom/honeyspace/common/utils/ConfigChecker;

    return-object p0
.end method

.method private final closePopup()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->popupView:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->popupView:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->context:Landroid/content/Context;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->panelWindowConfigCallback:Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex$panelWindowConfigCallback$1;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    :cond_1
    return-void
.end method

.method private final disableApp()V
    .locals 6

    const-string v0, "Disabling has been failed"

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-interface {v1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    :try_start_0
    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    if-eqz v3, :cond_0

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-virtual {v3, v1, v4, v5}, Landroid/content/pm/PackageManager;->setApplicationEnabledSetting(Ljava/lang/String;II)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->context:Landroid/content/Context;

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :catch_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->context:Landroid/content/Context;

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    :goto_0
    return-void
.end method

.method private final setBodyText(Landroid/view/View;)V
    .locals 6

    sget v0, Lcom/honeyspace/ui/common/R$id;->disable_confirm_dialog_body_text:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    instance-of v0, p1, Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->context:Landroid/content/Context;

    sget v2, Lcom/honeyspace/ui/common/R$string;->disable_message:I

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->label:Ljava/lang/String;

    const-string v4, "label"

    if-eqz p0, :cond_3

    const/4 v5, 0x0

    aput-object p0, v3, v5

    if-eqz p0, :cond_2

    const/4 v1, 0x1

    aput-object p0, v3, v1

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void

    :cond_2
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private final setButtonView(Landroid/view/View;)V
    .locals 3

    sget v0, Lcom/honeyspace/ui/common/R$id;->disable_confirm_dialog_negative_button:I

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
    sget v0, Lcom/honeyspace/ui/common/R$id;->disable_confirm_dialog_positive_button:I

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
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getA11yLabel()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object v0, v2

    :goto_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->label:Ljava/lang/String;

    sget v0, Lcom/honeyspace/ui/common/R$id;->disable_confirm_dialog_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_2

    check-cast p1, Landroid/widget/TextView;

    goto :goto_2

    :cond_2
    move-object p1, v2

    :goto_2
    if-nez p1, :cond_3

    goto :goto_3

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->label:Ljava/lang/String;

    if-eqz p0, :cond_4

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_3
    return-void

    :cond_4
    const-string p0, "label"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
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
    sget v0, Lcom/honeyspace/ui/common/R$id;->disable_confirm_dialog_negative_button:I

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v0, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->closePopup()V

    goto :goto_2

    :cond_2
    :goto_1
    sget v0, Lcom/honeyspace/ui/common/R$id;->disable_confirm_dialog_positive_button:I

    if-nez p1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v0, :cond_4

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->closePopup()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->disableApp()V

    :cond_4
    :goto_2
    return-void
.end method

.method public final setUpViews(Landroid/view/View;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->setUpTitleView(Landroid/view/View;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->setBodyText(Landroid/view/View;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->setButtonView(Landroid/view/View;)V

    new-instance p1, Lcom/honeyspace/common/utils/ConfigChecker;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    const-string v1, "resources.configuration"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, v0}, Lcom/honeyspace/common/utils/ConfigChecker;-><init>(Landroid/content/res/Configuration;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->configChecker:Lcom/honeyspace/common/utils/ConfigChecker;

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->context:Landroid/content/Context;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex;->panelWindowConfigCallback:Lcom/honeyspace/ui/common/quickoption/DisableAppConfirmDialogForDex$panelWindowConfigCallback$1;

    invoke-virtual {p1, p0}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    return-void
.end method
