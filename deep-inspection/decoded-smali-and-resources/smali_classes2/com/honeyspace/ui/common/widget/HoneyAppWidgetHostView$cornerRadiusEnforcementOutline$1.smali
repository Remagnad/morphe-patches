.class public final Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$cornerRadiusEnforcementOutline$1;
.super Landroid/view/ViewOutlineProvider;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$cornerRadiusEnforcementOutline$1;->this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "outline"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$cornerRadiusEnforcementOutline$1;->this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-static {p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->access$getEnforcedRectangle$p(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$cornerRadiusEnforcementOutline$1;->this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getEnforcedCornerRadius()F

    move-result p1

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2, v0}, Landroid/graphics/Outline;->setAlpha(F)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$cornerRadiusEnforcementOutline$1;->this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-static {p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->access$getEnforcedRectangle$p(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;)Landroid/graphics/Rect;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView$cornerRadiusEnforcementOutline$1;->this$0:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getEnforcedCornerRadius()F

    move-result p0

    invoke-virtual {p2, p1, p0}, Landroid/graphics/Outline;->setRoundRect(Landroid/graphics/Rect;F)V

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p2}, Landroid/graphics/Outline;->setEmpty()V

    :goto_1
    return-void
.end method
