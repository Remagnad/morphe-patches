.class final Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/ui/common/entity/HoneyPot;Lum/a;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$1;->this$0:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;)Ljava/lang/Boolean;
    .locals 3

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$1;->this$0:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    invoke-static {v0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->access$getContext$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Landroid/content/Context;

    move-result-object v0

    .line 3
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$1;->this$0:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    invoke-static {v1}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->access$getPopup$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getOriginalItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v1

    .line 4
    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$1;->this$0:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    invoke-static {v2}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->access$getDisableCandidateAppCache$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    move-result-object v2

    .line 5
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$1;->this$0:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->access$getHoneyPot$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object p0

    .line 6
    invoke-interface {p1, v0, v1, v2, p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;->isSupported(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/common/di/HoneySpaceInfo;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$1;->invoke(Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
