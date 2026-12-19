.class public final Lcom/honeyspace/common/performance/JankWrapper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/performance/JankWrapper$CUJ;
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

.field private static currentCuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper;

    invoke-direct {v0}, Lcom/honeyspace/common/performance/JankWrapper;-><init>()V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    const-string v0, "JankWrapper"

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper;->tag:Ljava/lang/String;

    sget-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->CLOSE_ALL_APPS_SWIPE:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper;->currentCuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic addCujInstrumentation$default(Lcom/honeyspace/common/performance/JankWrapper;Landroid/animation/Animator;Lcom/honeyspace/common/performance/JankWrapper$CUJ;Landroid/view/View;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const-string p4, ""

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/common/performance/JankWrapper;->addCujInstrumentation(Landroid/animation/Animator;Lcom/honeyspace/common/performance/JankWrapper$CUJ;Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final addCujInstrumentation(Landroid/animation/Animator;Lcom/honeyspace/common/performance/JankWrapper$CUJ;Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    const-string p0, "anim"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "cuj"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "view"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "tag"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/common/performance/JankWrapper$addCujInstrumentation$1;

    invoke-direct {p0, p4, p3, p2}, Lcom/honeyspace/common/performance/JankWrapper$addCujInstrumentation$1;-><init>(Ljava/lang/String;Landroid/view/View;Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    invoke-virtual {p1, p0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public final begin(Landroid/view/View;Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V
    .locals 2

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cuj"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "begin = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 5
    sput-object p2, Lcom/honeyspace/common/performance/JankWrapper;->currentCuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    .line 6
    invoke-virtual {p2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->getType()I

    move-result p0

    invoke-static {p1, p0}, Lcom/android/systemui/shared/system/InteractionJankMonitorWrapper;->begin(Landroid/view/View;I)V

    return-void
.end method

.method public final begin(Landroid/view/View;Lcom/honeyspace/common/performance/JankWrapper$CUJ;J)V
    .locals 2

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cuj"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "begin = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", timeOut = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 8
    sput-object p2, Lcom/honeyspace/common/performance/JankWrapper;->currentCuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    .line 9
    invoke-virtual {p2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->getType()I

    move-result p0

    invoke-static {p1, p0, p3, p4}, Lcom/android/systemui/shared/system/InteractionJankMonitorWrapper;->begin(Landroid/view/View;IJ)V

    return-void
.end method

.method public final begin(Landroid/view/View;Lcom/honeyspace/common/performance/JankWrapper$CUJ;Ljava/lang/String;)V
    .locals 2

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cuj"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tag"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "begin = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", tag = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 11
    sput-object p2, Lcom/honeyspace/common/performance/JankWrapper;->currentCuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    .line 12
    invoke-virtual {p2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->getType()I

    move-result p0

    invoke-static {p1, p0, p3}, Lcom/android/systemui/shared/system/InteractionJankMonitorWrapper;->begin(Landroid/view/View;ILjava/lang/String;)V

    return-void
.end method

.method public final begin(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V
    .locals 2

    const-string v0, "honey"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cuj"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "begin = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 2
    sput-object p2, Lcom/honeyspace/common/performance/JankWrapper;->currentCuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    .line 3
    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->getType()I

    move-result p1

    invoke-static {p0, p1}, Lcom/android/systemui/shared/system/InteractionJankMonitorWrapper;->begin(Landroid/view/View;I)V

    return-void
.end method

.method public final cancel(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V
    .locals 2

    const-string v0, "cuj"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cancel = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->INVALID_ID:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    sput-object p0, Lcom/honeyspace/common/performance/JankWrapper;->currentCuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {p1}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->getType()I

    move-result p0

    invoke-static {p0}, Lcom/android/systemui/shared/system/InteractionJankMonitorWrapper;->cancel(I)V

    return-void
.end method

.method public final end(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V
    .locals 2

    const-string v0, "cuj"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "end = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->INVALID_ID:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    sput-object p0, Lcom/honeyspace/common/performance/JankWrapper;->currentCuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {p1}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->getType()I

    move-result p0

    invoke-static {p0}, Lcom/android/systemui/shared/system/InteractionJankMonitorWrapper;->end(I)V

    return-void
.end method

.method public final getCurrentCuj()Lcom/honeyspace/common/performance/JankWrapper$CUJ;
    .locals 0

    sget-object p0, Lcom/honeyspace/common/performance/JankWrapper;->currentCuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/common/performance/JankWrapper;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final setCurrentCuj(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V
    .locals 0

    const-string p0, "<set-?>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p1, Lcom/honeyspace/common/performance/JankWrapper;->currentCuj:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    return-void
.end method
