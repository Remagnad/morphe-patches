.class final Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$2;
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

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$2;->this$0:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;)Lcom/honeyspace/ui/common/quickoption/GlobalOption;
    .locals 8

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$2;->this$0:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    invoke-static {v0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->access$getContext$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Landroid/content/Context;

    move-result-object v2

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$2;->this$0:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    invoke-static {v0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->access$getPopup$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getOriginalItemView()Landroid/view/View;

    move-result-object v3

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$2;->this$0:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    invoke-static {v0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->access$getPopup$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getOriginalItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v4

    .line 5
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$2;->this$0:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    invoke-static {v0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->access$getHoneyPot$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object v5

    .line 6
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$2;->this$0:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    invoke-static {v0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->access$getHoneySharedData$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object v6

    .line 7
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$2;->this$0:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    invoke-static {v0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->access$getScope$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    move-object v1, p1

    .line 8
    invoke-interface/range {v1 .. v7}, Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;->getOption(Landroid/content/Context;Landroid/view/View;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;)Lcom/honeyspace/ui/common/quickoption/GlobalOption;

    move-result-object p1

    .line 9
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$2;->this$0:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    .line 10
    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->access$getClose$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lum/a;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->setClose(Lum/a;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$2;->invoke(Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;)Lcom/honeyspace/ui/common/quickoption/GlobalOption;

    move-result-object p0

    return-object p0
.end method
