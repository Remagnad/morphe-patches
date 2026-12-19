.class final Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$updateState$1$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->updateState(I)V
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
.field final synthetic this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$updateState$1$1;->this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$updateState$1$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$updateState$1$1;->this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-static {v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->access$drawLayoutWithMarkers(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$updateState$1$1;->this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-static {v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->access$getCurrentIndex$p(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$updateState$1$1;->this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-static {v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->access$getHomeIndex$p(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$updateState$1$1;->this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-static {v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->access$getCurrentIndex$p(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->setHomeMarker(I)V

    .line 5
    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$updateState$1$1;->this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-static {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->access$getCurrentIndex$p(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->setActiveMarker(I)V

    return-void
.end method
