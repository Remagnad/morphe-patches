.class final Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setMarkersCount$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;->setMarkersCount(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;I)V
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
.field final synthetic $count:I

.field final synthetic $pageIndicatorView:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;


# direct methods
.method public constructor <init>(ILcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setMarkersCount$1;->$count:I

    iput-object p2, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setMarkersCount$1;->$pageIndicatorView:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setMarkersCount$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 5

    .line 2
    sget-object v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;->INSTANCE:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;

    iget v1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setMarkersCount$1;->$count:I

    iget-object v2, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setMarkersCount$1;->$pageIndicatorView:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "change pageCount : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setMarkersCount$1;->$pageIndicatorView:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    iget v1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setMarkersCount$1;->$count:I

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->setMarkersCount(I)V

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setMarkersCount$1;->$pageIndicatorView:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    iget p0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setMarkersCount$1;->$count:I

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->updateActiveMarker(I)V

    return-void
.end method
