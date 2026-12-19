.class public final Lic/n;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lcom/honeyspace/ui/common/quickoption/DragItemInfo;

.field public h:I

.field public final synthetic i:Landroid/view/DragEvent;

.field public final synthetic j:Lic/o;

.field public final synthetic k:Lcom/honeyspace/ui/common/iconview/IconView;


# direct methods
.method public constructor <init>(Landroid/view/DragEvent;Lic/o;Lcom/honeyspace/ui/common/iconview/IconView;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lic/n;->i:Landroid/view/DragEvent;

    iput-object p2, p0, Lic/n;->j:Lic/o;

    iput-object p3, p0, Lic/n;->k:Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lic/n;

    iget-object v0, p0, Lic/n;->j:Lic/o;

    iget-object v1, p0, Lic/n;->k:Lcom/honeyspace/ui/common/iconview/IconView;

    iget-object p0, p0, Lic/n;->i:Landroid/view/DragEvent;

    invoke-direct {p1, p0, v0, v1, p2}, Lic/n;-><init>(Landroid/view/DragEvent;Lic/o;Lcom/honeyspace/ui/common/iconview/IconView;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lic/n;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lic/n;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lic/n;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lic/n;->h:I

    iget-object v2, p0, Lic/n;->i:Landroid/view/DragEvent;

    const/4 v3, 0x1

    iget-object v4, p0, Lic/n;->j:Lic/o;

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    iget-object v0, p0, Lic/n;->e:Lcom/honeyspace/ui/common/quickoption/DragItemInfo;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;

    invoke-direct {p1, v2}, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;-><init>(Landroid/view/DragEvent;)V

    iput-object p1, p0, Lic/n;->e:Lcom/honeyspace/ui/common/quickoption/DragItemInfo;

    iput v3, p0, Lic/n;->h:I

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    iget-object v5, v4, Lic/o;->y:Lmm/j;

    invoke-virtual {v5}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->getId()I

    move-result v7

    new-instance v8, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->getUserId()I

    move-result v5

    invoke-static {v5}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v5

    const-string v9, "getUserHandleForUid(info.userId)"

    invoke-static {v5, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v8, v1, v5}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v12, 0xc

    const/4 v13, 0x0

    move-object v11, p0

    invoke-static/range {v6 .. v13}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, p1

    move-object p1, v1

    :goto_0
    check-cast p1, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->getIconSize()I

    move-result v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    const/4 v5, 0x2

    new-array v5, v5, [I

    iget-object v6, v4, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    const-string v7, "null cannot be cast to non-null type android.view.View"

    invoke-static {v6, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Landroid/view/View;

    invoke-virtual {v6, v5}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object v6, v4, Lic/o;->e:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    const/4 v8, 0x0

    invoke-virtual {v7, v0, v8}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    const-string v7, "componentName.let {\n    \u2026vityInfo(it, 0)\n        }"

    invoke-static {v0, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/content/pm/PackageItemInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v6, v4, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v6, v0, v2, v1, v5}, Lcom/honeyspace/ui/common/CellLayout;->createDropView(Landroid/graphics/drawable/Drawable;Landroid/view/DragEvent;I[I)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v6}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    const-string v5, "hotseatCellLayout.rootView"

    invoke-static {v2, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v5, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-static {v2, v0, v5}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iget-object p0, p0, Lic/n;->k:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v4, p0, v1, p1, v3}, Lic/o;->g(Lcom/honeyspace/ui/common/iconview/IconView;Ljava/util/ArrayList;Ljava/util/List;Z)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
