.class final Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->updateWidgetSizeRanges(ILandroid/content/Context;IILandroid/graphics/Point;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;Landroid/graphics/Point;)V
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
.field final synthetic $boostAppWidgetOptionChanged:Ljava/lang/Boolean;

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $grid:Landroid/graphics/Point;

.field final synthetic $ignoreSkipCondition:Ljava/lang/Boolean;

.field final synthetic $needHotseatList:Ljava/lang/Boolean;

.field final synthetic $spanX:I

.field final synthetic $spanY:I

.field final synthetic $widgetId:I

.field final synthetic $workspaceScreenSize:Landroid/graphics/Point;

.field final synthetic this$0:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;


# direct methods
.method public constructor <init>(ILcom/honeyspace/ui/common/widget/WidgetSizeUtil;Ljava/lang/Boolean;Ljava/lang/Boolean;Landroid/content/Context;IILandroid/graphics/Point;Landroid/graphics/Point;Ljava/lang/Boolean;)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$widgetId:I

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->this$0:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iput-object p3, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$boostAppWidgetOptionChanged:Ljava/lang/Boolean;

    iput-object p4, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$needHotseatList:Ljava/lang/Boolean;

    iput-object p5, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$context:Landroid/content/Context;

    iput p6, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$spanX:I

    iput p7, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$spanY:I

    iput-object p8, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$grid:Landroid/graphics/Point;

    iput-object p9, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$workspaceScreenSize:Landroid/graphics/Point;

    iput-object p10, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$ignoreSkipCondition:Ljava/lang/Boolean;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 15

    .line 2
    iget v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$widgetId:I

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->this$0:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getWorkspaceScreenSize()Landroid/graphics/Point;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->Companion:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$Companion;->getEMPTY_SIZE()Landroid/graphics/Point;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$boostAppWidgetOptionChanged:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$needHotseatList:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->this$0:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iget p0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$widgetId:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AppWidgetOptionChanged has been sent already "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    .line 5
    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$needHotseatList:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->this$0:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getHotseatAppList()Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 6
    :goto_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$context:Landroid/content/Context;

    invoke-static {v1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v8

    .line 7
    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->this$0:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$context:Landroid/content/Context;

    iget v3, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$spanX:I

    iget v4, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$spanY:I

    iget-object v5, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$grid:Landroid/graphics/Point;

    iget-object v7, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$workspaceScreenSize:Landroid/graphics/Point;

    move-object v6, v0

    invoke-virtual/range {v1 .. v7}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getWidgetSizeOptions(Landroid/content/Context;IILandroid/graphics/Point;Ljava/util/ArrayList;Landroid/graphics/Point;)Landroid/os/Bundle;

    move-result-object v14

    .line 8
    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$ignoreSkipCondition:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 9
    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->this$0:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    .line 10
    iget v2, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$widgetId:I

    invoke-virtual {v8, v2}, Landroid/appwidget/AppWidgetManager;->getAppWidgetOptions(I)Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "widgetManager.getAppWidgetOptions(widgetId)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    invoke-static {v1, v14, v2, v0}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->access$isBundleUpdateSkipCondition(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;Landroid/os/Bundle;Landroid/os/Bundle;Ljava/util/ArrayList;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 12
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->this$0:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iget p0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$widgetId:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isBundleUpdateSkipCondition "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    .line 13
    :cond_3
    iget v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$widgetId:I

    invoke-virtual {v8, v0, v14}, Landroid/appwidget/AppWidgetManager;->updateAppWidgetOptions(ILandroid/os/Bundle;)V

    .line 14
    iget-object v9, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->this$0:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iget v10, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$widgetId:I

    iget-object v11, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$context:Landroid/content/Context;

    iget v12, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$spanX:I

    iget v13, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$spanY:I

    invoke-static/range {v9 .. v14}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->access$printWidgetSize(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;ILandroid/content/Context;IILandroid/os/Bundle;)V

    return-void

    .line 15
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->this$0:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iget p0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$updateWidgetSizeRanges$1;->$widgetId:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to update widget due to invalid data "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method
