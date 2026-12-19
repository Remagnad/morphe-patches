.class public final Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;
.super Landroid/app/DialogFragment;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog$Companion;

.field private static dialogFragment:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/DialogFragment;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private callback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final deleteButtonTextColor$delegate:Lmm/d;

.field private dismissCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private message:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->Companion:Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    new-instance v0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog$deleteButtonTextColor$2;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog$deleteButtonTextColor$2;-><init>(Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->deleteButtonTextColor$delegate:Lmm/d;

    const-string v0, ""

    iput-object v0, p0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->message:Ljava/lang/String;

    return-void
.end method

.method public static synthetic a(Landroid/app/AlertDialog;Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->onCreateDialog$lambda$1$lambda$0(Landroid/app/AlertDialog;Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static final synthetic access$getDialogFragment$cp()Ljava/lang/ref/WeakReference;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->dialogFragment:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method private final getDeleteButtonTextColor()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->deleteButtonTextColor$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private static final onCreateDialog$lambda$1$lambda$0(Landroid/app/AlertDialog;Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;Landroid/content/DialogInterface;)V
    .locals 0

    const-string p2, "this$0"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p2, -0x1

    invoke-virtual {p0, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    invoke-direct {p1}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->getDeleteButtonTextColor()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->callback:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 2

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p1, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->dialogFragment:Ljava/lang/ref/WeakReference;

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->message:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget v0, Lcom/honeyspace/ui/common/R$string;->ok:I

    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    new-instance v0, Lcom/honeyspace/ui/common/dialog/a;

    const/4 v1, 0x1

    invoke-direct {v0, p1, p0, v1}, Lcom/honeyspace/ui/common/dialog/a;-><init>(Landroid/app/AlertDialog;Landroid/app/DialogFragment;I)V

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    return-object p1
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    if-eqz p1, :cond_0

    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->dismissCallback:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    const/4 p0, 0x0

    sput-object p0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->dialogFragment:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public final setCallback(Lum/a;)Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")",
            "Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->callback:Lum/a;

    return-object p0
.end method

.method public final setDismissCallback(Lum/a;)Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")",
            "Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;"
        }
    .end annotation

    const-string v0, "dismissCallback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->dismissCallback:Lum/a;

    return-object p0
.end method

.method public final setMessage(Landroid/content/Context;Ljava/util/List;)Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "labels"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/honeyspace/ui/common/R$string;->delete_pair_app_all:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "context.resources.getStr\u2026ring.delete_pair_app_all)"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/honeyspace/ui/common/R$string;->delete_pair_app_two:I

    new-array v3, v3, [Ljava/lang/Object;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    aput-object p2, v3, v2

    invoke-virtual {p1, v0, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "context.resources.getStr\u2026wo, labels[0], labels[1])"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/honeyspace/ui/common/R$string;->delete_pair_app_one:I

    new-array v2, v2, [Ljava/lang/Object;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    aput-object p2, v2, v1

    invoke-virtual {p1, v0, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "context.resources.getStr\u2026_pair_app_one, labels[0])"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    iput-object p1, p0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->message:Ljava/lang/String;

    return-object p0
.end method
