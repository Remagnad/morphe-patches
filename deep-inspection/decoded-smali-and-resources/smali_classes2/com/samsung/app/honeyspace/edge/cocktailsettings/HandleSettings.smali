.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;
.super Landroidx/appcompat/app/a;
.source "SourceFile"


# static fields
.field public static final synthetic F:I


# instance fields
.field public A:F

.field public B:Ljava/lang/String;

.field public final C:Ly0/g;

.field public final D:Ln0/f;

.field public final E:Lqj/e;

.field public e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

.field public h:Landroid/view/View;

.field public i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

.field public j:Landroid/view/View;

.field public k:Landroid/widget/RelativeLayout;

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public p:I

.field public q:I

.field public r:I

.field public s:Z

.field public t:I

.field public u:I

.field public v:I

.field public w:I

.field public x:I

.field public y:Z

.field public z:F


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Landroidx/appcompat/app/a;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->y:Z

    new-instance v0, Ly0/g;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x7

    invoke-direct {v0, p0, v1, v2}, Ly0/g;-><init>(Ljava/lang/Object;Landroid/os/Looper;I)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->C:Ly0/g;

    new-instance v0, Ln0/f;

    const/16 v1, 0xe

    invoke-direct {v0, v1, p0}, Ln0/f;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->D:Ln0/f;

    new-instance v0, Lqj/e;

    invoke-direct {v0, p0}, Lqj/e;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->E:Lqj/e;

    return-void
.end method


