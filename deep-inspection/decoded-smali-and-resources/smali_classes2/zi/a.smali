.class public abstract Lzi/a;
.super Landroid/app/Dialog;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Z

.field public final h:Ljava/lang/String;

.field public i:Lyi/m;

.field public j:Landroid/view/View$OnTouchListener;

.field public k:I

.field public l:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IZ)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-boolean p3, p0, Lzi/a;->e:Z

    const-string p1, "AppsEdge.FolderDialog"

    iput-object p1, p0, Lzi/a;->h:Ljava/lang/String;

    const/4 p1, -0x2

    iput p1, p0, Lzi/a;->k:I

    iput p1, p0, Lzi/a;->l:I

    return-void
.end method


# virtual methods
.method public abstract a(Landroid/view/View;)V
.end method

.method public final b()V
    .locals 3

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-boolean p0, p0, Lzi/a;->e:Z

    if-eqz p0, :cond_0

    new-instance p0, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;-><init>()V

    invoke-virtual {p0}, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;->getTypeEdgeOverlay()I

    move-result p0

    iput p0, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    :cond_0
    const/16 p0, 0x200

    invoke-virtual {v0, p0, p0}, Landroid/view/Window;->setFlags(II)V

    const/4 p0, -0x3

    iput p0, v1, Landroid/view/WindowManager$LayoutParams;->format:I

    const/4 p0, 0x0

    iput-object p0, v1, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    invoke-virtual {v1, v2}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    const/16 p0, 0x30

    iput p0, v1, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    const/4 p0, 0x3

    iput p0, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    :cond_1
    invoke-virtual {v0, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    :cond_2
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lzi/a;->h:Ljava/lang/String;

    return-object p0
.end method

.method public final onBackPressed()V
    .locals 1

    iget-object v0, p0, Lzi/a;->i:Lyi/m;

    if-eqz v0, :cond_0

    check-cast v0, Lyi/d;

    iget-object p0, v0, Lyi/d;->a:Lyi/c;

    invoke-virtual {p0}, Lyi/c;->invoke()Ljava/lang/Object;

    return-void

    :cond_0
    const-string v0, "Listener is null.."

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "kotlin.Unit"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lzi/a;->b()V

    return-void
.end method
