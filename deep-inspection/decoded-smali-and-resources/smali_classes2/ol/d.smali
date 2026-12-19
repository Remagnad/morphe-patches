.class public final Lol/d;
.super Lcom/honeyspace/common/ui/window/AlignedPanelWindow;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ly8/b;

.field public final h:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final i:Ljava/lang/String;

.field public j:Landroid/view/View;

.field public k:Lhc/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ly8/b;Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 8

    const-string v0, "oneUiSpaceAccessor"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    sget-object v4, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->ABOVE_TASKBAR:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    const/4 v5, 0x0

    const/16 v6, 0xa

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;ZILkotlin/jvm/internal/f;)V

    iput-object p2, p0, Lol/d;->e:Ly8/b;

    iput-object p3, p0, Lol/d;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const-string p1, "MoreTaskPanel"

    iput-object p1, p0, Lol/d;->i:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getAnchorView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lol/d;->j:Landroid/view/View;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "itemView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lol/d;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/honeyspace/common/ui/window/PanelWindow;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->destroy()V

    return-void
.end method

.method public final onCreate(Landroid/view/ViewGroup;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "root"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super/range {p0 .. p1}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->onCreate(Landroid/view/ViewGroup;)V

    iget-object v2, v0, Lol/d;->e:Ly8/b;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ly8/c;->a()Ly8/d;

    move-result-object v2

    check-cast v2, Lgl/q;

    invoke-virtual {v2}, Lgl/q;->getHoneyFactory()Lcom/honeyspace/sdk/HoneyFactory;

    move-result-object v2

    new-instance v9, Lcom/honeyspace/sdk/HoneyInfo;

    const/4 v4, 0x0

    const/4 v5, 0x0

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->MORETASKS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/sdk/HoneyInfo;-><init>(Lcom/honeyspace/sdk/Honey;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/f;)V

    new-instance v3, Lcom/honeyspace/sdk/HoneyData;

    const/4 v11, -0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xe

    const/16 v16, 0x0

    move-object v10, v3

    invoke-direct/range {v10 .. v16}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    invoke-interface {v2, v9, v3, v0}, Lcom/honeyspace/sdk/HoneyFactory;->create(Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/HoneyData;Landroid/content/Context;)Lcom/honeyspace/sdk/Honey;

    move-result-object v2

    if-eqz v2, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "honey : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, v0, Lol/d;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v3, :cond_0

    move-object v4, v2

    check-cast v4, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    invoke-virtual {v4, v3}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->setViewModelStoreParent(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)V

    :cond_0
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x11

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lhc/a;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Lhc/a;-><init>(Landroid/content/Context;)V

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Lhc/a;->a(Landroid/view/View;)V

    iput-object v1, v0, Lol/d;->k:Lhc/a;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0705af

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0705ad

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v3

    iget-object v4, v0, Lol/d;->k:Lhc/a;

    invoke-static {v4}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-static {v3, v4, v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v1

    sget-object v3, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v1}, Ly0/n0;->b(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v0, v0, Lol/d;->k:Lhc/a;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lhc/a;->a(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    new-instance v3, Lqd/g;

    const/4 v4, 0x1

    invoke-direct {v3, v1, v0, v2, v4}, Lqd/g;-><init>(Landroid/view/View;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v1, v3}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    :cond_2
    :goto_0
    return-void
.end method
