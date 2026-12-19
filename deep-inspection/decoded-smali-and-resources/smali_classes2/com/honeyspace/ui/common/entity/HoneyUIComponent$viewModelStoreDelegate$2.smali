.class final Lcom/honeyspace/ui/common/entity/HoneyUIComponent$viewModelStoreDelegate$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/entity/HoneyUIComponent;-><init>(Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/entity/HoneyUIComponent$viewModelStoreDelegate$2$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/entity/HoneyUIComponent;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent$viewModelStoreDelegate$2;->this$0:Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/lifecycle/ViewModelStore;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent$viewModelStoreDelegate$2;->this$0:Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    invoke-static {v0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->access$getRetainViewModel$p(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/entity/HoneyUIComponent$viewModelStoreDelegate$2$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 3
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent$viewModelStoreDelegate$2;->this$0:Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getSpaceViewModelStoreOwner()Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    goto :goto_0

    :cond_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    .line 4
    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent$viewModelStoreDelegate$2;->this$0:Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    iget-object v1, v0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->viewModelStoreParent:Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    if-eqz v1, :cond_2

    .line 5
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getViewModelStoreParent()Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->access$get_viewModelStore$p(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    if-nez v0, :cond_4

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent$viewModelStoreDelegate$2;->this$0:Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    invoke-static {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->access$createViewModelStore(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    goto :goto_0

    .line 6
    :cond_2
    invoke-static {v0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->access$createViewModelStore(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    goto :goto_0

    .line 7
    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent$viewModelStoreDelegate$2;->this$0:Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    invoke-static {v0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->access$getHoneyScreen(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->access$get_viewModelStore$p(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    if-nez v0, :cond_4

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent$viewModelStoreDelegate$2;->this$0:Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    invoke-static {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->access$createViewModelStore(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    goto :goto_0

    :cond_4
    move-object p0, v0

    goto :goto_0

    .line 8
    :cond_5
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent$viewModelStoreDelegate$2;->this$0:Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    invoke-static {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->access$createViewModelStore(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent$viewModelStoreDelegate$2;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0
.end method
