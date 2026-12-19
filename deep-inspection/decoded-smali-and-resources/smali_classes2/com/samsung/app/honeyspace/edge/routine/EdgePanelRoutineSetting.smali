.class public Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;
.super Landroid/app/Activity;
.source "SourceFile"


# static fields
.field public static final synthetic r:I


# instance fields
.field public e:Ljava/util/ArrayList;

.field public h:Lxk/c;

.field public i:Landroid/widget/ListView;

.field public j:Landroid/widget/TextView;

.field public k:Landroid/widget/Toast;

.field public l:Z

.field public m:Z

.field public n:Landroid/widget/Switch;

.field public o:Landroid/app/AlertDialog;

.field public final p:Lxk/a;

.field public final q:Landroidx/appcompat/widget/s2;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->e:Ljava/util/ArrayList;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->l:Z

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->m:Z

    new-instance v0, Lxk/a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lxk/a;-><init>(Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;I)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->p:Lxk/a;

    new-instance v0, Landroidx/appcompat/widget/s2;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Landroidx/appcompat/widget/s2;-><init>(Landroid/view/KeyEvent$Callback;I)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->q:Landroidx/appcompat/widget/s2;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 3

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->m:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    return v2

    :cond_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->e:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lxk/b;

    iget-boolean v0, v0, Lxk/b;->j:Z

    if-eqz v0, :cond_2

    return v1

    :cond_3
    return v2
.end method

.method public final b(Ljava/util/ArrayList;)V
    .locals 5

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->e:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lyj/b;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->e:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lxk/b;

    iget-object v3, v3, Lxk/b;->e:Ljava/lang/String;

    invoke-virtual {v1}, Lyj/b;->a()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    iput-boolean v3, v1, Lyj/b;->q:Z

    new-instance v3, Lxk/b;

    invoke-direct {v3, v1}, Lxk/b;-><init>(Lyj/b;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_3
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->e:Ljava/util/ArrayList;

    const/4 p1, 0x0

    invoke-virtual {p0, p1, v0}, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z

    :cond_4
    :goto_1
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 6

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const-string v4, "valid_state"

    invoke-virtual {v0, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v4, "Valid state : "

    const-string v5, "Edge.EdgePanelRoutineSetting"

    invoke-static {v4, v0, v5}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    if-eqz v0, :cond_1

    if-eq v0, v2, :cond_1

    move v4, v3

    goto :goto_0

    :cond_1
    move v4, v2

    :goto_0
    if-eqz v4, :cond_2

    :goto_1
    move v0, v3

    goto :goto_3

    :cond_2
    invoke-virtual {p0, v2}, Landroid/app/Activity;->requestWindowFeature(I)Z

    const/4 v4, -0x4

    if-eq v0, v4, :cond_4

    const/4 v4, -0x3

    if-eq v0, v4, :cond_3

    const-string v0, ""

    goto :goto_2

    :cond_3
    const v0, 0x7f13022f

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_4
    const v0, 0x7f13002d

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_2
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v5, 0x7f130230

    invoke-virtual {p0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v4, Lca/y;

    invoke-direct {v4, v1, p0}, Lca/y;-><init>(ILjava/lang/Object;)V

    const v5, 0x7f1301c1

    invoke-virtual {v0, v5, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v4, Lbi/n;

    const/4 v5, 0x2

    invoke-direct {v4, v5, p0}, Lbi/n;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->o:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    move v0, v2

    :goto_3
    if-eqz v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v4, 0x50

    invoke-virtual {v0, v4}, Landroid/view/Window;->setGravity(I)V

    const v0, 0x7f0d0061

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    if-eqz p1, :cond_6

    const-string v0, "saved_enabled"

    invoke-virtual {p1, v0, v2}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->m:Z

    iput-boolean v3, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->l:Z

    const-string v0, "saved_list"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_6

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->e:Ljava/util/ArrayList;

    :cond_6
    const p1, 0x7f0a02c2

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->i:Landroid/widget/ListView;

    new-instance p1, Lxk/c;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->e:Ljava/util/ArrayList;

    invoke-direct {p1, p0, v0, v4}, Lxk/c;-><init>(Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->h:Lxk/c;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->i:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const p1, 0x7f0a00ee

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->j:Landroid/widget/TextView;

    const p1, 0x7f0a0442

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->n:Landroid/widget/Switch;

    new-instance v0, Lp4/d;

    invoke-direct {v0, v1, p0}, Lp4/d;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "intent_params"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->l:Z

    if-eqz v0, :cond_7

    const-string v0, ";"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, v3

    const-string v0, "0"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->m:Z

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->n:Landroid/widget/Switch;

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setChecked(Z)V

    :cond_7
    new-instance p1, Lhk/z;

    invoke-direct {p1, p0}, Lhk/z;-><init>(Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;)V

    new-array p0, v3, [Ljava/lang/Void;

    invoke-virtual {p1, p0}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public final onDestroy()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public final onResume()V
    .locals 4

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-virtual {p0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v1, v0

    float-to-int v0, v1

    const/16 v1, 0x1df

    if-ge v0, v1, :cond_0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    goto :goto_0

    :cond_0
    const/16 v2, 0x2a0

    if-le v0, v1, :cond_1

    if-gt v0, v2, :cond_1

    const-wide v0, 0x3fe428f5c28f5c29L    # 0.63

    goto :goto_0

    :cond_1
    const/16 v1, 0x3d9

    if-le v0, v2, :cond_2

    if-gt v0, v1, :cond_2

    const-wide v0, 0x3fe199999999999aL    # 0.55

    goto :goto_0

    :cond_2
    if-le v0, v1, :cond_3

    const/16 v1, 0x77f

    if-gt v0, v1, :cond_3

    const-wide v0, 0x3fd6666666666666L    # 0.35

    goto :goto_0

    :cond_3
    const-wide/high16 v0, 0x3fd0000000000000L    # 0.25

    :goto_0
    invoke-virtual {p0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    invoke-virtual {v2}, Landroid/view/Display;->getWidth()I

    move-result v2

    int-to-double v2, v2

    mul-double/2addr v2, v0

    double-to-int v0, v2

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->width:I

    return-void
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "saved_enabled"

    iget-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->m:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "saved_list"

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->e:Ljava/util/ArrayList;

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method
