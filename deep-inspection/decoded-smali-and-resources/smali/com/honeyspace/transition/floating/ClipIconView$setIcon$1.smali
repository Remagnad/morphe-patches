.class public final Lcom/honeyspace/transition/floating/ClipIconView$setIcon$1;
.super Landroid/view/ViewOutlineProvider;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/floating/ClipIconView;->setIcon(Landroid/graphics/drawable/Drawable;ILandroid/view/ViewGroup$MarginLayoutParams;ZZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/transition/floating/ClipIconView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/floating/ClipIconView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView$setIcon$1;->this$0:Lcom/honeyspace/transition/floating/ClipIconView;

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

    iget-object p1, p0, Lcom/honeyspace/transition/floating/ClipIconView$setIcon$1;->this$0:Lcom/honeyspace/transition/floating/ClipIconView;

    invoke-static {p1}, Lcom/honeyspace/transition/floating/ClipIconView;->access$getOutline$p(Lcom/honeyspace/transition/floating/ClipIconView;)Landroid/graphics/Rect;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/transition/floating/ClipIconView$setIcon$1;->this$0:Lcom/honeyspace/transition/floating/ClipIconView;

    invoke-static {p0}, Lcom/honeyspace/transition/floating/ClipIconView;->access$getTaskCornerRadius$p(Lcom/honeyspace/transition/floating/ClipIconView;)F

    move-result p0

    invoke-virtual {p2, p1, p0}, Landroid/graphics/Outline;->setRoundRect(Landroid/graphics/Rect;F)V

    return-void
.end method
