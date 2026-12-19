.class public final Llc/d;
.super Llc/c;
.source "SourceFile"

# interfaces
.implements Lnc/b;
.implements Lnc/a;


# static fields
.field public static final o:Landroid/util/SparseIntArray;


# instance fields
.field public final l:Lnc/c;

.field public final m:Lcom/google/android/material/datepicker/s;

.field public n:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Llc/d;->o:Landroid/util/SparseIntArray;

    const v1, 0x7f0a008f

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 11

    sget-object v0, Llc/d;->o:Landroid/util/SparseIntArray;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v3, v0, v1

    move-object v7, v3

    check-cast v7, Landroid/widget/EditText;

    const/4 v3, 0x4

    aget-object v3, v0, v3

    check-cast v3, Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    aget-object v3, v0, v3

    move-object v8, v3

    check-cast v8, Landroid/widget/LinearLayout;

    const/4 v3, 0x3

    aget-object v4, v0, v3

    move-object v9, v4

    check-cast v9, Landroid/widget/ImageButton;

    const/4 v4, 0x1

    aget-object v0, v0, v4

    move-object v10, v0

    check-cast v10, Landroid/widget/RelativeLayout;

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v4 .. v10}, Llc/c;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/RelativeLayout;)V

    const-wide/16 v4, -0x1

    iput-wide v4, p0, Llc/d;->n:J

    iget-object p1, p0, Llc/c;->e:Landroid/widget/EditText;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Llc/c;->h:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Llc/c;->i:Landroid/widget/ImageButton;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Llc/c;->j:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    new-instance p1, Lnc/c;

    invoke-direct {p1, p0}, Lnc/c;-><init>(Lnc/b;)V

    iput-object p1, p0, Llc/d;->l:Lnc/c;

    new-instance p1, Lcom/google/android/material/datepicker/s;

    invoke-direct {p1, v1, v3, p0}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object p1, p0, Llc/d;->m:Lcom/google/android/material/datepicker/s;

    invoke-virtual {p0}, Llc/d;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;)V
    .locals 4

    iput-object p1, p0, Llc/c;->k:Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Llc/d;->n:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Llc/d;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x43

    invoke-virtual {p0, p1}, Landroidx/databinding/BaseObservable;->notifyPropertyChanged(I)V

    invoke-super {p0}, Landroidx/databinding/ViewDataBinding;->requestRebind()V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final executeBindings()V
    .locals 15

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Llc/d;->n:J

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Llc/d;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v4, p0, Llc/c;->k:Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;

    const-wide/16 v5, 0x7

    and-long v7, v0, v5

    cmp-long v7, v7, v2

    const-wide/16 v8, 0x6

    const/4 v10, 0x0

    const/4 v11, 0x0

    if-eqz v7, :cond_8

    and-long v12, v0, v8

    cmp-long v12, v12, v2

    if-eqz v12, :cond_2

    if-eqz v4, :cond_0

    iget-object v12, v4, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;->r:Landroidx/recyclerview/widget/t;

    goto :goto_0

    :cond_0
    move-object v12, v11

    :goto_0
    if-eqz v12, :cond_1

    iget-object v12, v12, Landroidx/recyclerview/widget/t;->g:Ljava/lang/Object;

    check-cast v12, Lmc/b;

    goto :goto_1

    :cond_1
    move-object v12, v11

    :goto_1
    if-eqz v12, :cond_2

    check-cast v12, Lmc/a;

    iget v12, v12, Lmc/a;->h:I

    goto :goto_2

    :cond_2
    move v12, v10

    :goto_2
    if-eqz v4, :cond_3

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_3

    :cond_3
    move-object v4, v11

    :goto_3
    invoke-static {p0, v10, v4}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v4, :cond_4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_4

    :cond_4
    move-object v4, v11

    :goto_4
    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    goto :goto_5

    :cond_5
    move v4, v10

    :goto_5
    if-eqz v7, :cond_7

    if-eqz v4, :cond_6

    const-wide/16 v13, 0x10

    goto :goto_6

    :cond_6
    const-wide/16 v13, 0x8

    :goto_6
    or-long/2addr v0, v13

    :cond_7
    if-eqz v4, :cond_9

    const/16 v10, 0x8

    goto :goto_7

    :cond_8
    move v12, v10

    :cond_9
    :goto_7
    const-wide/16 v13, 0x4

    and-long/2addr v13, v0

    cmp-long v4, v13, v2

    if-eqz v4, :cond_a

    iget-object v4, p0, Llc/c;->e:Landroid/widget/EditText;

    iget-object v7, p0, Llc/d;->l:Lnc/c;

    invoke-static {v4, v11, v7, v11, v11}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setTextWatcher(Landroid/widget/TextView;Landroidx/databinding/adapters/TextViewBindingAdapter$BeforeTextChanged;Landroidx/databinding/adapters/TextViewBindingAdapter$OnTextChanged;Landroidx/databinding/adapters/TextViewBindingAdapter$AfterTextChanged;Landroidx/databinding/InverseBindingListener;)V

    iget-object v4, p0, Llc/c;->i:Landroid/widget/ImageButton;

    iget-object v7, p0, Llc/d;->m:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v4, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_a
    and-long v4, v0, v5

    cmp-long v4, v4, v2

    if-eqz v4, :cond_b

    iget-object v4, p0, Llc/c;->i:Landroid/widget/ImageButton;

    invoke-virtual {v4, v10}, Landroid/view/View;->setVisibility(I)V

    :cond_b
    and-long/2addr v0, v8

    cmp-long v0, v0, v2

    if-eqz v0, :cond_d

    iget-object p0, p0, Llc/c;->j:Landroid/widget/RelativeLayout;

    const-string v0, "view"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_c

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iput v12, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v12, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_8

    :cond_c
    new-instance p0, Ljava/lang/NullPointerException;

    const-string v0, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams"

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_d
    :goto_8
    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final hasPendingBindings()Z
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Llc/d;->n:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :cond_0
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public final invalidateAll()V
    .locals 2

    monitor-enter p0

    const-wide/16 v0, 0x4

    :try_start_0
    iput-wide v0, p0, Llc/d;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->requestRebind()V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final onFieldChange(ILjava/lang/Object;I)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    return v0

    :cond_0
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Llc/d;->n:J

    const-wide/16 v0, 0x1

    or-long/2addr p1, v0

    iput-wide p1, p0, Llc/d;->n:J

    monitor-exit p0

    const/4 v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    :goto_0
    return v0
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x43

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;

    invoke-virtual {p0, p2}, Llc/d;->c(Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
