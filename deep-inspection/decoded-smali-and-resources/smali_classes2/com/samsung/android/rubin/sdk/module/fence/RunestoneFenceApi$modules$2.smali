.class final Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi$modules$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi;-><init>(Landroid/content/Context;)V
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
.field final synthetic this$0:Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi;


# direct methods
.method public constructor <init>(Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi$modules$2;->this$0:Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi$modules$2;->invoke()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final invoke()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 2
    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi$modules$2;->this$0:Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi;

    invoke-static {v1}, Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi;->access$getAdditionModule$p(Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi;)Lcom/samsung/android/rubin/sdk/module/fence/addition/ContextFenceAddition;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi$modules$2;->this$0:Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi;

    invoke-static {v1}, Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi;->access$getRemovalModule$p(Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi;)Lcom/samsung/android/rubin/sdk/module/fence/removal/ContextFenceRemoval;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi$modules$2;->this$0:Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi;

    invoke-static {p0}, Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi;->access$getInformationModule$p(Lcom/samsung/android/rubin/sdk/module/fence/RunestoneFenceApi;)Lcom/samsung/android/rubin/sdk/module/fence/information/ContextFenceInformation;

    move-result-object p0

    const/4 v1, 0x2

    aput-object p0, v0, v1

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
