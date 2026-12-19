.class public final Lf/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public h:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x8

    iput v0, p0, Lf/f;->e:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 2
    iput p1, p0, Lf/f;->e:I

    iput-object p2, p0, Lf/f;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/preference/SwitchPreference;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lf/f;->e:I

    .line 3
    invoke-direct {p0, v0, p1}, Lf/f;-><init>(ILjava/lang/Object;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/preference/SwitchPreferenceCompat;)V
    .locals 1

    const/4 v0, 0x5

    iput v0, p0, Lf/f;->e:I

    .line 4
    invoke-direct {p0, v0, p1}, Lf/f;-><init>(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 8

    iget v0, p0, Lf/f;->e:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    :try_start_0
    iget-object p0, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RelativeLinkPreference;

    iget-object p0, p0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "com.android.settings"

    const-string v1, "com.android.settings.Settings$NotificationPopupStyleSettingsActivity"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const v0, 0x10008000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "Edge.RelativeLinkPreference"

    const-string v0, "Activity Not Found"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void

    :pswitch_1
    iget-object p0, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lhf/m;

    invoke-direct {v5, p0, v1}, Lhf/m;-><init>(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :pswitch_2
    iget-object p0, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast p0, Lcom/google/android/material/datepicker/MaterialCalendar;

    iget p1, p0, Lcom/google/android/material/datepicker/MaterialCalendar;->k:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    invoke-virtual {p0, v2}, Lcom/google/android/material/datepicker/MaterialCalendar;->l(I)V

    goto :goto_1

    :cond_0
    if-ne p1, v2, :cond_1

    invoke-virtual {p0, v0}, Lcom/google/android/material/datepicker/MaterialCalendar;->l(I)V

    :cond_1
    :goto_1
    return-void

    :pswitch_3
    iget-object p1, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast p1, Lj6/g;

    iget-boolean v0, p1, Lj6/g;->o:Z

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast p1, Lj6/g;

    iget-boolean v0, p1, Lj6/g;->q:Z

    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    new-array v1, v2, [I

    const/4 v3, 0x0

    const v4, 0x101035b

    aput v4, v1, v3

    invoke-virtual {v0, v1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v0

    invoke-virtual {v0, v3, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, p1, Lj6/g;->p:Z

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    iput-boolean v2, p1, Lj6/g;->q:Z

    :cond_2
    iget-boolean p1, p1, Lj6/g;->p:Z

    if-eqz p1, :cond_3

    iget-object p0, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast p0, Lj6/g;

    invoke-virtual {p0}, Lj6/g;->cancel()V

    :cond_3
    return-void

    :pswitch_4
    iget-object p0, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual {p0}, Landroidx/preference/Preference;->b()V

    return-void

    :pswitch_5
    iget-object p0, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/preference/SwitchPreference;

    invoke-virtual {p0}, Landroidx/preference/Preference;->b()V

    return-void

    :pswitch_6
    iget-object p0, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/preference/Preference;

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->C(Landroid/view/View;)V

    return-void

    :pswitch_7
    iget-object p0, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/appcompat/widget/Toolbar;

    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->S:Landroidx/appcompat/widget/o4;

    if-nez p0, :cond_4

    goto :goto_2

    :cond_4
    iget-object v1, p0, Landroidx/appcompat/widget/o4;->h:Lk/n;

    :goto_2
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lk/n;->collapseActionView()Z

    :cond_5
    return-void

    :pswitch_8
    iget-object p1, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast p1, Landroidx/appcompat/widget/SeslSwitchBar;

    iget-object p1, p1, Landroidx/appcompat/widget/SeslSwitchBar;->h:Landroidx/appcompat/widget/SeslToggleSwitch;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p0, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/appcompat/widget/SeslSwitchBar;

    iget-object p0, p0, Landroidx/appcompat/widget/SeslSwitchBar;->h:Landroidx/appcompat/widget/SeslToggleSwitch;

    invoke-virtual {p0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    xor-int/2addr p1, v2

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/SeslToggleSwitch;->setChecked(Z)V

    :cond_6
    return-void

    :pswitch_9
    iget-object v0, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast v0, Lf/n;

    iget-object v3, v0, Lf/n;->k:Landroid/widget/Button;

    if-ne p1, v3, :cond_7

    iget-object v3, v0, Lf/n;->m:Landroid/os/Message;

    if-eqz v3, :cond_7

    invoke-static {v3}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v1

    goto :goto_3

    :cond_7
    iget-object v3, v0, Lf/n;->o:Landroid/widget/Button;

    if-ne p1, v3, :cond_8

    iget-object v3, v0, Lf/n;->q:Landroid/os/Message;

    if-eqz v3, :cond_8

    invoke-static {v3}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v1

    goto :goto_3

    :cond_8
    iget-object v3, v0, Lf/n;->s:Landroid/widget/Button;

    if-ne p1, v3, :cond_9

    iget-object p1, v0, Lf/n;->u:Landroid/os/Message;

    if-eqz p1, :cond_9

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v1

    :cond_9
    :goto_3
    if-eqz v1, :cond_a

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    :cond_a
    iget-object p0, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast p0, Lf/n;

    iget-object p1, p0, Lf/n;->N:Lf/l;

    iget-object p0, p0, Lf/n;->b:Lf/n0;

    invoke-virtual {p1, v2, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void

    :goto_4
    iget-object p0, p0, Lf/f;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
