.class public final Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final fromProviderInfo(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;Landroid/graphics/Point;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "info"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "targetGrid"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion$fromProviderInfo$1;

    invoke-direct {v0, p2, p1, p3}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion$fromProviderInfo$1;-><init>(Landroid/appwidget/AppWidgetProviderInfo;Landroid/content/Context;Landroid/graphics/Point;)V

    const-string p1, "fromProviderInfo"

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    return-object p0
.end method
