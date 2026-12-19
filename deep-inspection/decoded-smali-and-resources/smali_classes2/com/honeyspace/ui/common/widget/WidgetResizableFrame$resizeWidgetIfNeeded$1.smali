.class final Lcom/honeyspace/ui/common/widget/WidgetResizableFrame$resizeWidgetIfNeeded$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/g;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->resizeWidgetIfNeeded(Landroid/graphics/Point;Landroid/graphics/Point;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/g;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame$resizeWidgetIfNeeded$1;->this$0:Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Landroid/content/Context;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame$resizeWidgetIfNeeded$1;->invoke(ILandroid/content/Context;II)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(ILandroid/content/Context;II)V
    .locals 13

    const-string v0, "context"

    move-object v3, p2

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    .line 2
    iget-object v0, v0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame$resizeWidgetIfNeeded$1;->this$0:Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getWidgetSizeUtil$uicommon_release()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    move-result-object v1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x1f0

    const/4 v12, 0x0

    move v2, p1

    move/from16 v4, p3

    move/from16 v5, p4

    invoke-static/range {v1 .. v12}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->updateWidgetSizeRanges$default(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;ILandroid/content/Context;IILandroid/graphics/Point;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;Landroid/graphics/Point;ILjava/lang/Object;)V

    return-void
.end method
