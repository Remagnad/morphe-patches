.class public final Lcl/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcl/g;


# instance fields
.field public final synthetic e:I

.field public final h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcl/n;->e:I

    iput-object p2, p0, Lcl/n;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private d()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel;

    return-object p0
.end method

.method private e()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel;

    invoke-virtual {p0}, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel;->getView()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private f(Landroid/content/res/Configuration;)V
    .locals 0

    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel;

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {p0, p1}, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel;->onOrientationChanged(I)V

    return-void
.end method

.method private g()V
    .locals 0

    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel;

    invoke-virtual {p0}, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel;->onClosePanel()V

    return-void
.end method

.method private h()V
    .locals 1

    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel;->onPanelVisibilityChanged(I)V

    return-void
.end method

.method private i()V
    .locals 1

    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel;->onPanelVisibilityChanged(I)V

    return-void
.end method

.method private j(Landroid/os/Bundle;)V
    .locals 0

    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel;

    invoke-virtual {p0, p1}, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel;->setData(Landroid/os/Bundle;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/res/Configuration;Landroid/os/Bundle;)V
    .locals 1

    iget v0, p0, Lcl/n;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-direct {p0, p1}, Lcl/n;->f(Landroid/content/res/Configuration;)V

    return-void

    :goto_0
    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;

    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;->onConfigurationChanged(Landroid/content/res/Configuration;Landroid/os/Bundle;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b()V
    .locals 1

    iget v0, p0, Lcl/n;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-direct {p0}, Lcl/n;->h()V

    return-void

    :goto_0
    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;

    invoke-virtual {p0}, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;->onPause()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c()V
    .locals 1

    iget v0, p0, Lcl/n;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-direct {p0}, Lcl/n;->i()V

    return-void

    :goto_0
    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;

    invoke-virtual {p0}, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;->onPostResume()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final getObject()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lcl/n;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-direct {p0}, Lcl/n;->d()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :goto_0
    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final getView()Landroid/view/View;
    .locals 1

    iget v0, p0, Lcl/n;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-direct {p0}, Lcl/n;->e()Landroid/view/View;

    move-result-object p0

    return-object p0

    :goto_0
    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;

    invoke-virtual {p0}, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;->getView()Landroid/view/View;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onCreate()V
    .locals 1

    iget v0, p0, Lcl/n;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    return-void

    :goto_0
    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;

    invoke-virtual {p0}, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;->onCreate()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onDestroy()V
    .locals 1

    iget v0, p0, Lcl/n;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-direct {p0}, Lcl/n;->g()V

    return-void

    :goto_0
    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;

    invoke-virtual {p0}, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;->onDestroy()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onResume()V
    .locals 1

    iget v0, p0, Lcl/n;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    return-void

    :goto_0
    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;

    invoke-virtual {p0}, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;->onResume()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final setData(Landroid/os/Bundle;)V
    .locals 1

    iget v0, p0, Lcl/n;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-direct {p0, p1}, Lcl/n;->j(Landroid/os/Bundle;)V

    return-void

    :goto_0
    iget-object p0, p0, Lcl/n;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;

    invoke-virtual {p0, p1}, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;->onReceiveContentInfo(Landroid/os/Bundle;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
