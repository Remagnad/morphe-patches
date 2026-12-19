.class public final Leb/w0;
.super Landroid/app/Dialog;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Z

.field public final h:Ljava/lang/String;

.field public i:Lum/a;

.field public j:Lum/a;

.field public k:Lum/a;

.field public final l:Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;

.field public m:Z

.field public final n:Lkotlinx/coroutines/flow/Flow;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/LayoutInflater;Lhb/i0;Z)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "layoutInflater"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f14017e

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Leb/w0;->e:Z

    const-string v0, "DialogFolder"

    iput-object v0, p0, Leb/w0;->h:Ljava/lang/String;

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p4, :cond_0

    const v2, 0x7f0d0053

    invoke-static {p2, v2, v1, v0}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object p2

    check-cast p2, Lbb/a;

    invoke-virtual {p2, p3}, Lbb/a;->c(Lhb/i0;)V

    iget-object p2, p2, Lbb/a;->h:Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;

    goto :goto_0

    :cond_0
    new-instance p2, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;

    invoke-direct {p2, p1, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    :goto_0
    const-string v2, "if (isFullType) DataBind\u2026gFolderContainer(context)"

    invoke-static {p2, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Leb/w0;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;

    new-instance v2, Leb/r0;

    invoke-direct {v2, p1, p0, v1}, Leb/r0;-><init>(Landroid/content/Context;Leb/w0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object p1, p0, Leb/w0;->n:Lkotlinx/coroutines/flow/Flow;

    iget p1, p3, Lhb/i0;->P:I

    new-instance p3, Landroid/view/WindowManager$LayoutParams;

    const/4 v2, 0x4

    if-eq p1, v2, :cond_2

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    const/16 p1, 0x7f6

    goto :goto_2

    :cond_2
    :goto_1
    const/16 p1, 0x8b2

    :goto_2
    const/16 v2, 0x200

    const/4 v3, -0x3

    invoke-direct {p3, p1, v2, v3}, Landroid/view/WindowManager$LayoutParams;-><init>(III)V

    iput-object v1, p3, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    iput v0, p3, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    invoke-virtual {p3, v0}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    const/16 p1, 0x30

    iput p1, p3, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    const/4 p1, 0x3

    iput p1, p3, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1, p3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    :cond_3
    new-instance p1, Leb/p0;

    invoke-direct {p1, p0, v0}, Leb/p0;-><init>(Leb/w0;I)V

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;->setDismissDialog(Lum/a;)V

    invoke-virtual {p2, p4}, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;->setSupportRootBlur(Z)V

    invoke-virtual {p0, p2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final dismiss()V
    .locals 1

    const-string v0, "dismiss"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    iget-object p0, p0, Leb/w0;->i:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Leb/w0;->h:Ljava/lang/String;

    return-object p0
.end method

.method public final onAttachedToWindow()V
    .locals 1

    const-string v0, "onAttachedToWindow"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Dialog;->onAttachedToWindow()V

    return-void
.end method

.method public final onBackPressed()V
    .locals 1

    const-string v0, "onBackPressed"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Leb/w0;->k:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 1

    const-string v0, "onDetachedFromWindow"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Dialog;->onDetachedFromWindow()V

    return-void
.end method

.method public final onStart()V
    .locals 1

    const-string v0, "onStart"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    iget-object p0, p0, Leb/w0;->j:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method
