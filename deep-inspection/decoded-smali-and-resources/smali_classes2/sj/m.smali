.class public final synthetic Lsj/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;I)V
    .locals 0

    iput p2, p0, Lsj/m;->e:I

    iput-object p1, p0, Lsj/m;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget v0, p0, Lsj/m;->e:I

    const-string v1, "EG_115"

    iget-object p0, p0, Lsj/m;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->j:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "EG_1116"

    invoke-static {p0, v1, p1}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_1
    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->h(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;Landroid/view/View;)V

    return-void

    :pswitch_2
    sget-boolean p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->L:Z

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "EG_1001"

    invoke-static {p1, v1, v0}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/activity/i;->onBackPressed()V

    return-void

    :pswitch_3
    sget-boolean p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->L:Z

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lhi/a;->x0(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "EG_1120"

    invoke-static {p0, v1, p1}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :goto_0
    sget-boolean p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->L:Z

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "EG_1115"

    invoke-static {p0, v1, p1}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
