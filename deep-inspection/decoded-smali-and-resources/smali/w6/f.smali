.class public final Lw6/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/gson/internal/m;
.implements Lih/a;
.implements Ltk/b;
.implements Lhk/o;
.implements Ls2/i;
.implements Lr2/a;
.implements Ldagger/hilt/android/internal/builders/ActivityRetainedComponentBuilder;


# instance fields
.field public final synthetic e:I

.field public final h:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0xf

    iput v0, p0, Lw6/f;->e:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljm/a;

    invoke-direct {v0}, Ljm/a;-><init>()V

    .line 3
    iput-object v0, p0, Lw6/f;->h:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 4
    iput p1, p0, Lw6/f;->e:I

    iput-object p2, p0, Lw6/f;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lgl/t;)V
    .locals 1

    .line 5
    const/16 v0, 0xd

    iput v0, p0, Lw6/f;->e:I

    invoke-direct {p0, v0, p1}, Lw6/f;-><init>(ILjava/lang/Object;)V

    return-void
.end method

.method public synthetic constructor <init>(Lw1/a;)V
    .locals 0

    const/16 p1, 0xf

    iput p1, p0, Lw6/f;->e:I

    .line 6
    invoke-direct {p0}, Lw6/f;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(JJ)V
    .locals 2

    sget v0, Lih/e;->g:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lw6/f;->h:Ljava/lang/Object;

    check-cast p0, Lih/d;

    iget-object v1, p0, Lih/d;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] backup: onProgress: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "e"

    invoke-static {v1, v0}, Lch/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lih/d;->m:Lhh/b;

    move-object v1, v0

    check-cast v1, Lih/c;

    iget-object v1, v1, Lih/c;->b:Lih/e;

    iput-wide p1, v1, Lih/e;->c:J

    check-cast v0, Lih/c;

    iget-object p1, v0, Lih/c;->b:Lih/e;

    iput-wide p3, p1, Lih/e;->d:J

    iget-object p1, p0, Lih/d;->i:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object p0, p0, Lih/d;->l:Landroid/net/Uri;

    const/4 p2, 0x0

    invoke-virtual {p1, p0, p2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    return-void
.end method

.method public final b(I)V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Color set Listener : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " alpha : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " alpha hex: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.ColorSelectorPreference"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lw6/f;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

    iget-object v0, p0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v2, "handler_recently_used_color"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v2, Lcom/samsung/app/honeyspace/edge/settings/EdgeSettingProvider;->m:Landroid/net/Uri;

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    const/16 v0, 0xa

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->e0:I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->d0:Lwj/b;

    invoke-virtual {v0}, Lwj/b;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->j0:Lzj/b;

    const/4 v1, 0x1

    check-cast v0, Lqj/e;

    invoke-virtual {v0, p1, v1}, Lqj/e;->c(IZ)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->j0:Lzj/b;

    iget-object v1, p0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    iget v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->e0:I

    check-cast v0, Lqj/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, p1}, Luh/a;->Z(Landroid/content/Context;II)V

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->h0:I

    return-void
.end method

.method public final build()Ldagger/hilt/android/components/ActivityRetainedComponent;
    .locals 1

    new-instance v0, Lgl/k;

    iget-object p0, p0, Lw6/f;->h:Ljava/lang/Object;

    check-cast p0, Lgl/t;

    invoke-direct {v0, p0}, Lgl/k;-><init>(Lgl/t;)V

    return-object v0
.end method

