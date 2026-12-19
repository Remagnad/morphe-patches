.class public final Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;->INSTANCE:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;

    const-string v0, "PageIndicatorView"

    sput-object v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;->tag:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final loadComplete(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;Z)V
    .locals 3
    .annotation runtime Landroidx/databinding/BindingAdapter;
        value = {
            "loading"
        }
    .end annotation

    const-string v0, "pageIndicatorView"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;->INSTANCE:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pageIndicatorView loading = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->setLoading(Z)V

    return-void
.end method

.method public static final setActiveMarker(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;I)V
    .locals 3
    .annotation runtime Landroidx/databinding/BindingAdapter;
        value = {
            "current_page"
        }
    .end annotation

    const-string v0, "pageIndicatorView"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;->INSTANCE:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "change current page : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->setActiveMarker(I)V

    return-void
.end method

.method public static final setHomeMarker(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;I)V
    .locals 3
    .annotation runtime Landroidx/databinding/BindingAdapter;
        value = {
            "default_page"
        }
    .end annotation

    const-string v0, "pageIndicatorView"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;->INSTANCE:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "change defaultIndex : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->setHomeMarker(I)V

    .line 3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->getCurrentPageValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->setActiveMarker(I)V

    return-void
.end method

.method public static final setHomeMarker(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;Lmm/f;)V
    .locals 2
    .annotation runtime Landroidx/databinding/BindingAdapter;
        value = {
            "emptyPage"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;",
            "Lmm/f;",
            ")V"
        }
    .end annotation

    const-string v0, "pageIndicatorView"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "plusPage"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    sget-object v0, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v1, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setHomeMarker$1;

    invoke-direct {v1, p1, p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setHomeMarker$1;-><init>(Lmm/f;Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)V

    const-string p0, "PageIndicator setHomeMarker"

    invoke-virtual {v0, p0, v1}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    return-void
.end method

.method public static final setMarkersCount(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;I)V
    .locals 3
    .annotation runtime Landroidx/databinding/BindingAdapter;
        value = {
            "page_count"
        }
    .end annotation

    const-string v0, "pageIndicatorView"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    const-string v1, "PageIndicator setMarkersCount "

    invoke-static {v1, p1}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setMarkersCount$1;

    invoke-direct {v2, p1, p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters$setMarkersCount$1;-><init>(ILcom/honeyspace/ui/common/pageindicator/PageIndicatorView;)V

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    return-void
.end method

.method public static final setState(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;I)V
    .locals 3
    .annotation runtime Landroidx/databinding/BindingAdapter;
        value = {
            "change_state"
        }
    .end annotation

    const-string v0, "pageIndicatorView"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;->INSTANCE:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "change state : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->updateState(I)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->setState(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->addPageIndicatorBorder()V

    return-void
.end method

.method public static final showMinusOnePage(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;Z)V
    .locals 3
    .annotation runtime Landroidx/databinding/BindingAdapter;
        value = {
            "show_minus_one_page"
        }
    .end annotation

    const-string v0, "pageIndicatorView"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;->INSTANCE:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "change showMinusOnePage : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x3

    if-eqz p1, :cond_0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->showCustomMarker(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->hideCustomMarker(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorBindingAdapters;->tag:Ljava/lang/String;

    return-object p0
.end method
