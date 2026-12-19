.class public final synthetic Lca/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ls2/i;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;I)V
    .locals 0

    iput p2, p0, Lca/x;->e:I

    iput-object p1, p0, Lca/x;->h:Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(Landroidx/preference/Preference;Ljava/io/Serializable;)Z
    .locals 4

    iget v0, p0, Lca/x;->e:I

    const/4 v1, 0x1

    const-string v2, "preference"

    iget-object p0, p0, Lca/x;->h:Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;

    const-string v3, "this$0"

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    sget v0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->F:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p1, p2, Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object p0

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lf9/t0;->m(Z)V

    sget-object p0, Li9/c;->e:Li9/c;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string p2, "508"

    invoke-virtual {p0, p1, p2}, Li9/c;->c(ILjava/lang/String;)V

    :cond_0
    return v1

    :pswitch_1
    sget v0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->F:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p1, p2, Ljava/lang/Boolean;

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object p0

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lf9/t0;->n(Z)V

    sget-object p0, Li9/c;->e:Li9/c;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string p2, "501"

    invoke-virtual {p0, p1, p2}, Li9/c;->c(ILjava/lang/String;)V

    :cond_1
    return v1

    :pswitch_2
    sget v0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->F:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p1, p2, Ljava/lang/Boolean;

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object p0

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lf9/t0;->g(Z)V

    :cond_2
    return v1

    :pswitch_3
    sget v0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->F:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p1, p2, Ljava/lang/Boolean;

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object p0

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lf9/t0;->i(Z)V

    sget-object p0, Li9/c;->e:Li9/c;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string p2, "511"

    invoke-virtual {p0, p1, p2}, Li9/c;->c(ILjava/lang/String;)V

    :cond_3
    return v1

    :pswitch_4
    sget v0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->F:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p1, p2, Ljava/lang/Boolean;

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object p0

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lf9/t0;->l(Z)V

    sget-object p0, Li9/c;->e:Li9/c;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string p2, "505"

    invoke-virtual {p0, p1, p2}, Li9/c;->c(ILjava/lang/String;)V

    :cond_4
    return v1

    :pswitch_5
    sget v0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->F:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p1, p2, Ljava/lang/Boolean;

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object p0

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lf9/t0;->h(Z)V

    sget-object p0, Li9/c;->e:Li9/c;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string p2, "509"

    invoke-virtual {p0, p1, p2}, Li9/c;->c(ILjava/lang/String;)V

    :cond_5
    return v1

    :pswitch_6
    sget v0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->F:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p1, p2, Ljava/lang/Boolean;

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object p0

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lf9/t0;->k(Z)V

    sget-object p0, Li9/c;->e:Li9/c;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string p2, "510"

    invoke-virtual {p0, p1, p2}, Li9/c;->c(ILjava/lang/String;)V

    :cond_6
    return v1

    :goto_0
    sget v0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->F:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p1, p2, Ljava/lang/Boolean;

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object p0

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lf9/t0;->j(Z)V

    :cond_7
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
