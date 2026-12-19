.class public final Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$markerClickListener$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$MarkerClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$markerClickListener$2;->invoke()Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$markerClickListener$2$1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$markerClickListener$2$1;->this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMarkerClick(I)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$markerClickListener$2$1;->this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onMarkerClick index : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$markerClickListener$2$1;->this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->getViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, p1, v3, v1, v2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->moveToPage$default(Lcom/honeyspace/ui/common/FastRecyclerViewModel;IIILjava/lang/Object;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView$markerClickListener$2$1;->this$0:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->access$setMarkerClicked$p(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;Z)V

    return-void
.end method
