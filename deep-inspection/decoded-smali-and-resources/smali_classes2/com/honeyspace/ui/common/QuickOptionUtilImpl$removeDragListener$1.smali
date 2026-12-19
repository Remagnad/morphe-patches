.class public final Lcom/honeyspace/ui/common/QuickOptionUtilImpl$removeDragListener$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/quickoption/DragListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->removeDragListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChangeTargetScreen(Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/quickoption/DragListener$DefaultImpls;->onChangeTargetScreen(Lcom/honeyspace/sdk/quickoption/DragListener;Landroid/view/View;)V

    return-void
.end method

.method public startDrag(Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;ILandroid/graphics/PointF;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/quickoption/DragListener$DefaultImpls;->startDrag(Lcom/honeyspace/sdk/quickoption/DragListener;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;ILandroid/graphics/PointF;)Z

    move-result p0

    return p0
.end method
