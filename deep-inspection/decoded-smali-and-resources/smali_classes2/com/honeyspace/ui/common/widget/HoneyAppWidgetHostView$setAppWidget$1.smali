.class final Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$setAppWidget$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setAppWidget(ILandroid/appwidget/AppWidgetProviderInfo;)V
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
.field final synthetic $appWidgetId:I

.field final synthetic $info:Landroid/appwidget/AppWidgetProviderInfo;

.field final synthetic this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;ILandroid/appwidget/AppWidgetProviderInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$setAppWidget$1;->this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    iput p2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$setAppWidget$1;->$appWidgetId:I

    iput-object p3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$setAppWidget$1;->$info:Landroid/appwidget/AppWidgetProviderInfo;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$setAppWidget$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 5

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$setAppWidget$1;->this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    iget v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$setAppWidget$1;->$appWidgetId:I

    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$setAppWidget$1;->$info:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-static {v0, v1, v2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->access$setAppWidget$s2086896434(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;ILandroid/appwidget/AppWidgetProviderInfo;)V

    .line 3
    sget-object v0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->Companion:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$Companion;

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$setAppWidget$1;->this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v1, v4, v2, v3}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$Companion;->getDefaultWidgetPadding$default(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$Companion;Landroid/content/Context;FILjava/lang/Object;)Landroid/graphics/Rect;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$setAppWidget$1;->this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    .line 4
    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget v2, v0, Landroid/graphics/Rect;->top:I

    iget v3, v0, Landroid/graphics/Rect;->right:I

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method
