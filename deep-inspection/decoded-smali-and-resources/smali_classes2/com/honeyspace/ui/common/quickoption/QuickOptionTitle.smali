.class public final Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# instance fields
.field private dockedTaskbar:Z

.field private folderTitleText:Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;

.field private itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

.field private itemLabel:Ljava/lang/String;

.field private final layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    .line 1
    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    .line 2
    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 5
    sget-object p2, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    .line 3
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private final getTitle()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    const/4 v1, 0x0

    const-string v2, "itemInfo"

    if-eqz v0, :cond_6

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    const-string v3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem"

    invoke-static {v0, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    if-eqz v3, :cond_2

    invoke-interface {v3}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isFolderItem()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/honeyspace/ui/common/R$string;->folder_name_hint:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_1
    const-string p0, "{\n                    va\u2026      }\n                }"

    invoke-static {v0, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->itemLabel:Ljava/lang/String;

    if-nez v0, :cond_5

    const-string v0, ""

    :cond_5
    :goto_1
    return-object v0

    :cond_6
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private final initFolderTitleView(Z)V
    .locals 1

    sget v0, Lcom/honeyspace/ui/common/R$id;->quickoption_folder_title_text:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;->setDockedTaskbar(Z)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->settingTextView(Landroid/widget/TextView;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    if-eqz p1, :cond_0

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;->setItemInfo(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->folderTitleText:Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;

    return-void

    :cond_0
    const-string p0, "itemInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final initTitleContainerLayout(I)V
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getTitleInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->getContainerHeight()I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getTitleInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->getContainerLeftPadding()I

    move-result p1

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getTitleInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->getContainerTopPadding()I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getTitleInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->getContainerRightPadding()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getTitleInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->getContainerBottomPadding()I

    move-result v2

    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/view/View;->setPaddingRelative(IIII)V

    return-void
.end method

.method private final initTitleTextView()V
    .locals 2

    sget v0, Lcom/honeyspace/ui/common/R$id;->quickoption_title_text:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "textView"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->settingTextView(Landroid/widget/TextView;)V

    return-void
.end method

.method private final settingTextView(Landroid/widget/TextView;)V
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getTitleInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->getContainerLeftPadding()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getTitleInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->getContainerRightPadding()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getTitleInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->getGapBetweenTitleAndAppInfo()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getTitleInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->getAppInfoContainerWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getTitleInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->getTextSize()F

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$string;->folder_name_hint:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/honeyspace/ui/common/R$color;->quick_option_popup_title_folder_hint_color:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final closeKeyboard()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->folderTitleText:Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-class v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method

.method public final getDockedTaskbar()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->dockedTaskbar:Z

    return p0
.end method

.method public final getFolderTitleText()Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->folderTitleText:Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;

    return-object p0
.end method

.method public final init(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;ILjava/lang/String;Z)V
    .locals 1

    const-string v0, "itemInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    iput-object p3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->itemLabel:Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->initTitleContainerLayout(I)V

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isFolderItem()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0, p4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->initFolderTitleView(Z)V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->initTitleTextView()V

    :goto_0
    return-void
.end method

.method public final performRequest()V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->folderTitleText:Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setSelection(I)V

    :cond_0
    return-void
.end method

.method public final setDockedTaskbar(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->dockedTaskbar:Z

    return-void
.end method

.method public final setFolderTitleText(Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->folderTitleText:Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;

    return-void
.end method

.method public final titleInfo()Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->getTitle()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
