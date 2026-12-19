.class public final Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final closeDialog()Ljava/lang/Void;
    .locals 0

    invoke-static {}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;->access$getDialogFragment$cp()Ljava/lang/ref/WeakReference;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/DialogFragment;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/DialogFragment;->dismiss()V

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final createAndShow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/app/FragmentTransaction;
    .locals 2

    const-string p0, "activity"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "message"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "_removeFolderTask"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object p1

    invoke-static {}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;->access$getDialogFragment$cp()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DialogFragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/DialogFragment;->dismiss()V

    :cond_0
    new-instance v0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;-><init>()V

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v1, p0, p2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    const-string p0, "DeleteFolderDialog"

    invoke-virtual {p1, v0, p0}, Landroid/app/FragmentTransaction;->add(Landroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    invoke-virtual {p1}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;->access$setDialogFragment$cp(Ljava/lang/ref/WeakReference;)V

    invoke-static {p3}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;->access$setRemoveFolderTask$cp(Ljava/lang/Runnable;)V

    return-object p1
.end method

.method public final isDialogActive()Z
    .locals 0

    invoke-static {}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;->access$getDialogFragment$cp()Ljava/lang/ref/WeakReference;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/DialogFragment;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/DialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final setScreenId(Ljava/lang/String;)V
    .locals 0

    const-string p0, "screenIdForQuickOption"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;->access$setScreenId$cp(Ljava/lang/String;)V

    return-void
.end method
