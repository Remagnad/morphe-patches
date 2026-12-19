.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;
.super Landroidx/fragment/app/Fragment;
.source "SourceFile"


# static fields
.field public static final synthetic t:I


# instance fields
.field public e:Landroid/content/Context;

.field public h:Landroid/app/Activity;

.field public i:Landroid/widget/TextView;

.field public j:Landroid/widget/Button;

.field public k:Landroid/view/View;

.field public l:Landroid/widget/ProgressBar;

.field public m:Ltk/c;

.field public n:I

.field public o:Z

.field public p:Z

.field public q:Z

.field public r:I

.field public s:Landroidx/appcompat/widget/l4;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->n:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->o:Z

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->p:Z

    return-void
.end method


# virtual methods
.method public final k(Z)V
    .locals 4

    const v0, 0x7f1303a4

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->i:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->m:Ltk/c;

    invoke-virtual {p1}, Ltk/c;->g()Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->n:I

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->j:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->k:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->j:Landroid/widget/Button;

    const v0, 0x7f1303b0

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->i:Landroid/widget/TextView;

    const v0, 0x7f130394

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_0
    iget p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->n:I

    const/4 v2, 0x1

    if-ne p1, v2, :cond_1

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->j:Landroid/widget/Button;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->k:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->i:Landroid/widget/TextView;

    const v0, 0x7f1303ad

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_1
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->j:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->k:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->j:Landroid/widget/Button;

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->i:Landroid/widget/TextView;

    const v2, 0x7f130396

    invoke-virtual {p0, v2}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->o:Z

    if-eqz p1, :cond_3

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {p1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f130399

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v2, 0x7f130398

    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v2, Lrj/b;

    invoke-direct {v2, p0, v1}, Lrj/b;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;I)V

    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v0, Lo9/a;

    const/4 v2, 0x3

    invoke-direct {v0, v2}, Lo9/a;-><init>(I)V

    const v2, 0x7f1303b1

    invoke-virtual {p1, v2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->o:Z

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->i:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->j:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->k:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->j:Landroid/widget/Button;

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->i:Landroid/widget/TextView;

    const v0, 0x7f130397

    invoke-virtual {p0, v0}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->k:Landroid/view/View;

    new-instance v0, Lrj/a;

    invoke-direct {v0, p0, v1}, Lrj/a;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final l()V
    .locals 3

    const-string v0, "requestCheckUpdateDependsOnRegion()"

    const-string v1, "Edge.AboutEdgeScreenFragment"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-boolean v0, Lxj/a;->b:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->m:Ltk/c;

    invoke-virtual {v0}, Ltk/c;->c()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->p:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->p:Z

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->l:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->o()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->e:Landroid/content/Context;

    new-instance v1, Lr6/c;

    const/4 v2, 0x7

    invoke-direct {v1, v2, p0}, Lr6/c;-><init>(ILjava/lang/Object;)V

    invoke-static {v0, v1}, Lk9/c;->Z(Landroid/content/Context;Lhk/o;)Landroid/app/AlertDialog;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    goto :goto_0

    :cond_1
    const-string v0, "checkUpdateAvailable"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->n:I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->m:Ltk/c;

    new-instance v1, Lw6/f;

    const/16 v2, 0x9

    invoke-direct {v1, v2, p0}, Lw6/f;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Ltk/c;->l(Ltk/b;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final m()V
    .locals 6

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f130372

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const v4, 0x7f1303b2

    invoke-virtual {v1, v4, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f130395

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lrj/b;

    invoke-direct {v1, p0, v2}, Lrj/b;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;I)V

    const p0, 0x7f1303b0

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance p0, Lo9/a;

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lo9/a;-><init>(I)V

    const v1, 0x7f1303b1

    invoke-virtual {v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public final n()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->i:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->j:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->k:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->l:Landroid/widget/ProgressBar;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final o()V
    .locals 1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-boolean v0, Lxj/a;->b:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->m:Ltk/c;

    invoke-virtual {v0}, Ltk/c;->c()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->k(Z)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->k(Z)V

    :goto_0
    return-void
.end method

.method public final onAttach(Landroid/content/Context;)V
    .locals 1

    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->e:Landroid/content/Context;

    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/app/Activity;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->h:Landroid/app/Activity;

    :cond_0
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    new-instance p1, Ltk/c;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->e:Landroid/content/Context;

    invoke-direct {p1, v0}, Ltk/c;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->m:Ltk/c;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->q:Z

    return-void
.end method

.method public final onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 4

    const p3, 0x7f0d01c2

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0a019c

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->i:Landroid/widget/TextView;

    const p2, 0x7f0a011e

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->j:Landroid/widget/Button;

    const p2, 0x7f0a011f

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->k:Landroid/view/View;

    const p2, 0x7f0a0635

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->l:Landroid/widget/ProgressBar;

    const p2, 0x7f0a008c

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lrj/a;

    const/4 v1, 0x1

    invoke-direct {p3, p0, v1}, Lrj/a;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;I)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0398

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lrj/a;

    const/4 v2, 0x2

    invoke-direct {p3, p0, v2}, Lrj/a;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;I)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0638

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    new-array p3, v1, [Ljava/lang/Object;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "Edge.PackageUtils"

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string v1, ""

    :goto_0
    aput-object v1, p3, v0

    const v1, 0x7f1303b3

    invoke-virtual {p0, v1, p3}, Landroidx/fragment/app/Fragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->h:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/View;->semSetRoundedCorners(I)V

    return-object p1
.end method

.method public final onDestroy()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->m:Ltk/c;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ltk/c;->a()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->m:Ltk/c;

    invoke-virtual {v0}, Ltk/c;->m()V

    :cond_0
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    return-void
.end method

.method public final onDetach()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->h:Landroid/app/Activity;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->e:Landroid/content/Context;

    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDetach()V

    return-void
.end method

.method public final onResume()V
    .locals 3

    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->p:Z

    const/4 v1, 0x0

    iput v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->r:I

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->s:Landroidx/appcompat/widget/l4;

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Landroidx/appcompat/widget/l4;

    invoke-direct {v2, v0, p0}, Landroidx/appcompat/widget/l4;-><init>(ILjava/lang/Object;)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->s:Landroidx/appcompat/widget/l4;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->h:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->s:Landroidx/appcompat/widget/l4;

    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :goto_0
    sget-boolean v0, Lxj/a;->d:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->i:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->j:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->k:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->l:Landroid/widget/ProgressBar;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_1
    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->q:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->n()V

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->q:Z

    :cond_2
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->l()V

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->o:Z

    :goto_1
    return-void
.end method
