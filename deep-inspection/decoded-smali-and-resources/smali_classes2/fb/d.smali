.class public final Lfb/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lfb/g;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lhb/i0;

.field public final h:Lum/f;

.field public final i:Leb/c2;

.field public final j:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lhb/i0;Leb/a2;Leb/c2;)V
    .locals 1

    const-string v0, "viewModel"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfb/d;->e:Lhb/i0;

    iput-object p2, p0, Lfb/d;->h:Lum/f;

    iput-object p3, p0, Lfb/d;->i:Leb/c2;

    const-string p1, "HomeAppOpenFolderLongClickAction"

    iput-object p1, p0, Lfb/d;->j:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Lcb/n;)V
    .locals 5

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lfb/d;->e:Lhb/i0;

    invoke-virtual {v0}, Lhb/i0;->N0()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p1, "skip open folder item long click while dragging"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lhb/i0;->O0()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p1, "skip open folder item long click while showing quickoption"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object v1, v0, Lhb/i0;->e0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v1

    if-ne v1, v2, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    move v1, v3

    :goto_0
    iget-object v4, p0, Lfb/d;->h:Lum/f;

    if-eqz v1, :cond_3

    invoke-virtual {p2}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v4, p0, p1, p2}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v2}, Lhb/i0;->v0(Lcom/honeyspace/sdk/HoneyState;Z)V

    goto :goto_1

    :cond_3
    iget-object p0, p0, Lfb/d;->i:Leb/c2;

    if-nez p0, :cond_4

    invoke-virtual {p2}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lhb/i0;->d1(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)V

    invoke-virtual {p2}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v4, p0, p1, p2}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_4
    iget-object p0, p0, Leb/c2;->a:Leb/b2;

    invoke-virtual {p2}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p2}, Leb/b2;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lfb/d;->j:Ljava/lang/String;

    return-object p0
.end method