.method public final c(Landroidx/preference/Preference;Ljava/io/Serializable;)Z
    .locals 1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    instance-of p2, p1, Lrj/d;

    if-eqz p2, :cond_0

    check-cast p1, Lrj/d;

    iget-object p2, p1, Lrj/d;->o0:Lyj/b;

    iput-boolean p0, p2, Lyj/b;->r:Z

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "panel: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lrj/d;->o0:Lyj/b;

    invoke-virtual {p1}, Lyj/b;->f()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", isChecked  :"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Edge.HideContentOnLockScreenFragment"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final d(Z)V
    .locals 2

    sget v0, Lih/e;->g:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lw6/f;->h:Ljava/lang/Object;

    move-object v1, p0

    check-cast v1, Lih/d;

    iget-object v1, v1, Lih/d;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] backup: complete: isSuccess: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "e"

    invoke-static {v1, v0}, Lch/c;->c(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Lih/d;

    iget-object v0, v0, Lih/d;->m:Lhh/b;

    check-cast v0, Lih/c;

    iget-object v0, v0, Lih/c;->b:Lih/e;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lih/e;->e:Z

    move-object v0, p0

    check-cast v0, Lih/d;

    iget-object v0, v0, Lih/d;->m:Lhh/b;

    check-cast v0, Lih/c;

    iget-object v0, v0, Lih/c;->b:Lih/e;

    iput-boolean p1, v0, Lih/e;->f:Z

    move-object p1, p0

    check-cast p1, Lih/d;

    iget-object p1, p1, Lih/d;->i:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    move-object v0, p0

    check-cast v0, Lih/d;

    iget-object v0, v0, Lih/d;->l:Landroid/net/Uri;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    move-object p1, p0

    check-cast p1, Lih/d;

    iget-object p1, p1, Lih/d;->j:Landroid/os/ParcelFileDescriptor;

    if-eqz p1, :cond_0

    :try_start_0
    check-cast p0, Lih/d;

    iget-object p0, p0, Lih/d;->j:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public final e()Ljava/lang/Object;
    .locals 3

    iget-object p0, p0, Lw6/f;->h:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Ljava/lang/reflect/Type;

    instance-of v0, v0, Ljava/lang/reflect/ParameterizedType;

    const-string v1, "Invalid EnumMap type: "

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Ljava/lang/reflect/Type;

    check-cast v0, Ljava/lang/reflect/ParameterizedType;

    invoke-interface {v0}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    instance-of v2, v0, Ljava/lang/Class;

    if-eqz v2, :cond_0

    new-instance p0, Ljava/util/EnumMap;

    check-cast v0, Ljava/lang/Class;

    invoke-direct {p0, v0}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    return-object p0

    :cond_0
    new-instance v0, Lcom/google/gson/n;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/lang/reflect/Type;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/google/gson/n;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Lcom/google/gson/n;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/lang/reflect/Type;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/google/gson/n;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final f(Landroid/view/View;)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    iget-object p0, p0, Lw6/f;->h:Ljava/lang/Object;

    check-cast p0, Lx6/m;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lx6/m;->a(I)V

    return-void
.end method

.method public final getClickedBtn(Z)V
    .locals 4

    const/4 v0, 0x0

    iget-object p0, p0, Lw6/f;->h:Ljava/lang/Object;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->y:Ltk/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "confirmed"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object p1, p1, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v2, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v3, "setDataTransConfirmed"

    invoke-virtual {p1, v2, v3, v0, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Lcom/honeyspace/ui/common/widget/a;

    const/16 v0, 0x1a

    invoke-direct {p1, v0, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->R:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->y:Ltk/c;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v3, "time"

    invoke-virtual {p1, v3, v1, v2}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    iget-object p0, p0, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v1, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v2, "updateTime"

    invoke-virtual {p0, v1, v2, v0, p1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    :goto_0
    return-void
.end method

.method public final onCancelCheck()V
    .locals 1

    iget-object p0, p0, Lw6/f;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->l:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final onDismiss()V
    .locals 0

    return-void
.end method

.method public final onFinishCheck(Ljava/lang/Integer;Z)V
    .locals 0

    iget-object p0, p0, Lw6/f;->h:Ljava/lang/Object;

    move-object p2, p0

    check-cast p2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->n:I

    move-object p1, p0

    check-cast p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;

    iget-object p1, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->l:Landroid/widget/ProgressBar;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->o()V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    iget v0, p0, Lw6/f;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    iget-object p0, p0, Lw6/f;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/reflect/Field;

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method
