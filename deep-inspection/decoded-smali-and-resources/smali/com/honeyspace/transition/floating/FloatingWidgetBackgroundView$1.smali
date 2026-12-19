.class public final Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$1;
.super Landroid/view/ViewOutlineProvider;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$1;->this$0:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 7

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "outline"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v5

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView$1;->this$0:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;

    invoke-static {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->access$getOutlineRadius$p(Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;)F

    move-result v6

    move-object v1, p2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
