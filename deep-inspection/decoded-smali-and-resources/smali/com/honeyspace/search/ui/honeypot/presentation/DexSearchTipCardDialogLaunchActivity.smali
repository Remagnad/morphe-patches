.class public final Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;
.super Lr9/e;
.source "SourceFile"


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# instance fields
.field public j:Landroid/app/AlertDialog;

.field public searchableManager:Lf9/p1;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public tipCardDataManager:Lf9/k2;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lr9/e;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroidx/fragment/app/d0;->onCreate(Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;->j:Landroid/app/AlertDialog;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;->j:Landroid/app/AlertDialog;

    :cond_0
    new-instance p1, Landroidx/compose/ui/platform/e;

    const/16 v0, 0x17

    invoke-direct {p1, v0, p0}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    new-instance v0, Lr9/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {p0, p1, v0}, Lk9/c;->q(Landroid/content/Context;Lum/c;Lum/a;)Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;->j:Landroid/app/AlertDialog;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method

.method public final onDestroy()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;->j:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;->j:Landroid/app/AlertDialog;

    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/a;->onDestroy()V

    return-void
.end method
