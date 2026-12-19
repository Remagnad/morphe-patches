.class public final Landroidx/appcompat/widget/s2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/view/KeyEvent$Callback;


# direct methods
.method public synthetic constructor <init>(Landroid/view/KeyEvent$Callback;I)V
    .locals 0

    iput p2, p0, Landroidx/appcompat/widget/s2;->e:I

    iput-object p1, p0, Landroidx/appcompat/widget/s2;->h:Landroid/view/KeyEvent$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 7

    iget p1, p0, Landroidx/appcompat/widget/s2;->e:I

    iget-object p0, p0, Landroidx/appcompat/widget/s2;->h:Landroid/view/KeyEvent$Callback;

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_6

    :pswitch_0
    check-cast p0, La7/q;

    const/4 p1, 0x0

    if-gez p3, :cond_1

    iget-object v0, p0, La7/q;->j:Landroidx/appcompat/widget/y1;

    invoke-virtual {v0}, Landroidx/appcompat/widget/y1;->a()Z

    move-result v1

    if-nez v1, :cond_0

    move-object v0, p1

    goto :goto_0

    :cond_0
    iget-object v0, v0, Landroidx/appcompat/widget/y1;->i:Landroidx/appcompat/widget/l1;

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/widget/AutoCompleteTextView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    invoke-interface {v0, p3}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {p0, v0}, La7/q;->a(La7/q;Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/widget/AutoCompleteTextView;->getOnItemClickListener()Landroid/widget/AdapterView$OnItemClickListener;

    move-result-object v1

    iget-object p0, p0, La7/q;->j:Landroidx/appcompat/widget/y1;

    if-eqz v1, :cond_7

    if-eqz p2, :cond_3

    if-gez p3, :cond_2

    goto :goto_2

    :cond_2
    :goto_1
    move-object v3, p2

    move v4, p3

    move-wide v5, p4

    goto :goto_5

    :cond_3
    :goto_2
    invoke-virtual {p0}, Landroidx/appcompat/widget/y1;->a()Z

    move-result p2

    if-nez p2, :cond_4

    goto :goto_3

    :cond_4
    iget-object p1, p0, Landroidx/appcompat/widget/y1;->i:Landroidx/appcompat/widget/l1;

    invoke-virtual {p1}, Landroid/widget/AdapterView;->getSelectedView()Landroid/view/View;

    move-result-object p1

    :goto_3
    move-object p2, p1

    invoke-virtual {p0}, Landroidx/appcompat/widget/y1;->a()Z

    move-result p1

    if-nez p1, :cond_5

    const/4 p1, -0x1

    goto :goto_4

    :cond_5
    iget-object p1, p0, Landroidx/appcompat/widget/y1;->i:Landroidx/appcompat/widget/l1;

    invoke-virtual {p1}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result p1

    :goto_4
    move p3, p1

    invoke-virtual {p0}, Landroidx/appcompat/widget/y1;->a()Z

    move-result p1

    if-nez p1, :cond_6

    const-wide/high16 p4, -0x8000000000000000L

    goto :goto_1

    :cond_6
    iget-object p1, p0, Landroidx/appcompat/widget/y1;->i:Landroidx/appcompat/widget/l1;

    invoke-virtual {p1}, Landroid/widget/AdapterView;->getSelectedItemId()J

    move-result-wide p4

    goto :goto_1

    :goto_5
    iget-object v2, p0, Landroidx/appcompat/widget/y1;->i:Landroidx/appcompat/widget/l1;

    invoke-interface/range {v1 .. v6}, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    :cond_7
    invoke-virtual {p0}, Landroidx/appcompat/widget/y1;->dismiss()V

    return-void

    :pswitch_1
    check-cast p0, Landroidx/appcompat/widget/SearchView;

    invoke-virtual {p0, p3}, Landroidx/appcompat/widget/SearchView;->o(I)V

    return-void

    :goto_6
    check-cast p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;

    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->m:Z

    if-nez p1, :cond_8

    goto/16 :goto_8

    :cond_8
    const p1, 0x7f0a0295

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lxk/d;

    iget-object p2, p2, Lxk/d;->c:Lxk/b;

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->h:Lxk/c;

    invoke-virtual {p3}, Lxk/c;->a()I

    move-result p3

    const/4 p4, 0x1

    if-gt p3, p4, :cond_9

    iget-boolean p3, p2, Lxk/b;->j:Z

    if-eqz p3, :cond_9

    const-string p0, "Edge.EdgePanelRoutineSetting"

    const-string p1, "setEdgePanelChecked : checked count is 1 or less"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    :cond_9
    iget-boolean p3, p2, Lxk/b;->j:Z

    const/4 p5, 0x0

    if-eqz p3, :cond_a

    invoke-virtual {p1, p5}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iput-boolean p5, p2, Lxk/b;->j:Z

    goto :goto_7

    :cond_a
    invoke-virtual {p1, p4}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iput-boolean p4, p2, Lxk/b;->j:Z

    :goto_7
    iget-boolean p3, p2, Lxk/b;->j:Z

    if-eqz p3, :cond_c

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->h:Lxk/c;

    invoke-virtual {p3}, Lxk/c;->a()I

    move-result p3

    const/16 v0, 0xa

    if-le p3, v0, :cond_c

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    new-array p4, p4, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p4, p5

    const v1, 0x7f110006

    invoke-virtual {p3, v1, v0, p4}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    iget-object p4, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->k:Landroid/widget/Toast;

    if-eqz p4, :cond_b

    invoke-virtual {p4}, Landroid/widget/Toast;->cancel()V

    :cond_b
    invoke-static {p0, p3, p5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p3

    iput-object p3, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->k:Landroid/widget/Toast;

    invoke-virtual {p3}, Landroid/widget/Toast;->show()V

    invoke-virtual {p1, p5}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iput-boolean p5, p2, Lxk/b;->j:Z

    :cond_c
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->j:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->a()Z

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/routine/EdgePanelRoutineSetting;->h:Lxk/c;

    invoke-virtual {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :goto_8
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
