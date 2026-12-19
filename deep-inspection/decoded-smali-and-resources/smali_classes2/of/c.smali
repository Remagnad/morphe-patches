.class public final Lof/c;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Landroid/content/Context;

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V
    .locals 0

    iput-object p1, p0, Lof/c;->e:Landroid/content/Context;

    iput-object p2, p0, Lof/c;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    iput-object p3, p0, Lof/c;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    sget-object v0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->Companion:Lcom/honeyspace/ui/common/dialog/DeletePageDialog$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/dialog/DeletePageDialog$Companion;->isDialogActive()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;-><init>()V

    new-instance v1, Li1/a;

    const/16 v2, 0x1b

    iget-object v3, p0, Lof/c;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    iget-object v4, p0, Lof/c;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-direct {v1, v2, v3, v4}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->doOnDelete(Lum/a;)Lcom/honeyspace/ui/common/dialog/DeletePageDialog;

    move-result-object v0

    new-instance v1, Lof/b;

    const/4 v2, 0x0

    invoke-direct {v1, v4, v2}, Lof/b;-><init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;I)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->doOnCancel(Lum/a;)Lcom/honeyspace/ui/common/dialog/DeletePageDialog;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.app.Activity"

    iget-object p0, p0, Lof/c;->e:Landroid/content/Context;

    invoke-static {p0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p0

    const-string v1, ""

    invoke-virtual {v0, p0, v1}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