# virtual methods
.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->a(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->a(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/d0;->getSupportFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    const v2, 0x7f0a021d

    invoke-virtual {v0, v2}, Landroidx/fragment/app/x0;->C(I)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;

    if-eqz v0, :cond_2

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->F:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    if-eqz v2, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->F:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    invoke-virtual {v2}, Landroidx/preference/Preference;->o()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->F:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->i0:Landroid/view/View;

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Landroidx/preference/Preference;->o()Z

    move-result v2

    if-nez v2, :cond_2

    const/4 v2, 0x2

    new-array v2, v2, [I

    iget-object v3, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->i0:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v3, v2, v1

    const/4 v4, 0x1

    aget v2, v2, v4

    iget-object v4, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->i0:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    iget-object v5, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->i0:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v7

    int-to-float v8, v3

    cmpl-float v8, v6, v8

    if-ltz v8, :cond_2

    add-int/2addr v3, v4

    int-to-float v3, v3

    cmpg-float v3, v6, v3

    if-gtz v3, :cond_2

    int-to-float v3, v2

    cmpl-float v3, v7, v3

    if-ltz v3, :cond_2

    add-int/2addr v2, v5

    int-to-float v2, v2

    cmpg-float v2, v7, v2

    if-gtz v2, :cond_2

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->h0:Landroid/widget/Toast;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/widget/Toast;->cancel()V

    :cond_1
    const v2, 0x7f13036d

    iget-object v3, v0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    invoke-static {v3, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->h0:Landroid/widget/Toast;

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :cond_2
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_3
    :goto_0
    return v1
.end method

.method public final h()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " ActiveEdgeArea="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->o:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " handlePos(%)="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->z:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " handlePos(px)="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " handleSize(%)="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->A:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " handleSize(px)="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " handleTransparency="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->q:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " handleWidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->w:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " handleColor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->r:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " handleLongPress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Luh/a;->t(Landroid/content/Context;)Z

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final i()V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgeScreenSettingsMain;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "FromPanel"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "from_class"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public final j()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->k:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lk0/f;

    invoke-static {p0}, Lhk/y;->c(Landroid/content/Context;)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {p0}, Lhk/y;->a(Landroid/content/Context;)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->o:I

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public final onBackPressed()V
    .locals 1

    invoke-super {p0}, Landroidx/activity/i;->onBackPressed()V

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->y:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i()V

    :cond_0
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p1}, Landroidx/appcompat/app/a;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-boolean v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->s:Z

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v3

    if-eq v2, v3, :cond_0

    new-instance v2, Landroid/os/Message;

    invoke-direct {v2}, Landroid/os/Message;-><init>()V

    const/4 v3, 0x0

    iput v3, v2, Landroid/os/Message;->what:I

    iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v3, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->C:Ly0/g;

    invoke-virtual {v3, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    iget v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->v:I

    iget v3, v1, Landroid/content/res/Configuration;->orientation:I

    if-eq v2, v3, :cond_2

    invoke-static/range {p0 .. p0}, Lhi/a;->a0(Landroid/app/Activity;)V

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->j()V

    iget v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->o:I

    if-nez v2, :cond_1

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->getHandlePos()I

    move-result v2

    iput v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    goto :goto_0

    :cond_1
    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->getHandlePos()I

    move-result v2

    iput v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "largest"

    invoke-static {v2, v3}, Luh/a;->w(Landroid/content/Context;Ljava/lang/String;)F

    move-result v2

    invoke-static {v0, v2}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->t:I

    invoke-virtual/range {p0 .. p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "smallest"

    invoke-static {v2, v3}, Luh/a;->w(Landroid/content/Context;Ljava/lang/String;)F

    move-result v2

    invoke-static {v0, v2}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->u:I

    iget v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    iget v4, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->v:I

    invoke-static {v0, v4}, Lhk/y;->d(Landroid/content/Context;I)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v2, v4

    invoke-static {v0, v2}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    iget v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    int-to-float v2, v2

    mul-float/2addr v2, v3

    iget v3, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->v:I

    invoke-static {v0, v3}, Lhk/y;->d(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v8

    iput v8, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    iget-object v3, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    const/4 v5, 0x0

    iget v6, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    iget v7, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->q:I

    iget v9, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->w:I

    iget-object v4, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->h:Landroid/view/View;

    invoke-virtual/range {v3 .. v9}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->b(Landroid/view/View;IIIII)V

    iget-object v10, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    const/4 v12, 0x1

    iget v13, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    iget v14, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->q:I

    iget v15, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    iget v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->w:I

    iget-object v11, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->j:Landroid/view/View;

    move/from16 v16, v2

    invoke-virtual/range {v10 .. v16}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->b(Landroid/view/View;IIIII)V

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    iput v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->v:I

    :cond_2
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 6

    invoke-super {p0, p1}, Landroidx/fragment/app/d0;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lhi/a;->d1(Landroid/app/Activity;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const-string v1, ":settings:fragment_args_key"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->B:Ljava/lang/String;

    const-string v1, "FromPanel"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->y:Z

    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result p1

    const/high16 v1, 0x10000000

    and-int/2addr p1, v1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    iput v0, p1, Landroid/os/Message;->what:I

    iput-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->C:Ly0/g;

    invoke-virtual {v1, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    const p1, 0x7f0d01c6

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setContentView(I)V

    const p1, 0x7f0a060e

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object p1

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    invoke-virtual {p1, v1}, Lf/b;->n(Z)V

    :cond_1
    const p1, 0x7f0a0084

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/AppBarLayout;

    invoke-virtual {p1, v0, v0, v1}, Lcom/google/android/material/appbar/AppBarLayout;->i(ZZZ)V

    const p1, 0x7f0a0147

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    const v2, 0x7f130384

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    const v2, 0x7f0602e9

    invoke-virtual {p0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setExpandedTitleColor(I)V

    invoke-virtual {p0}, Landroidx/fragment/app/d0;->getSupportFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Landroidx/fragment/app/a;

    invoke-direct {v2, p1}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/x0;)V

    new-instance p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;

    invoke-direct {p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;-><init>()V

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3, v1}, Landroid/os/Bundle;-><init>(I)V

    const-string v4, "preferenceKey"

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->B:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Landroidx/fragment/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->E:Lqj/e;

    iput-object v3, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->A:Lzj/b;

    const v3, 0x7f0a021d

    invoke-virtual {v2, p1, v3}, Landroidx/fragment/app/i1;->d(Landroidx/fragment/app/Fragment;I)V

    iput v0, v2, Landroidx/fragment/app/i1;->f:I

    invoke-virtual {v2}, Landroidx/fragment/app/a;->g()I

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result p1

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->s:Z

    const p1, 0x7f0a025b

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->k:Landroid/widget/RelativeLayout;

    iget-boolean v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->s:Z

    if-eqz v2, :cond_2

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_2
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    const p1, 0x7f0a0255

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->D:Ln0/f;

    invoke-virtual {p1, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandlePosListener(Lqj/d;)V

    const p1, 0x7f0a0253

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->h:Landroid/view/View;

    invoke-static {v1, p1}, Lhi/a;->X0(ILandroid/view/View;)V

    const p1, 0x7f0a0259

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p1, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandlePosListener(Lqj/d;)V

    const p1, 0x7f0a0257

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->j:Landroid/view/View;

    invoke-static {v1, p1}, Lhi/a;->X0(ILandroid/view/View;)V

    return-void
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v0, 0x102002c

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "EG_114"

    const-string v1, "EG_1001"

    invoke-static {p1, v0, v1}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->y:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i()V

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public final onPause()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onPause:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.HandleSettings"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-super {p0}, Landroidx/fragment/app/d0;->onPause()V

    return-void
.end method

.method public final onResume()V
    .locals 8

    invoke-super {p0}, Landroidx/fragment/app/d0;->onResume()V

    invoke-static {p0}, Lhk/y;->i(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_0
    invoke-static {p0}, Lhi/a;->q0(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lzn/a;->I(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->s:Z

    const/16 v2, 0x8

    const v3, 0x7f0a03f6

    if-eqz v0, :cond_2

    invoke-virtual {p0, v3}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->k:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v3}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->k:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->v:I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "smallest"

    invoke-static {v0, v2}, Luh/a;->w(Landroid/content/Context;Ljava/lang/String;)F

    move-result v0

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "largest"

    invoke-static {v2, v3}, Luh/a;->w(Landroid/content/Context;Ljava/lang/String;)F

    move-result v2

    invoke-static {p0, v2}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v2

    iput v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->t:I

    invoke-static {p0, v0}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->u:I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Luh/a;->u(Landroid/content/Context;)F

    move-result v0

    invoke-static {p0, v0}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Luh/a;->v(Landroid/content/Context;)F

    move-result v0

    invoke-static {p0, v0}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/samsung/app/honeyspace/edge/settings/EdgeSettingProvider;->j:Landroid/net/Uri;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_3

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0

    :cond_3
    if-eqz v0, :cond_4

    :goto_2
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_4
    iput v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->q:I

    sget-boolean v0, Lxj/a;->e:Z

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Luh/a;->r(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->r:I

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v1, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleColor(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v1, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleColor(I)V

    :cond_5
    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->l:I

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->m:I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Luh/a;->x(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->w:I

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->x:I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Luh/a;->u(Landroid/content/Context;)F

    move-result v0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->z:F

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Luh/a;->v(Landroid/content/Context;)F

    move-result v0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->A:F

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onResume:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.HandleSettings"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "EG_114"

    invoke-static {v0, v1}, Lgi/k;->R(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {p0}, Lhi/a;->a0(Landroid/app/Activity;)V

    return-void

    :cond_6
    :goto_3
    const v0, 0x7f13015d

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method
