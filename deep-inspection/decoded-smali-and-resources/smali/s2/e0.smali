.class public final Ls2/e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Ls2/e0;->e:I

    iput-object p2, p0, Ls2/e0;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 3

    iget p1, p0, Ls2/e0;->e:I

    const/16 v0, 0x16

    const/16 v1, 0x15

    iget-object p0, p0, Ls2/e0;->h:Ljava/lang/Object;

    const/4 v2, 0x0

    packed-switch p1, :pswitch_data_0

    return v2

    :pswitch_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_1

    :cond_0
    const/4 p2, 0x1

    if-eq p1, v1, :cond_2

    if-eq p1, v0, :cond_1

    goto :goto_1

    :cond_1
    check-cast p0, Landroidx/preference/SeslSwitchPreferenceScreen;

    iget-boolean p1, p0, Landroidx/preference/TwoStatePreference;->d0:Z

    if-nez p1, :cond_4

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->a(Ljava/io/Serializable;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0, p2}, Landroidx/preference/TwoStatePreference;->X(Z)V

    goto :goto_0

    :cond_2
    check-cast p0, Landroidx/preference/SeslSwitchPreferenceScreen;

    iget-boolean p1, p0, Landroidx/preference/TwoStatePreference;->d0:Z

    if-eqz p1, :cond_4

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->a(Ljava/io/Serializable;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0, v2}, Landroidx/preference/TwoStatePreference;->X(Z)V

    :cond_3
    :goto_0
    move v2, p2

    :cond_4
    :goto_1
    return v2

    :pswitch_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_2

    :cond_5
    check-cast p0, Landroidx/preference/SeekBarPreference;

    iget-boolean p1, p0, Landroidx/preference/SeekBarPreference;->j0:Z

    if-nez p1, :cond_6

    if-eq p2, v1, :cond_9

    if-ne p2, v0, :cond_6

    goto :goto_2

    :cond_6
    const/16 p1, 0x17

    if-eq p2, p1, :cond_9

    const/16 p1, 0x42

    if-ne p2, p1, :cond_7

    goto :goto_2

    :cond_7
    iget-object p0, p0, Landroidx/preference/SeekBarPreference;->i0:Landroidx/appcompat/widget/SeslSeekBar;

    if-nez p0, :cond_8

    const-string p0, "SeekBarPreference"

    const-string p1, "SeekBar view is null and hence cannot be adjusted."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_8
    invoke-virtual {p0, p2, p3}, Landroidx/appcompat/widget/j3;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v2

    :cond_9
    :goto_2
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
