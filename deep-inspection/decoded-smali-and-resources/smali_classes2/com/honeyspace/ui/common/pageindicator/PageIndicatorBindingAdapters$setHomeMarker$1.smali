.class final Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setHomeMarker$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;->setHomeMarker(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;Lmm/f;)V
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
.field final synthetic $pageIndicatorView:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

.field final synthetic $plusPage:Lmm/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/f;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lmm/f;Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmm/f;",
            "Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setHomeMarker$1;->$plusPage:Lmm/f;

    iput-object p2, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setHomeMarker$1;->$pageIndicatorView:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setHomeMarker$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 5

    .line 2
    sget-object v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;->INSTANCE:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;

    iget-object v1, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setHomeMarker$1;->$plusPage:Lmm/f;

    iget-object v2, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setHomeMarker$1;->$pageIndicatorView:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "change plusPage : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setHomeMarker$1;->$plusPage:Lmm/f;

    .line 4
    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    .line 5
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    .line 6
    iget-object p0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setHomeMarker$1;->$pageIndicatorView:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->showCustomMarker(I)V

    goto :goto_0

    .line 7
    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setHomeMarker$1;->$pageIndicatorView:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->hideCustomMarker(I)V

    .line 8
    iget-object v0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setHomeMarker$1;->$plusPage:Lmm/f;

    .line 9
    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    .line 10
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 11
    iget-object p0, p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setHomeMarker$1;->$pageIndicatorView:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->updatePlusPageView()V

    :cond_1
    :goto_0
    return-void
.end method
