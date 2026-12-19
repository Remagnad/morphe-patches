.class public final synthetic Lrj/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ls2/i;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;I)V
    .locals 0

    iput p2, p0, Lrj/c;->e:I

    iput-object p1, p0, Lrj/c;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(Landroidx/preference/Preference;Ljava/io/Serializable;)Z
    .locals 6

    iget p1, p0, Lrj/c;->e:I

    const-string v0, "1"

    const-string v1, "EG_114"

    iget-object p0, p0, Lrj/c;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;

    const/4 v2, 0x1

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    sget p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->P:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    xor-int/2addr p1, v2

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    const-string v4, "handler_long_press"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    sget-object v4, Lcom/samsung/app/honeyspace/edge/settings/EdgeSettingProvider;->k:Landroid/net/Uri;

    invoke-virtual {p2, v4, v3}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "0"

    :goto_0
    const-string p1, "EG_1176"

    invoke-static {p0, v1, p1, v0}, Lgi/k;->Q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :pswitch_1
    sget p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->P:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->B:I

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->o()V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->A:Lzj/b;

    if-eqz p1, :cond_2

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->B:I

    check-cast p1, Lqj/e;

    iget-object p1, p1, Lqj/e;->a:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;

    iput p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->o:I

    const-string p2, "EG_1171"

    const/4 v3, 0x0

    const/16 v4, 0x8

    if-nez p0, :cond_1

    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->getHandlePos()I

    move-result p0

    iput p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    iget-object v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v0, p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandlePos(I)V

    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "2"

    invoke-static {p0, v1, p2, p1}, Lgi/k;->Q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->getHandlePos()I

    move-result p0

    iput p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    iget-object v5, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v5, p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandlePos(I)V

    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p0, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1, p2, v0}, Lgi/k;->Q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    return v2

    :pswitch_2
    sget p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->P:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of p1, p2, Ljava/lang/Integer;

    if-eqz p1, :cond_3

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->getHandlerWidthDetail(I)Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    const-string p2, "EG_1178"

    invoke-static {p0, v1, p2, p1}, Lgi/k;->Q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return v2

    :goto_2
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    new-instance p2, Landroid/content/ContentValues;

    invoke-direct {p2}, Landroid/content/ContentValues;-><init>()V

    const-string v0, "handler_vibration"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object p1, Lcom/samsung/app/honeyspace/edge/settings/EdgeSettingProvider;->l:Landroid/net/Uri;

    invoke-virtual {p0, p1, p2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    return v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
