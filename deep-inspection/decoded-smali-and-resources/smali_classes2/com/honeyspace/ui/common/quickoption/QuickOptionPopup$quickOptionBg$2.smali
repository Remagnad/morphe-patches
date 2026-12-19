.class final Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$quickOptionBg$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$quickOptionBg$2;->this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;
    .locals 1

    .line 2
    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_PARTIAL_BLUR()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$quickOptionBg$2;->this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    iget-object v0, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->screen:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 3
    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$quickOptionBg$2;->this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->access$getBackgroundUtils$p(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)Lcom/honeyspace/sdk/BackgroundUtils;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBlurBackground;-><init>(Lcom/honeyspace/sdk/BackgroundUtils;)V

    goto :goto_0

    :cond_0
    const-string p0, "backgroundUtils"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 4
    :cond_1
    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;-><init>()V

    :goto_0
    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$quickOptionBg$2;->invoke()Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;

    move-result-object p0

    return-object p0
.end method
