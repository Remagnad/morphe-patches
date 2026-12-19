.class public final Lcom/honeyspace/ui/common/touch/HomeKeyListener;
.super Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;-><init>()V

    return-void
.end method

.method private final handleIconKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    sget-object p0, Lcom/honeyspace/ui/common/util/FocusHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/util/FocusHelper;->getScreenView(Landroid/view/View;)Lcom/honeyspace/ui/common/ScreenView;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/ui/common/ScreenView;->isHotSeatPotView()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/util/FocusHelper;->handleHotseatButtonKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/util/FocusHelper;->handleIconKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method private final onKeyPressDelete(Landroid/view/View;)Z
    .locals 9

    instance-of p0, p1, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    const/4 v0, 0x1

    const-string v1, "view.context"

    if-eqz p0, :cond_0

    move-object v2, p1

    check-cast v2, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    move-object p0, p1

    check-cast p0, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "DELETE_FOLDER"

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    move-object v4, p1

    invoke-static/range {v2 .. v8}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable$DefaultImpls;->operateUniversalSwitchAction$default(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/Object;)Lmm/n;

    return v0

    :cond_0
    instance-of p0, p1, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz p0, :cond_1

    move-object v2, p1

    check-cast v2, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    move-object p0, p1

    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "REMOVE_FROM_HOME"

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    move-object v4, p1

    invoke-static/range {v2 .. v8}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable$DefaultImpls;->operateUniversalSwitchAction$default(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/Object;)Lmm/n;

    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private final onKeyPressDown(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/touch/HomeKeyListener;->handleIconKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    if-nez p3, :cond_1

    return v0

    :cond_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-eqz v1, :cond_2

    return v0

    :cond_2
    const/16 v1, 0x70

    if-eq p2, v1, :cond_3

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/touch/HomeKeyListener;->onKeyPressRight(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0

    :pswitch_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/touch/HomeKeyListener;->onKeyPressLeft(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0

    :pswitch_2
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/touch/HomeKeyListener;->onKeyPressDown(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/touch/HomeKeyListener;->onKeyPressUp(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0

    :cond_3
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/touch/HomeKeyListener;->onKeyPressDelete(Landroid/view/View;)Z

    move-result v0

    :goto_0
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onKeyPressLeft(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keyEvent"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/touch/HomeKeyListener;->handleIconKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyPressRight(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keyEvent"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/touch/HomeKeyListener;->handleIconKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyPressUp(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keyEvent"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/touch/HomeKeyListener;->handleIconKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method
