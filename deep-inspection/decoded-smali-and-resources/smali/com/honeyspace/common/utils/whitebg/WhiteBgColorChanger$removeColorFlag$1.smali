.class final Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$removeColorFlag$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->removeColorFlag(Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic $flag:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$removeColorFlag$1;->$flag:I

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/view/WindowInsetsController;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$removeColorFlag$1;->invoke(Landroid/view/WindowInsetsController;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Landroid/view/WindowInsetsController;)V
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 2
    iget p0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$removeColorFlag$1;->$flag:I

    .line 3
    invoke-interface {p1, v0, p0}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    return-void
.end method
