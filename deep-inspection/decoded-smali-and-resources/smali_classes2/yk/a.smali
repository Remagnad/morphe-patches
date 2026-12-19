.class public final Lyk/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;I)V
    .locals 0

    iput p2, p0, Lyk/a;->e:I

    iput-object p1, p0, Lyk/a;->h:Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Lyk/a;->e:I

    iget-object p0, p0, Lyk/a;->h:Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;

    packed-switch v0, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->h:Ljava/lang/String;

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_0

    const-string p0, "startResizePanelViewDown"

    invoke-static {p0}, Lk9/a;->u0(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-interface {v0, p0}, Lzj/a;->startResizePanelViewDown(Ljava/lang/String;)V

    :goto_0
    return-void

    :pswitch_1
    const/4 v0, 0x1

    sput-boolean v0, Lhk/j;->b:Z

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->h:Ljava/lang/String;

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_1

    const-string p0, "setPanelViewVisible"

    invoke-static {p0}, Lk9/a;->u0(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    invoke-interface {v0, p0}, Lzj/a;->setPanelViewVisible(Ljava/lang/String;)V

    :goto_1
    return-void

    :pswitch_2
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->h:Ljava/lang/String;

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_2

    const-string p0, "showPanelView"

    invoke-static {p0}, Lk9/a;->u0(Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    invoke-interface {v0, p0}, Lzj/a;->showPanelView(Ljava/lang/String;)V

    :goto_2
    return-void

    :pswitch_3
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->h:Ljava/lang/String;

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_3

    const-string p0, "hidePanelView"

    invoke-static {p0}, Lk9/a;->u0(Ljava/lang/String;)V

    goto :goto_3

    :cond_3
    invoke-interface {v0, p0}, Lzj/a;->hidePanelView(Ljava/lang/String;)V

    :goto_3
    return-void

    :pswitch_4
    iget p0, p0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->e:I

    invoke-static {p0}, Lk9/a;->m(I)V

    return-void

    :pswitch_5
    invoke-static {}, Lk9/a;->z()V

    return-void

    :goto_4
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->h:Ljava/lang/String;

    sget-object v0, Lk9/a;->m:Lzj/a;

    if-nez v0, :cond_4

    const-string p0, "stopResizePanelViewDown"

    invoke-static {p0}, Lk9/a;->u0(Ljava/lang/String;)V

    goto :goto_5

    :cond_4
    invoke-interface {v0, p0}, Lzj/a;->stopResizePanelViewDown(Ljava/lang/String;)V

    :goto_5
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
