.class public final Lcom/honeyspace/ui/common/quickoption/WindowOptions;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final close:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field private final honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

.field private final itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            "Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyPot"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemInfo"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "close"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p3, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p4, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    iput-object p5, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->close:Lum/a;

    return-void
.end method

.method public static final synthetic access$getHoneySharedData$p(Lcom/honeyspace/ui/common/quickoption/WindowOptions;)Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method public static final synthetic access$getItemInfo$p(Lcom/honeyspace/ui/common/quickoption/WindowOptions;)Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    return-object p0
.end method

.method private final startActivityAsMultiInstance(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)Z
    .locals 5

    new-instance p0, Lcom/honeyspace/common/utils/DisplayHelper;

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/DisplayHelper;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    const/high16 p2, 0x10000000

    invoke-virtual {v0, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->getClassicDexActivityOptions()Landroid/app/ActivityOptions;

    move-result-object p0

    invoke-static {p0}, Lzn/b;->d(Ljava/lang/Object;)Lzn/b;

    move-result-object p2

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "setStartedFromWindowTypeLauncher"

    invoke-virtual {p2, v3, v2}, Lzn/b;->b(Ljava/lang/String;[Ljava/lang/Object;)Lzn/b;

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p2

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    const-string v3, "shortcutIntent"

    invoke-virtual {p2, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz p2, :cond_0

    :try_start_1
    invoke-static {p2, v4}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p2
    :try_end_1
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    :cond_0
    move-object p2, v2

    :goto_0
    if-eqz p2, :cond_1

    :try_start_2
    invoke-virtual {p1, p2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_1

    :cond_1
    new-instance p2, Lcom/honeyspace/common/reflection/ContextReflection;

    invoke-direct {p2}, Lcom/honeyspace/common/reflection/ContextReflection;-><init>()V

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v2

    :cond_2
    invoke-virtual {p2, p1, v0, v2, p3}, Lcom/honeyspace/common/reflection/ContextReflection;->startActivityAsUser(Ljava/lang/Object;Landroid/content/Intent;Landroid/os/Bundle;Landroid/os/UserHandle;)V
    :try_end_2
    .catch Landroid/content/ActivityNotFoundException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_1

    :goto_1
    return v1

    :catch_1
    sget p0, Lcom/honeyspace/ui/common/R$string;->activity_not_found:I

    invoke-static {p1, p0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_2

    :catch_2
    sget p0, Lcom/honeyspace/ui/common/R$string;->activity_not_found:I

    invoke-static {p1, p0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_2

    :catch_3
    sget p0, Lcom/honeyspace/ui/common/R$string;->activity_not_found:I

    invoke-static {p1, p0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_2
    return v4
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    sget v1, Lcom/honeyspace/ui/common/R$id;->close_btn:I

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v1, :cond_2

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/ui/common/quickoption/WindowOptions$onClick$1;

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/ui/common/quickoption/WindowOptions$onClick$1;-><init>(Lcom/honeyspace/ui/common/quickoption/WindowOptions;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->close:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_2

    :cond_2
    :goto_1
    sget v0, Lcom/honeyspace/ui/common/R$id;->open_in_new_window:I

    if-nez p1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v0, :cond_4

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->context:Landroid/content/Context;

    invoke-direct {p0, v1, p1, v0}, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->startActivityAsMultiInstance(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)Z

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->close:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_4
    :goto_2
    return-void
.end method

.method public final setupWindowOptions(Landroid/view/View;)V
    .locals 5

    const-string v0, "inflatedView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget v0, Lcom/honeyspace/ui/common/R$id;->close_btn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    sget v1, Lcom/honeyspace/ui/common/R$id;->open_in_new_window:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    sget v1, Lcom/honeyspace/ui/common/R$id;->close_btn_text:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    sget v2, Lcom/honeyspace/ui/common/R$id;->close_btn_image:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    sget v3, Lcom/honeyspace/ui/common/R$id;->open_in_new_text:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    sget v4, Lcom/honeyspace/ui/common/R$string;->window_options_open_in_new_window:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-interface {v3}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isMultiInstanceSupported()Z

    move-result v3

    if-nez v3, :cond_0

    const/16 v3, 0x8

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    sget v3, Lcom/honeyspace/ui/common/R$drawable;->quick_options_close:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    sget v2, Lcom/honeyspace/ui/common/R$string;->window_options_close:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-interface {v3}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isMultiInstanceSupported()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-interface {v3}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->checkMultiInstanceOpen()Z

    move-result v3

    if-nez v3, :cond_1

    sget v3, Lcom/honeyspace/ui/common/R$drawable;->quick_options_close:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    sget v2, Lcom/honeyspace/ui/common/R$string;->window_options_close:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    :cond_1
    sget v3, Lcom/honeyspace/ui/common/R$drawable;->quick_options_close_all:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    sget v2, Lcom/honeyspace/ui/common/R$string;->window_options_close_all:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    :cond_2
    :goto_0
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
