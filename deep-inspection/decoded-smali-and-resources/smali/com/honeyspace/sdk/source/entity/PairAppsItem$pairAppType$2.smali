.class final Lcom/honeyspace/sdk/source/entity/PairAppsItem$pairAppType$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/sdk/source/entity/PairAppsItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;)V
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
.field final synthetic this$0:Lcom/honeyspace/sdk/source/entity/PairAppsItem;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/PairAppsItem$pairAppType$2;->this$0:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Integer;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/PairAppsItem$pairAppType$2;->this$0:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-static {v0}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->access$getChildCount$p(Lcom/honeyspace/sdk/source/entity/PairAppsItem;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 3
    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PairAppsItem$pairAppType$2;->this$0:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getOrientation()I

    move-result p0

    if-ne p0, v1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    .line 4
    :cond_1
    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PairAppsItem$pairAppType$2;->this$0:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getOrientation()I

    move-result p0

    :goto_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$pairAppType$2;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
