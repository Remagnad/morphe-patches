.class public final synthetic Landroidx/picker/widget/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/picker/widget/f;->e:I

    iput-object p2, p0, Landroidx/picker/widget/f;->h:Ljava/lang/Object;

    iput-object p3, p0, Landroidx/picker/widget/f;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Landroidx/picker/widget/f;->e:I

    const/4 v3, 0x1

    const-string v4, "v"

    const/4 v5, 0x2

    const-string v6, "this$0"

    iget-object v7, v0, Landroidx/picker/widget/f;->i:Ljava/lang/Object;

    iget-object v0, v0, Landroidx/picker/widget/f;->h:Ljava/lang/Object;

    const/4 v8, 0x0

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    check-cast v0, Lof/n2;

    move-object v3, v7

    check-cast v3, Llf/i0;

    invoke-static {v0, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$app"

    invoke-static {v3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getButtonState()I

    move-result v2

    if-ne v2, v5, :cond_0

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x18

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v6}, Lof/n2;->t(Lof/n2;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Ljava/lang/String;ZI)Z

    :cond_0
    return v8

    :pswitch_1
    check-cast v0, Lgf/a0;

    move-object v10, v7

    check-cast v10, Landroid/content/Context;

    invoke-static {v0, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$context"

    invoke-static {v10, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v1, v3, :cond_1

    iget-object v9, v0, Lgf/a0;->e:Lcom/honeyspace/common/log/SALogging;

    const-string v11, "501"

    const-string v12, "5001"

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x38

    const/16 v18, 0x0

    invoke-static/range {v9 .. v18}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_1
    return v8

    :pswitch_2
    check-cast v0, Leb/r2;

    check-cast v7, Lcb/n;

    invoke-static {v0, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$iconItem"

    invoke-static {v7, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getButtonState()I

    move-result v2

    if-ne v2, v5, :cond_2

    iget-object v0, v0, Leb/r2;->m:Lfb/g;

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1, v7}, Lfb/g;->a(Landroid/view/View;Lcb/n;)V

    :cond_2
    return v8

    :pswitch_3
    check-cast v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;

    check-cast v7, Landroid/content/Context;

    sget v1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->C:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "input_method"

    invoke-virtual {v7, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {v1, v0, v8}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_3
    return v8

    :goto_0
    check-cast v0, Ltj/d;

    check-cast v7, Ltj/e;

    iget-object v0, v0, Ltj/d;->k:Landroidx/recyclerview/widget/n0;

    iget-object v1, v0, Landroidx/recyclerview/widget/n0;->m:Landroidx/recyclerview/widget/l0;

    iget-object v2, v0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v2, v7}, Landroidx/recyclerview/widget/l0;->b(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/t2;)I

    move-result v1

    sget-object v4, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v2}, Ly0/l0;->d(Landroid/view/View;)I

    move-result v2

    const v4, 0x303030

    and-int v6, v1, v4

    if-nez v6, :cond_4

    goto :goto_2

    :cond_4
    not-int v9, v6

    and-int/2addr v1, v9

    if-nez v2, :cond_5

    shr-int/lit8 v2, v6, 0x2

    goto :goto_1

    :cond_5
    shr-int/lit8 v2, v6, 0x1

    const v6, -0x303031

    and-int/2addr v6, v2

    or-int/2addr v1, v6

    and-int/2addr v2, v4

    shr-int/2addr v2, v5

    :goto_1
    or-int/2addr v1, v2

    :goto_2
    const/high16 v2, 0xff0000

    and-int/2addr v1, v2

    if-eqz v1, :cond_6

    move v1, v3

    goto :goto_3

    :cond_6
    move v1, v8

    :goto_3
    const-string v2, "ItemTouchHelper"

    if-nez v1, :cond_7

    const-string v1, "Start drag has been called but dragging is not enabled"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, v7, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    iget-object v0, v0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v7}, Landroidx/recyclerview/widget/t2;->getLayoutPosition()I

    move-result v4

    add-int/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v8

    const v3, 0x7f1300bf

    invoke-virtual {v0, v3, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    goto :goto_4

    :cond_7
    iget-object v1, v7, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    iget-object v3, v0, Landroidx/recyclerview/widget/n0;->r:Landroidx/recyclerview/widget/RecyclerView;

    if-eq v1, v3, :cond_8

    const-string v0, "Start drag has been called with a view holder which is not a child of the RecyclerView which is controlled by this ItemTouchHelper."

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    :cond_8
    iget-object v1, v0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->recycle()V

    :cond_9
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    iput-object v1, v0, Landroidx/recyclerview/widget/n0;->t:Landroid/view/VelocityTracker;

    const/4 v1, 0x0

    iput v1, v0, Landroidx/recyclerview/widget/n0;->i:F

    iput v1, v0, Landroidx/recyclerview/widget/n0;->h:F

    invoke-virtual {v0, v7, v5}, Landroidx/recyclerview/widget/n0;->t(Landroidx/recyclerview/widget/t2;I)V

    :goto_4
    return v8

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
