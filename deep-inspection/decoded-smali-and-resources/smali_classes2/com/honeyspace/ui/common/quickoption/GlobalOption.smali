.class public Lcom/honeyspace/ui/common/quickoption/GlobalOption;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;
    }
.end annotation


# instance fields
.field public close:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final commonDataSource$delegate:Lmm/d;

.field private final context:Landroid/content/Context;

.field private final honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field private final iconResId:I

.field private final itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

.field private final labelResId:I

.field private final saLogging$delegate:Lmm/d;

.field private saLoggingDetail:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/Context;Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 1

    const-string v0, "itemInfo"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyPot"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->iconResId:I

    iput p2, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->labelResId:I

    iput-object p3, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    iput-object p4, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->context:Landroid/content/Context;

    iput-object p5, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const-string p1, ""

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->saLoggingDetail:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/ui/common/quickoption/GlobalOption$commonDataSource$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption$commonDataSource$2;-><init>(Lcom/honeyspace/ui/common/quickoption/GlobalOption;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->commonDataSource$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/ui/common/quickoption/GlobalOption$saLogging$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption$saLogging$2;-><init>(Lcom/honeyspace/ui/common/quickoption/GlobalOption;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->saLogging$delegate:Lmm/d;

    return-void
.end method

.method private final getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->commonDataSource$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-object p0
.end method

.method private final getSaLogging()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->saLogging$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method


# virtual methods
.method public final getClose()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->close:Lum/a;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "close"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getHoneyPot()Lcom/honeyspace/ui/common/entity/HoneyPot;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    return-object p0
.end method

.method public final getItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    return-object p0
.end method

.method public getLabelResId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->labelResId:I

    return p0
.end method

.method public final getSaLoggingDetail()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->saLoggingDetail:Ljava/lang/String;

    return-object p0
.end method

.method public isDisableOption(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z
    .locals 0

    const-string p0, "itemInfo"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final isEditLockMode()Z
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    const-string v0, "pref_lock_screen_layout"

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->get(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 11

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->context:Landroid/content/Context;

    sget-object p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->INSTANCE:Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->getScreenIdForQuickOptions(Lcom/honeyspace/ui/common/entity/HoneyPot;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->getEventIdForGlobalOption(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;

    move-result-object v4

    const-wide/16 v5, 0x0

    iget-object v7, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->saLoggingDetail:Ljava/lang/String;

    const/4 v8, 0x0

    const/16 v9, 0x28

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method public final setClose(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->close:Lum/a;

    return-void
.end method

.method public final setIconAndLabel(Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .locals 2

    const-string v0, "iconView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->iconResId:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$color;->quick_option_global_option_fg_color:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->labelResId:I

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "labelView.resources.getString(labelResId)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "-\n"

    const-string v0, ""

    invoke-static {p0, p1, v0}, Ldn/n;->y0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public final setSaLoggingDetail(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->saLoggingDetail:Ljava/lang/String;

    return-void
.end method

.method public final showEditLockPopup()V
    .locals 7

    sget-object v0, Lcom/honeyspace/ui/common/util/EditLockPopup;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "honeyPot.getView().context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    const-string p0, "honeyPot.getView().rootView"

    invoke-static {v2, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/ui/common/util/EditLockPopup;->createAndShow$default(Lcom/honeyspace/ui/common/util/EditLockPopup;Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;ILjava/lang/Object;)V

    return-void
.end method

.method public showToastMessage(Landroid/content/Context;ILjava/lang/String;)V
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p3, p0, v0

    invoke-virtual {p1, p2, p0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
