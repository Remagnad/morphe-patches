.class public final Lcom/honeyspace/transition/utils/SurfaceTransactionApplier$Companion$create$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/utils/SurfaceTransactionApplier$Companion;->create(Landroid/view/View;Ljava/util/function/Consumer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $callback:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $targetView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;Ljava/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/function/Consumer<",
            "Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier$Companion$create$1;->$targetView:Landroid/view/View;

    iput-object p2, p0, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier$Companion$create$1;->$callback:Ljava/util/function/Consumer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier$Companion$create$1;->$targetView:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object p1, p0, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier$Companion$create$1;->$callback:Ljava/util/function/Consumer;

    new-instance v0, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    iget-object p0, p0, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier$Companion$create$1;->$targetView:Landroid/view/View;

    invoke-direct {v0, p0}, Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;-><init>(Landroid/view/View;)V

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    const-string p0, "v"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
