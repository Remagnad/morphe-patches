.class public final synthetic Lp4/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lp4/d;->e:I

    iput-object p2, p0, Lp4/d;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    iget v0, p0, Lp4/d;->e:I

    const-string v1, "this$0"

    iget-object p0, p0, Lp4/d;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Lba/e;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-boolean p2, p0, Lba/e;->i:Z

    invoke-virtual {p0}, Lba/e;->e()V

    return-void

    :pswitch_1
    check-cast p0, Lcom/google/android/material/chip/Chip;

    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->p:Lr6/h;

    if-eqz v0, :cond_1

    check-cast v0, Lf/u0;

    iget-object v0, v0, Lf/u0;->h:Ljava/lang/Object;

    check-cast v0, Lr6/a;

    if-eqz p2, :cond_0

    invoke-virtual {v0, p0}, Lr6/a;->a(Lr6/i;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_0
    iget-boolean v1, v0, Lr6/a;->e:Z

    invoke-virtual {v0, p0, v1}, Lr6/a;->e(Lr6/i;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    :goto_0
    invoke-virtual {v0}, Lr6/a;->d()V

    :cond_1
    iget-object p0, p0, Lcom/google/android/material/chip/Chip;->o:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    if-eqz p0, :cond_2

    invoke-interface {p0, p1, p2}, Landroid/widget/CompoundButton$OnCheckedChangeListener;->onCheckedChanged(Landroid/widget/CompoundButton;Z)V

    :cond_2
    return-void

    :pswitch_2
    check-cast p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    sget p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->p:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->b(Z)V

    return-void

    :goto_1
    check-cast p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->h:Lxk/c;

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    iput-boolean p2, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->m:Z

    if-eqz p2, :cond_3

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->n:Landroid/widget/Switch;

    const p2, 0x7f1300e1

    invoke-virtual {p0, p2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_3
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->n:Landroid/widget/Switch;

    const p2, 0x7f13039c

    invoke-virtual {p0, p2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->j:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->a()Z

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
