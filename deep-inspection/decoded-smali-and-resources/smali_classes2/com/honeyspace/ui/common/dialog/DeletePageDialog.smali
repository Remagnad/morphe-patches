.class public final Lcom/honeyspace/ui/common/dialog/DeletePageDialog;
.super Landroid/app/DialogFragment;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/dialog/DeletePageDialog$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/dialog/DeletePageDialog$Companion;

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
.field private cancelAction:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final deleteButtonTextColor$delegate:Lmm/d;

.field private deletePageAction:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/dialog/DeletePageDialog$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->Companion:Lcom/honeyspace/ui/common/dialog/DeletePageDialog$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    new-instance v0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog$deleteButtonTextColor$2;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/dialog/DeletePageDialog$deleteButtonTextColor$2;-><init>(Lcom/honeyspace/ui/common/dialog/DeletePageDialog;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->deleteButtonTextColor$delegate:Lmm/d;

    sget-object v0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog$deletePageAction$1;->INSTANCE:Lcom/honeyspace/ui/common/dialog/DeletePageDialog$deletePageAction$1;

    iput-object v0, p0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->deletePageAction:Lum/a;

    sget-object v0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog$cancelAction$1;->INSTANCE:Lcom/honeyspace/ui/common/dialog/DeletePageDialog$cancelAction$1;

    iput-object v0, p0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->cancelAction:Lum/a;

    return-void
.end method

.method public static synthetic a(Landroid/app/AlertDialog;Lcom/honeyspace/ui/common/dialog/DeletePageDialog;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->onCreateDialog$lambda$1$lambda$0(Landroid/app/AlertDialog;Lcom/honeyspace/ui/common/dialog/DeletePageDialog;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static final synthetic access$getDialogFragment$cp()Ljava/lang/ref/WeakReference;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->dialogFragment:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method private final getDeleteButtonTextColor()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->deleteButtonTextColor$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private static final onCreateDialog$lambda$1$lambda$0(Landroid/app/AlertDialog;Lcom/honeyspace/ui/common/dialog/DeletePageDialog;Landroid/content/DialogInterface;)V
    .locals 0

    const-string p2, "this$0"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p2, -0x1

    invoke-virtual {p0, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    invoke-direct {p1}, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->getDeleteButtonTextColor()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method public final doOnCancel(Lum/a;)Lcom/honeyspace/ui/common/dialog/DeletePageDialog;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")",
            "Lcom/honeyspace/ui/common/dialog/DeletePageDialog;"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->cancelAction:Lum/a;

    return-object p0
.end method

.method public final doOnDelete(Lum/a;)Lcom/honeyspace/ui/common/dialog/DeletePageDialog;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")",
            "Lcom/honeyspace/ui/common/dialog/DeletePageDialog;"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->deletePageAction:Lum/a;

    return-object p0
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p1, -0x2

    if-eq p2, p1, :cond_1

    const/4 p1, -0x1

    if-eq p2, p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->deletePageAction:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->cancelAction:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 3

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p1, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->dialogFragment:Ljava/lang/ref/WeakReference;

    new-instance p1, Landroid/app/AlertDialog$Builder;

    new-instance v0, Landroid/view/ContextThemeWrapper;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$style;->Theme_AppCompat_DayNight_Dialog_Alert:I

    invoke-direct {v0, v1, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v0, Lcom/honeyspace/ui/common/R$string;->delete_page_popup_msg:I

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget v0, Lcom/honeyspace/ui/common/R$string;->remove_popup_positive:I

    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget v0, Lcom/honeyspace/ui/common/R$string;->cancel:I

    invoke-virtual {p1, v0, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type android.app.Dialog"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/ui/common/dialog/a;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p0, v1}, Lcom/honeyspace/ui/common/dialog/a;-><init>(Landroid/app/AlertDialog;Landroid/app/DialogFragment;I)V

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    return-object p1
.end method
