.class final synthetic Lcom/honeyspace/ui/common/widget/ResizableFrameHolder$showResizeFrame$1$1;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->showResizeFrame(Lcom/honeyspace/ui/common/widget/SpannableView;Lcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/ui/common/widget/WidgetResizableFrameListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/j;",
        "Lum/c;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 6

    const/4 v1, 0x1

    const-class v3, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    const-string v4, "clearResizeFrameIfExists"

    const-string v5, "clearResizeFrameIfExists(Ljava/lang/String;)V"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder$showResizeFrame$1$1;->invoke(Ljava/lang/String;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 1

    const-string v0, "p0"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->clearResizeFrameIfExists(Ljava/lang/String;)V

    return-void
.end method
