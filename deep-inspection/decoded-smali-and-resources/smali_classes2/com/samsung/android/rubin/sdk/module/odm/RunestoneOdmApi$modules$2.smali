.class final Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmApi$modules$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmApi;-><init>(Landroid/content/Context;)V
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
.field final synthetic this$0:Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmApi;


# direct methods
.method public constructor <init>(Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmApi;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmApi$modules$2;->this$0:Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmApi;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmApi$modules$2;->invoke()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final invoke()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmModule;",
            ">;"
        }
    .end annotation

    .line 2
    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmApi$modules$2;->this$0:Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmApi;

    invoke-static {p0}, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmApi;->access$getOdmModule$p(Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmApi;)Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmModule;

    move-result-object p0

    invoke-static {p0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
