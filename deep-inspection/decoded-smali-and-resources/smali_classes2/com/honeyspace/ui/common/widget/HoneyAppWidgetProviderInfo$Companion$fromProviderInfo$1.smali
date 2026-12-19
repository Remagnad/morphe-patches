.class final Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion$fromProviderInfo$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion;->fromProviderInfo(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;Landroid/graphics/Point;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;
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
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $info:Landroid/appwidget/AppWidgetProviderInfo;

.field final synthetic $targetGrid:Landroid/graphics/Point;


# direct methods
.method public constructor <init>(Landroid/appwidget/AppWidgetProviderInfo;Landroid/content/Context;Landroid/graphics/Point;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion$fromProviderInfo$1;->$info:Landroid/appwidget/AppWidgetProviderInfo;

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion$fromProviderInfo$1;->$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion$fromProviderInfo$1;->$targetGrid:Landroid/graphics/Point;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;
    .locals 8

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion$fromProviderInfo$1;->$info:Landroid/appwidget/AppWidgetProviderInfo;

    instance-of v1, v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    if-eqz v1, :cond_0

    .line 3
    check-cast v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    goto :goto_0

    .line 4
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion$fromProviderInfo$1;->$info:Landroid/appwidget/AppWidgetProviderInfo;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/appwidget/AppWidgetProviderInfo;->writeToParcel(Landroid/os/Parcel;I)V

    .line 6
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 7
    new-instance v1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;-><init>(Landroid/os/Parcel;)V

    .line 8
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    move-object v0, v1

    .line 9
    :goto_0
    iget-object v3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion$fromProviderInfo$1;->$context:Landroid/content/Context;

    iget-object v4, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion$fromProviderInfo$1;->$targetGrid:Landroid/graphics/Point;

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x0

    move-object v2, v0

    invoke-static/range {v2 .. v7}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->initSpans$default(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;Landroid/content/Context;Landroid/graphics/Point;ZILjava/lang/Object;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion$fromProviderInfo$1;->invoke()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    move-result-object p0

    return-object p0
.end method
