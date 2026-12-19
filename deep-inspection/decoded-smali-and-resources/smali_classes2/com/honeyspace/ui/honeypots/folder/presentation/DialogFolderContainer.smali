.class public final Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Lum/a;

.field public i:Z

.field public j:Lbb/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "ExternalFolderContainer"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getDismissDialog()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;->h:Lum/a;

    return-object p0
.end method

.method public final getSupportRootBlur()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;->i:Z

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lbb/a;

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;->j:Lbb/a;

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-eqz v0, :cond_1

    const-string v0, "touched external container"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;->h:Lum/a;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_1
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final setDismissDialog(Lum/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;->h:Lum/a;

    return-void
.end method

.method public final setSupportRootBlur(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;->i:Z

    return-void
.end method
