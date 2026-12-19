.class public final Leb/w2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Ljava/lang/String;

.field public h:Leb/u1;

.field public honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public i:Leb/i1;

.field public j:Lhb/i0;

.field public k:Leb/o2;

.field public l:Lcom/honeyspace/sdk/HoneySharedData;

.field public m:Lcom/honeyspace/ui/common/model/FolderType;

.field public n:Leb/w0;

.field public o:Lum/a;

.field public quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "OpenFolderStore"

    iput-object v0, p0, Leb/w2;->e:Ljava/lang/String;

    sget-object v0, Lcom/honeyspace/ui/common/model/FolderType$FullType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$FullType;

    iput-object v0, p0, Leb/w2;->m:Lcom/honeyspace/ui/common/model/FolderType;

    return-void
.end method

.method public static a(Leb/w2;Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 3

    iget-object v0, p0, Leb/w2;->m:Lcom/honeyspace/ui/common/model/FolderType;

    instance-of v0, v0, Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    if-eqz v0, :cond_1

    iget-object v0, p0, Leb/w2;->j:Lhb/i0;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lhb/i0;->H:Lcb/h;

    if-eqz v0, :cond_1

    new-instance v1, Landroid/util/Size;

    iget-object v0, v0, Lcb/h;->t:Lcb/i;

    invoke-virtual {v0}, Lcb/i;->d()I

    move-result v2

    invoke-virtual {v0}, Lcb/i;->c()I

    move-result v0

    invoke-direct {v1, v2, v0}, Landroid/util/Size;-><init>(II)V

    goto :goto_0

    :cond_0
    const-string p0, "folderViewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    new-instance v1, Landroid/util/Size;

    const/4 v0, -0x1

    invoke-direct {v1, v0, v0}, Landroid/util/Size;-><init>(II)V

    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p2, :cond_2

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    return-void
.end method


# virtual methods
.method public final b(Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Z)V
    .locals 1

    const-string v0, "accessibilityUtils"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Leb/w2;->h:Leb/u1;

    if-eqz p0, :cond_3

    if-eqz p3, :cond_2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f1300f9

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "context.resources.getString(R.string.folder_open)"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageDescription()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    const-string p3, ", "

    invoke-static {p1, p3, p2}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f1300f3

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "{\n                contex\u2026lder_close)\n            }"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_1
    invoke-interface {p0}, Leb/s1;->getContainer()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method

.method public final c()V
    .locals 7

    iget-object v0, p0, Leb/w2;->j:Lhb/i0;

    const/4 v1, 0x0

    const-string v2, "folderViewModel"

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lhb/i0;->n0()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Leb/w2;->j:Lhb/i0;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lhb/i0;->S0()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x7f6

    goto :goto_0

    :cond_1
    iget-object v0, p0, Leb/w2;->j:Lhb/i0;

    if-eqz v0, :cond_b

    instance-of v0, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    if-eqz v0, :cond_2

    const/16 v0, 0x3e8

    goto :goto_0

    :cond_2
    const/16 v0, 0x8b2

    :goto_0
    iget-object v3, p0, Leb/w2;->j:Lhb/i0;

    if-eqz v3, :cond_a

    invoke-virtual {v3}, Lhb/i0;->e0()Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, p0, Leb/w2;->m:Lcom/honeyspace/ui/common/model/FolderType;

    sget-object v4, Lcom/honeyspace/ui/common/model/FolderType$FullType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$FullType;

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, p0, Leb/w2;->n:Leb/w0;

    if-eqz v3, :cond_6

    iget-object v3, v3, Leb/w0;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;

    if-eqz v3, :cond_6

    iget-object p0, p0, Leb/w2;->j:Lhb/i0;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lhb/i0;->C()Lcom/honeyspace/sdk/BackgroundUtils;

    move-result-object v1

    const-string v2, "backgroundUtil"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v2, v3, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;->i:Z

    if-nez v2, :cond_3

    goto :goto_2

    :cond_3
    iget-object v2, p0, Lhb/i0;->H:Lcb/h;

    if-eqz v2, :cond_6

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;->j:Lbb/a;

    if-eqz v3, :cond_6

    new-instance v4, Landroid/graphics/Rect;

    iget v5, v2, Lcb/h;->p:I

    const/4 v6, 0x0

    iget v2, v2, Lcb/h;->q:I

    invoke-direct {v4, v6, v6, v2, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    const/16 v2, 0x12c

    int-to-float v2, v2

    invoke-virtual {p0}, Lhb/i0;->C()Lcom/honeyspace/sdk/BackgroundUtils;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;->FolderSetting:Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    invoke-interface {v5, v6}, Lcom/honeyspace/sdk/BackgroundUtils;->useHomeUpBlurFactor(Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {p0}, Lhb/i0;->C()Lcom/honeyspace/sdk/BackgroundUtils;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/BackgroundUtils;->getHomeUpBlurFactor()F

    move-result p0

    goto :goto_1

    :cond_4
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_1
    mul-float/2addr p0, v2

    float-to-int p0, p0

    iget-object v2, v3, Lbb/a;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/BlurBackground;

    invoke-virtual {v2, v1, v0, v4, p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/BlurBackground;->a(Lcom/honeyspace/sdk/BackgroundUtils;ILandroid/graphics/Rect;I)Landroid/view/SemBlurInfo$Builder;

    goto :goto_2

    :cond_5
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    :goto_2
    return-void

    :cond_7
    iget-object v3, p0, Leb/w2;->h:Leb/u1;

    if-eqz v3, :cond_9

    iget-object p0, p0, Leb/w2;->j:Lhb/i0;

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Lhb/i0;->C()Lcom/honeyspace/sdk/BackgroundUtils;

    move-result-object p0

    invoke-interface {v3, p0, v0}, Leb/s1;->a(Lcom/honeyspace/sdk/BackgroundUtils;I)V

    goto :goto_3

    :cond_8
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_9
    :goto_3
    return-void

    :cond_a
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_b
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_c
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_d
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final d()V
    .locals 4

    iget-object v0, p0, Leb/w2;->j:Lhb/i0;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "clearOpenFolder: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Leb/w2;->h:Leb/u1;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Leb/s1;->getContainer()Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    invoke-interface {v0}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->release()V

    :cond_0
    invoke-interface {v0}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->setAdapter(Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;)V

    :cond_2
    :goto_0
    iput-object v1, p0, Leb/w2;->h:Leb/u1;

    iget-object v0, p0, Leb/w2;->i:Leb/i1;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Leb/i1;->destroy()V

    :cond_3
    iput-object v1, p0, Leb/w2;->i:Leb/i1;

    return-void

    :cond_4
    const-string p0, "folderViewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final e(Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Z)V
    .locals 4

    iget-object v0, p0, Leb/w2;->n:Leb/w0;

    if-eqz v0, :cond_2

    iget-object v1, p0, Leb/w2;->i:Leb/i1;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "closeDialog animate: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " openFolderAnimator: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, 0x0

    if-eqz p3, :cond_1

    iget-object p3, p0, Leb/w2;->i:Leb/i1;

    if-eqz p3, :cond_1

    iget-boolean p3, v0, Leb/w0;->m:Z

    if-nez p3, :cond_0

    invoke-virtual {p0, p1, p2, v1}, Leb/w2;->k(Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Z)Lmm/n;

    const/4 p0, 0x1

    iput-boolean p0, v0, Leb/w0;->m:Z

    :cond_0
    return-void

    :cond_1
    invoke-virtual {p0, p1, p2, v1}, Leb/w2;->b(Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Z)V

    iget-object p0, p0, Leb/w2;->n:Leb/w0;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Leb/w0;->dismiss()V

    :cond_2
    return-void
.end method

.method public final f(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/honeyspace/ui/common/iconview/IconView;)V
    .locals 9

    const-string v1, "context"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "root"

    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Leb/w2;->h:Leb/u1;

    if-eqz v1, :cond_4

    invoke-interface {v1}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v7

    if-eqz v7, :cond_4

    iget-object v2, p0, Leb/w2;->k:Leb/o2;

    const/4 v5, 0x0

    if-eqz v2, :cond_3

    iget-object v2, p0, Leb/w2;->m:Lcom/honeyspace/ui/common/model/FolderType;

    iget-object v6, p0, Leb/w2;->j:Lhb/i0;

    if-eqz v6, :cond_2

    invoke-interface {v1}, Leb/s1;->getContainer()Landroid/view/View;

    move-result-object v1

    const-string v5, "folderType"

    invoke-static {v2, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "container"

    invoke-static {v1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v2, v2, Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    if-eqz v2, :cond_1

    sget-object v2, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Leb/h3;

    new-instance v3, Lqh/a;

    invoke-direct {v3}, Lqh/a;-><init>()V

    invoke-direct {v2, v1, p3, v6, v3}, Leb/h3;-><init>(Landroid/view/View;Lcom/honeyspace/ui/common/iconview/IconView;Lhb/i0;Lqh/a;)V

    goto :goto_0

    :cond_0
    new-instance v8, Leb/d3;

    move-object v2, v8

    move-object v3, p1

    move-object v4, p2

    move-object v5, v6

    move-object v6, p3

    move-object v7, v1

    invoke-direct/range {v2 .. v7}, Leb/d3;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lhb/i0;Lcom/honeyspace/ui/common/iconview/IconView;Landroid/view/View;)V

    goto :goto_0

    :cond_1
    new-instance v1, Leb/x2;

    move-object v2, v1

    move-object v3, p1

    move-object v4, p2

    move-object v5, v6

    move-object v6, p3

    invoke-direct/range {v2 .. v7}, Leb/x2;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lhb/i0;Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;)V

    :goto_0
    iput-object v2, p0, Leb/w2;->i:Leb/i1;

    goto :goto_1

    :cond_2
    const-string v0, "folderViewModel"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_3
    const-string v0, "containerFactory"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_4
    :goto_1
    return-void
.end method

.method public final g()V
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Leb/w2;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->close()V

    goto :goto_0

    :cond_0
    const-string p0, "quickOptionUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    iget-object p0, p0, Leb/w2;->h:Leb/u1;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Leb/s1;->destroy()V

    :cond_2
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Leb/w2;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final h()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;
    .locals 0

    iget-object p0, p0, Leb/w2;->h:Leb/u1;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final i()Z
    .locals 0

    iget-object p0, p0, Leb/w2;->h:Leb/u1;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final j(Landroid/content/Context;Landroid/view/LayoutInflater;Leb/o0;Lcom/honeyspace/common/utils/AccessibilityUtils;ILcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/ui/common/iconview/FolderIconView;Landroid/view/ViewGroup;)V
    .locals 23

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move/from16 v2, p5

    move-object/from16 v3, p6

    const-string v4, "context"

    invoke-static {v8, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "layoutInflater"

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "lifecycleOwner"

    invoke-static {v1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "accessibilityUtils"

    move-object/from16 v9, p4

    invoke-static {v9, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, v7, Leb/w2;->j:Lhb/i0;

    const-string v5, "folderViewModel"

    const/4 v6, 0x0

    if-eqz v4, :cond_1b

    iget-object v10, v4, Lhb/i0;->H:Lcb/h;

    if-eqz v10, :cond_0

    iget-object v10, v10, Lcb/h;->i:Lcom/honeyspace/ui/common/model/FolderType;

    iput-object v10, v7, Leb/w2;->m:Lcom/honeyspace/ui/common/model/FolderType;

    :cond_0
    iget-object v10, v7, Leb/w2;->k:Leb/o2;

    if-eqz v10, :cond_1a

    iget-object v11, v7, Leb/w2;->m:Lcom/honeyspace/ui/common/model/FolderType;

    const-string v12, "folderType"

    invoke-static {v11, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v11, v11, Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    const-string v12, "spaceInfo"

    const-string v13, "displayHelper"

    const-string v14, "honeyWindowController"

    const/4 v15, 0x0

    if-eqz v11, :cond_9

    iget-object v11, v10, Leb/o2;->honeyWindowController:Lcom/honeyspace/sdk/HoneyWindowController;

    if-eqz v11, :cond_8

    const v14, 0x7f0d00f7

    invoke-static {v0, v14, v6, v15}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v14

    check-cast v14, Lbb/s;

    invoke-virtual {v14, v4}, Lbb/s;->d(Lhb/i0;)V

    iget-object v4, v14, Lbb/s;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v4

    invoke-virtual {v14, v4}, Lbb/s;->c(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V

    move-object v4, v14

    check-cast v4, Lbb/t;

    iput-object v3, v4, Lbb/s;->r:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iget-object v3, v14, Lbb/s;->q:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    if-eqz v3, :cond_1

    invoke-virtual {v3, v2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateCurrentPage(I)V

    :cond_1
    invoke-virtual {v14, v1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v1, v10, Leb/o2;->displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

    if-eqz v1, :cond_7

    iget-object v2, v10, Leb/o2;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result v2

    iget-object v3, v14, Lbb/s;->k:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v4

    check-cast v4, Lbb/s;

    iput-object v4, v3, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    if-eqz v4, :cond_e

    iget-object v10, v4, Lbb/s;->p:Lhb/i0;

    if-eqz v10, :cond_2

    invoke-virtual {v3, v10}, Leb/u1;->setViewModel(Lhb/i0;)V

    :cond_2
    iget-object v10, v4, Lbb/s;->n:Lbb/u;

    iget-object v10, v10, Lbb/u;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderTitle;

    invoke-virtual {v3, v10}, Leb/u1;->setTitle(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;)V

    invoke-virtual {v3}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v10

    invoke-virtual {v10}, Lhb/i0;->m0()Z

    move-result v12

    if-eqz v12, :cond_3

    iget-object v12, v4, Lbb/s;->e:Landroid/widget/ImageView;

    invoke-virtual {v3, v12}, Leb/u1;->setAddAppsButton(Landroid/widget/ImageView;)V

    invoke-virtual {v10}, Lhb/i0;->q0()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->A()V

    :cond_3
    invoke-virtual {v10}, Lhb/i0;->o0()Z

    move-result v12

    if-eqz v12, :cond_4

    iget-object v12, v4, Lbb/s;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-virtual {v3, v12}, Leb/u1;->setColorButton(Landroid/widget/ImageView;)V

    new-instance v13, Leb/i3;

    invoke-direct {v13, v3, v4, v15}, Leb/i3;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;Lbb/s;I)V

    invoke-virtual {v12, v13}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;->a(Lhb/i0;)V

    :cond_4
    invoke-virtual {v10}, Lhb/i0;->q0()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->D()V

    :cond_5
    new-instance v10, Lfb/h;

    invoke-virtual {v3}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object v18

    invoke-virtual {v3}, Leb/u1;->getAddAppsButton()Landroid/widget/ImageView;

    move-result-object v19

    invoke-virtual {v3}, Leb/u1;->getColorButton()Landroid/widget/ImageView;

    move-result-object v20

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->getFrView()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v21

    const/16 v22, 0x1

    move-object/from16 v17, v10

    invoke-direct/range {v17 .. v22}, Lfb/h;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;Landroid/widget/ImageView;Landroid/widget/ImageView;Lcom/honeyspace/ui/common/FastRecyclerView;I)V

    invoke-virtual {v3, v10}, Leb/u1;->setKeyAction(Lfb/f;)V

    iget-object v10, v4, Lbb/s;->r:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v3, v1, v2, v11, v10}, Leb/u1;->s(Lcom/honeyspace/common/utils/DisplayHelper;ZLcom/honeyspace/sdk/HoneyWindowController;Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    new-instance v1, Lr9/b;

    const/16 v2, 0x10

    invoke-direct {v1, v2, v3}, Lr9/b;-><init>(ILjava/lang/Object;)V

    iget-object v2, v4, Lbb/s;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->setCancelCloseFolderOperation(Lum/a;)V

    goto/16 :goto_0

    :cond_6
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_7
    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_8
    invoke-static {v14}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_9
    iget-object v11, v10, Leb/o2;->honeyWindowController:Lcom/honeyspace/sdk/HoneyWindowController;

    if-eqz v11, :cond_19

    const v14, 0x7f0d00f6

    invoke-static {v0, v14, v6, v15}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v14

    check-cast v14, Lbb/q;

    invoke-virtual {v14, v4}, Lbb/q;->e(Lhb/i0;)V

    iget-object v4, v14, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v4

    invoke-virtual {v14, v4}, Lbb/q;->c(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V

    invoke-virtual {v14, v3}, Lbb/q;->d(Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    iget-object v3, v14, Lbb/q;->r:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    if-eqz v3, :cond_a

    invoke-virtual {v3, v2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateCurrentPage(I)V

    :cond_a
    invoke-virtual {v14, v1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v1, v10, Leb/o2;->displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

    if-eqz v1, :cond_18

    iget-object v2, v10, Leb/o2;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    if-eqz v2, :cond_17

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result v2

    iget-object v3, v14, Lbb/q;->k:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v4

    check-cast v4, Lbb/q;

    iput-object v4, v3, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz v4, :cond_e

    iget-object v10, v4, Lbb/q;->q:Lhb/i0;

    if-eqz v10, :cond_b

    invoke-virtual {v3, v10}, Leb/u1;->setViewModel(Lhb/i0;)V

    :cond_b
    iget-object v10, v4, Lbb/q;->n:Lbb/o;

    iget-object v10, v10, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    invoke-virtual {v3, v10}, Leb/u1;->setTitle(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;)V

    invoke-virtual {v3}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v10

    invoke-virtual {v10}, Lhb/i0;->m0()Z

    move-result v12

    if-eqz v12, :cond_c

    iget-object v12, v4, Lbb/q;->e:Landroid/widget/ImageView;

    invoke-virtual {v3, v12}, Leb/u1;->setAddAppsButton(Landroid/widget/ImageView;)V

    :cond_c
    invoke-virtual {v10}, Lhb/i0;->o0()Z

    move-result v10

    if-eqz v10, :cond_d

    iget-object v10, v4, Lbb/q;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-virtual {v3, v10}, Leb/u1;->setColorButton(Landroid/widget/ImageView;)V

    new-instance v12, Leb/z2;

    const/4 v13, 0x1

    invoke-direct {v12, v3, v4, v13}, Leb/z2;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;Lbb/q;I)V

    invoke-virtual {v10, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v12

    invoke-virtual {v10, v12}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;->a(Lhb/i0;)V

    :cond_d
    new-instance v10, Lfb/h;

    invoke-virtual {v3}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object v18

    invoke-virtual {v3}, Leb/u1;->getAddAppsButton()Landroid/widget/ImageView;

    move-result-object v19

    invoke-virtual {v3}, Leb/u1;->getColorButton()Landroid/widget/ImageView;

    move-result-object v20

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->getFrView()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v21

    const/16 v22, 0x0

    move-object/from16 v17, v10

    invoke-direct/range {v17 .. v22}, Lfb/h;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;Landroid/widget/ImageView;Landroid/widget/ImageView;Lcom/honeyspace/ui/common/FastRecyclerView;I)V

    invoke-virtual {v3, v10}, Leb/u1;->setKeyAction(Lfb/f;)V

    iget-object v4, v4, Lbb/q;->s:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v3, v1, v2, v11, v4}, Leb/u1;->s(Lcom/honeyspace/common/utils/DisplayHelper;ZLcom/honeyspace/sdk/HoneyWindowController;Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    :cond_e
    :goto_0
    iput-object v3, v7, Leb/w2;->h:Leb/u1;

    invoke-interface {v3}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v1

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    :cond_f
    iget-object v1, v7, Leb/w2;->j:Lhb/i0;

    if-eqz v1, :cond_16

    invoke-virtual {v1}, Lhb/i0;->L0()Z

    move-result v2

    if-nez v2, :cond_10

    iget v2, v1, Lhb/i0;->P:I

    const/4 v3, 0x5

    if-ne v2, v3, :cond_12

    :cond_10
    invoke-virtual {v1}, Lhb/i0;->X()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object v2

    const-string v3, "TaskbarState"

    invoke-static {v2, v3}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    if-eqz v2, :cond_11

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_11

    move v15, v3

    :cond_11
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "taskBarStateOn: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_12
    invoke-virtual {v1}, Lhb/i0;->e0()Z

    move-result v2

    if-eqz v2, :cond_14

    new-instance v10, Leb/w0;

    iget-object v1, v7, Leb/w2;->j:Lhb/i0;

    if-eqz v1, :cond_13

    iget-object v2, v7, Leb/w2;->m:Lcom/honeyspace/ui/common/model/FolderType;

    sget-object v3, Lcom/honeyspace/ui/common/model/FolderType$FullType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$FullType;

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    invoke-direct {v10, v8, v0, v1, v2}, Leb/w0;-><init>(Landroid/content/Context;Landroid/view/LayoutInflater;Lhb/i0;Z)V

    iget-object v0, v10, Leb/w0;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Leb/v2;

    invoke-direct {v14, v7, v6}, Leb/v2;-><init>(Leb/w2;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v0, Li1/a;

    const/16 v1, 0xc

    invoke-direct {v0, v1, v10, v7}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, v10, Leb/w0;->i:Lum/a;

    new-instance v11, Leb/k2;

    const/4 v6, 0x1

    move-object v0, v11

    move-object v1, v10

    move-object/from16 v2, p0

    move-object/from16 v3, p7

    move-object/from16 v4, p1

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v6}, Leb/k2;-><init>(Landroid/view/KeyEvent$Callback;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v11, v10, Leb/w0;->j:Lum/a;

    new-instance v6, Lr9/p;

    const/4 v5, 0x7

    move-object v0, v6

    move-object/from16 v3, p1

    move-object/from16 v4, p4

    invoke-direct/range {v0 .. v5}, Lr9/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v6, v10, Leb/w0;->k:Lum/a;

    invoke-virtual {v10}, Landroid/app/Dialog;->show()V

    iput-object v10, v7, Leb/w2;->n:Leb/w0;

    return-void

    :cond_13
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_14
    iget-object v0, v7, Leb/w2;->h:Leb/u1;

    if-eqz v0, :cond_15

    invoke-interface {v0}, Leb/s1;->getContainer()Landroid/view/View;

    move-result-object v2

    move-object/from16 v3, p8

    invoke-static {v7, v2, v3}, Leb/w2;->a(Leb/w2;Landroid/view/View;Landroid/view/ViewGroup;)V

    new-instance v2, Leb/u2;

    invoke-direct {v2, v1, v7}, Leb/u2;-><init>(Lhb/i0;Leb/w2;)V

    invoke-interface {v0, v2}, Leb/s1;->setCloseAction(Lum/a;)V

    :cond_15
    return-void

    :cond_16
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_17
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_18
    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_19
    invoke-static {v14}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_1a
    const-string v0, "containerFactory"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_1b
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6
.end method

.method public final k(Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Z)Lmm/n;
    .locals 9

    iget-object v6, p0, Leb/w2;->i:Leb/i1;

    if-eqz v6, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startDialogFolderAnim "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Leb/w2;->m:Lcom/honeyspace/ui/common/model/FolderType;

    sget-object v1, Lcom/honeyspace/ui/common/model/FolderType$PopupType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x12c

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x15e

    :goto_0
    invoke-interface {v6, v0, v1, p3}, Leb/i1;->d(JZ)V

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v7

    const-string v0, "startDialogFolderAnim$la\u2026da$19$lambda$18$lambda$17"

    invoke-static {v7, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lm6/s;

    const/4 v1, 0x6

    invoke-direct {v0, v1, v6}, Lm6/s;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v7, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v8, Lr8/k;

    move-object v0, v8

    move-object v1, v6

    move v2, p3

    move-object v3, p0

    move-object v4, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lr8/k;-><init>(Leb/i1;ZLeb/w2;Lcom/honeyspace/common/utils/AccessibilityUtils;Landroid/content/Context;)V

    invoke-virtual {v7, v8}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance p0, Ly0/g1;

    const/4 p1, 0x5

    invoke-direct {p0, p1, v6, v7}, Ly0/g1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v7, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v7}, Landroid/animation/ValueAnimator;->start()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return-object p0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
