.class public final Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final synthetic x:I


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:Lmm/j;

.field public final i:Lmm/j;

.field public final j:Lcom/honeyspace/sdk/HoneySharedData;

.field public final k:Lmm/j;

.field public final l:Lmm/j;

.field public final m:Lmm/j;

.field public final n:Lmm/j;

.field public final o:Lmm/j;

.field public final p:Lmm/j;

.field public final q:Lmm/j;

.field public final r:Lmm/j;

.field public final s:Lmm/j;

.field public final t:Lmm/j;

.field public final u:Lmm/j;

.field public v:Ljava/lang/Boolean;

.field public final w:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "MinusOneEditContent"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->e:Ljava/lang/String;

    new-instance p2, Lie/a1;

    const/16 v0, 0x8

    invoke-direct {p2, p1, v0}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->h:Lmm/j;

    new-instance p2, Lie/a1;

    const/16 v1, 0x9

    invoke-direct {p2, p1, v1}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->i:Lmm/j;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getHoneySpaceManager()Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySpaceManager;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->j:Lcom/honeyspace/sdk/HoneySharedData;

    new-instance p1, Lof/k;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lof/k;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->k:Lmm/j;

    new-instance p1, Lof/k;

    const/16 p2, 0xb

    invoke-direct {p1, p0, p2}, Lof/k;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->l:Lmm/j;

    new-instance p1, Lof/k;

    const/4 p2, 0x3

    invoke-direct {p1, p0, p2}, Lof/k;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->m:Lmm/j;

    new-instance p1, Lof/k;

    invoke-direct {p1, p0, v0}, Lof/k;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->n:Lmm/j;

    new-instance p1, Lof/k;

    const/4 p2, 0x4

    invoke-direct {p1, p0, p2}, Lof/k;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->o:Lmm/j;

    new-instance p1, Lof/k;

    const/16 p2, 0xa

    invoke-direct {p1, p0, p2}, Lof/k;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->p:Lmm/j;

    new-instance p1, Lof/k;

    const/4 p2, 0x6

    invoke-direct {p1, p0, p2}, Lof/k;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->q:Lmm/j;

    new-instance p1, Lof/k;

    invoke-direct {p1, p0, v1}, Lof/k;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->r:Lmm/j;

    new-instance p1, Lof/k;

    const/4 p2, 0x5

    invoke-direct {p1, p0, p2}, Lof/k;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->s:Lmm/j;

    new-instance p1, Lof/k;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Lof/k;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->t:Lmm/j;

    new-instance p1, Lof/k;

    const/4 p2, 0x7

    invoke-direct {p1, p0, p2}, Lof/k;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->u:Lmm/j;

    new-instance p1, Lof/k;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lof/k;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->w:Lmm/j;

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static final synthetic a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lkf/e;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getBinding()Lkf/e;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic b(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic c(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Llf/r;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getLayoutInfo()Llf/r;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic d(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lcom/honeyspace/ui/common/minusonepage/ResourceData;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getResourceData()Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic e(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p0

    return-object p0
.end method

.method public static f(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "componentName.packageName"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final getBackgroundRadius()Ljava/lang/Float;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->w:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    return-object p0
.end method

.method private final getBinding()Lkf/e;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->k:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkf/e;

    return-object p0
.end method

.method private final getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-object p0
.end method

.method private final getDisableMessage()Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->t:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    return-object p0
.end method

.method private final getDisableMessageText()Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getResourceData()Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getAppName()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const/4 v2, 0x0

    aput-object p0, v1, v2

    const p0, 0x7f13004c

    invoke-virtual {v0, p0, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "context.getString(R.stri\u2026h, resourceData?.appName)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final getFastRecyclerViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->m:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    return-object p0
.end method

.method private final getHoneySpaceManager()Lcom/honeyspace/sdk/HoneySpaceManager;
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySpaceManager$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object p0

    return-object p0
.end method

.method private final getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->i:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/HoneySpaceUtility;

    return-object p0
.end method

.method private final getLayoutInfo()Llf/r;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->o:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Llf/r;

    return-object p0
.end method

.method private final getPreview()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->s:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0
.end method

.method private final getRadio()Landroidx/appcompat/widget/AppCompatRadioButton;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->q:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/appcompat/widget/AppCompatRadioButton;

    return-object p0
.end method

.method private final getResourceData()Lcom/honeyspace/ui/common/minusonepage/ResourceData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->u:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    return-object p0
.end method

.method private final getSaLoggingHelper()Lpf/k;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->n:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lpf/k;

    return-object p0
.end method

.method private final getSettingButton()Landroid/widget/Button;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->r:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/Button;

    return-object p0
.end method

.method private final getSiblingContentSize()I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getSiblingContents()Lcn/j;

    move-result-object p0

    invoke-static {p0}, Lcn/m;->w0(Lcn/j;)I

    move-result p0

    return p0
.end method

.method private final getSiblingContents()Lcn/j;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcn/j;"
        }
    .end annotation

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    sget-object v0, Ljc/c0;->E:Ljc/c0;

    invoke-static {p0, v0}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p0

    return-object p0
.end method

.method private final getTitle()Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->p:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    return-object p0
.end method

.method private final getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->l:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    return-object p0
.end method

.method private final setContentEnabled(Ljava/lang/Boolean;)V
    .locals 8

    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->v:Ljava/lang/Boolean;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_9

    :cond_0
    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->v:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getResourceData()Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getAppName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "updateContentEnabled, "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getRadio()Landroidx/appcompat/widget/AppCompatRadioButton;

    move-result-object v0

    const/4 v2, 0x1

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getSiblingContentSize()I

    move-result v5

    if-eq v5, v2, :cond_2

    move v5, v4

    goto :goto_1

    :cond_2
    move v5, v3

    :goto_1
    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getPreview()Landroid/view/View;

    move-result-object v0

    const/4 v5, 0x4

    if-eqz p1, :cond_3

    move v6, v4

    goto :goto_2

    :cond_3
    move v6, v5

    :goto_2
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getSettingButton()Landroid/widget/Button;

    move-result-object v0

    if-nez p1, :cond_4

    move v6, v4

    goto :goto_3

    :cond_4
    move v6, v5

    :goto_3
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getDisableMessage()Landroid/widget/TextView;

    move-result-object v0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getDisableMessageText()Ljava/lang/String;

    move-result-object v6

    const-string v7, "null cannot be cast to non-null type kotlin.CharSequence"

    invoke-static {v6, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getDisableMessage()Landroid/widget/TextView;

    move-result-object v0

    if-eqz p1, :cond_5

    move v6, v3

    goto :goto_4

    :cond_5
    move v6, v4

    :goto_4
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getTitle()Landroid/widget/TextView;

    move-result-object v0

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const v7, 0x7f0602ec

    invoke-virtual {v6, v7}, Landroid/content/Context;->getColor(I)I

    move-result v6

    goto :goto_5

    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const v7, 0x7f0602ef

    invoke-virtual {v6, v7}, Landroid/content/Context;->getColor(I)I

    move-result v6

    :goto_5
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getBackgroundRadius()Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_7

    move v6, v2

    goto :goto_6

    :cond_7
    move v6, v4

    :goto_6
    if-eqz v6, :cond_8

    goto :goto_7

    :cond_8
    move-object v0, v1

    :goto_7
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    new-instance v6, Landroid/graphics/drawable/ShapeDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/ShapeDrawable;-><init>()V

    new-instance v7, Landroid/graphics/drawable/shapes/RoundRectShape;

    new-array v3, v3, [F

    aput v0, v3, v4

    aput v0, v3, v2

    const/4 v2, 0x2

    aput v0, v3, v2

    const/4 v2, 0x3

    aput v0, v3, v2

    aput v0, v3, v5

    const/4 v2, 0x5

    aput v0, v3, v2

    const/4 v2, 0x6

    aput v0, v3, v2

    const/4 v2, 0x7

    aput v0, v3, v2

    invoke-direct {v7, v3, v1, v1}, Landroid/graphics/drawable/shapes/RoundRectShape;-><init>([FLandroid/graphics/RectF;[F)V

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/ShapeDrawable;->setShape(Landroid/graphics/drawable/shapes/Shape;)V

    invoke-virtual {v6}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    if-eqz p1, :cond_9

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f0602eb

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    goto :goto_8

    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f0602ed

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    :goto_8
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_a
    :goto_9
    return-void
.end method


# virtual methods
.method public final g(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)Landroid/graphics/drawable/Drawable;
    .locals 5

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/16 v3, 0x280

    invoke-virtual {v2, v0, v3}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Landroid/content/pm/ApplicationInfo;)Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "context.packageManager.g\u2026lication(applicationInfo)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getAppPrevResId()I

    move-result v1

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    const-string v2, "resources"

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getNinePatchChunk()[B

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getAppPrevResId()I

    move-result p1

    invoke-virtual {v0, p1, v3}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    :cond_0
    if-nez v3, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3, p0, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getAppPrevResId()I

    move-result p1

    invoke-static {v0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3, p0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    :cond_2
    :goto_0
    return-object v3
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final h()V
    .locals 9

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getSiblingContents()Lcn/j;

    move-result-object v0

    new-instance v1, Ljc/q1;

    const/16 v2, 0xa

    invoke-direct {v1, v2, p0}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    invoke-static {v0, v1}, Lcn/m;->B0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v0

    new-instance v1, Lcn/f;

    invoke-direct {v1, v0}, Lcn/f;-><init>(Lcn/g;)V

    :goto_0
    invoke-virtual {v1}, Lcn/f;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->i(Z)V

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lof/l;

    const/4 v0, 0x0

    invoke-direct {v6, p0, v0}, Lof/l;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final i(Z)V
    .locals 4

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getResourceData()Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getAppName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "selectContent, "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getRadio()Landroidx/appcompat/widget/AppCompatRadioButton;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    const-string v0, ", "

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->h()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v2, 0x7f13007f

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getResourceData()Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getAppName()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v1

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type android.view.View"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getResourceData()Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getAppName()Ljava/lang/String;

    move-result-object v1

    :cond_2
    invoke-virtual {p1, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v2, 0x7f1301b9

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getResourceData()Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getAppName()Ljava/lang/String;

    move-result-object v1

    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :goto_2
    return-void
.end method

.method public final onAttachedToWindow()V
    .locals 4

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPageContents()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v1, Lof/m;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lof/m;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getRadio()Landroidx/appcompat/widget/AppCompatRadioButton;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->v:Ljava/lang/Boolean;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getSiblingContentSize()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    new-instance v1, Le2/a;

    const/16 v3, 0x18

    invoke-direct {v1, v3, p0}, Le2/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :try_start_0
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getPreview()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getResourceData()Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->g(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    const-string v1, "{\n        preview.apply \u2026background = it } }\n    }"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getResourceData()Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getAppName()Ljava/lang/String;

    move-result-object v2

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NameNotFoundException, "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    :goto_2
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getResourceData()Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object v0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getSettingButton()Landroid/widget/Button;

    move-result-object v1

    new-instance v2, Lv1/d;

    const/16 v3, 0x17

    invoke-direct {v2, v3, p0, v0}, Lv1/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getResourceData()Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object v0

    if-eqz v0, :cond_4

    sget-object v1, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "context"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->f(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/honeyspace/ui/common/util/PackageUtils;->isAppEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_3

    :cond_4
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_3
    invoke-direct {p0, v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->setContentEnabled(Ljava/lang/Boolean;)V

    return-void
.end method

.method public final onClick(Landroid/view/View;)V
    .locals 8

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type android.view.View"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getRadio()Landroidx/appcompat/widget/AppCompatRadioButton;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_2

    :cond_0
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->i(Z)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getSaLoggingHelper()Lpf/k;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getResourceData()Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->f(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_2

    goto :goto_3

    :cond_2
    const-string v1, "601"

    const-string v2, "6019"

    const-wide/16 v3, 0x0

    const-string v5, "com.google.android.googlequicksearchbox"

    invoke-static {p0, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    const-string v5, "1"

    if-eqz p0, :cond_3

    move-object p0, v5

    goto :goto_1

    :cond_3
    const-string p0, "2"

    :goto_1
    new-array p1, p1, [Lmm/f;

    new-instance v6, Lmm/f;

    const-string v7, "Location"

    invoke-direct {v6, v7, v5}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v5, 0x0

    aput-object v6, p1, v5

    invoke-static {p1}, Lnm/u;->v0([Lmm/f;)Ljava/util/LinkedHashMap;

    move-result-object v6

    const/4 v7, 0x4

    move-object v5, p0

    invoke-static/range {v0 .. v7}, Lpf/k;->e(Lpf/k;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/LinkedHashMap;I)V

    goto :goto_3

    :cond_4
    :goto_2
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    :cond_5
    :goto_3
    return-void
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.View"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 5

    invoke-super {p0, p1}, Landroid/view/View;->onWindowFocusChanged(Z)V

    const-string v0, "IsMinusOnePage"

    const-string v1, "GetWorkspaceLayoutParameter"

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->j:Lcom/honeyspace/sdk/HoneySharedData;

    const/4 v3, 0x0

    if-eqz p1, :cond_3

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getFastRecyclerViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    move-result-object p1

    const/4 v4, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-nez p1, :cond_0

    move p1, v4

    goto :goto_0

    :cond_0
    move p1, v3

    :goto_0
    if-eqz p1, :cond_3

    invoke-static {v2, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    if-eqz p1, :cond_1

    invoke-virtual {p1, v0, v4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->getResourceData()Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object p1

    if-eqz p1, :cond_2

    sget-object v0, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->f(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/honeyspace/ui/common/util/PackageUtils;->isAppEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    goto :goto_1

    :cond_2
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_1
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->setContentEnabled(Ljava/lang/Boolean;)V

    goto :goto_2

    :cond_3
    invoke-static {v2, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Bundle;

    if-eqz p0, :cond_4

    invoke-virtual {p0, v0, v3}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_4
    :goto_2
    return-void
.end method
