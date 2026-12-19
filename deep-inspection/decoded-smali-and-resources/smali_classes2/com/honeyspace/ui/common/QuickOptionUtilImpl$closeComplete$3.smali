.class final Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$3;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->closeComplete()V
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
.field final synthetic this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$3;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$3;->invoke(Landroid/view/View;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Landroid/view/View;)V
    .locals 7

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.common.quickoption.QuickOptionPopup"

    .line 2
    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->closeKeyboard()V

    .line 3
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->startPopupFolderTitleChangeFlow()V

    .line 4
    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$3$1;

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$3;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$closeComplete$3$1;-><init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
