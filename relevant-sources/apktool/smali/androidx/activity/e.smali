.class public final Landroidx/activity/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/activity/e;->e:I

    iput-object p2, p0, Landroidx/activity/e;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Lom/i;
    .locals 4

    iget-object v0, p0, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lf3/u;

    new-instance v1, Lom/i;

    invoke-direct {v1}, Lom/i;-><init>()V

    iget-object v0, v0, Lf3/u;->a:Lf3/d0;

    new-instance v2, Lk3/a;

    const-string v3, "SELECT * FROM room_table_modification_log WHERE invalidated = 1;"

    invoke-direct {v2, v3}, Lk3/a;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lf3/d0;->o(Lk3/h;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v0

    :goto_0
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lom/i;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    invoke-static {v0, v3}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-static {v1}, Ltm/a;->c(Lom/i;)Lom/i;

    invoke-virtual {v1}, Lom/i;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_3

    iget-object v0, p0, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lf3/u;

    iget-object v0, v0, Lf3/u;->h:Lk3/j;

    const-string v2, "Required value was null."

    if-eqz v0, :cond_2

    iget-object p0, p0, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast p0, Lf3/u;

    iget-object p0, p0, Lf3/u;->h:Lk3/j;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lk3/j;->l()I

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_1
    return-object v1

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    invoke-static {v0, p0}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public final run()V
    .locals 18

    move-object/from16 v1, p0

    iget v0, v1, Landroidx/activity/e;->e:I

    const/4 v2, 0x2

    const-wide/16 v3, -0x1

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_12

    :pswitch_0
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lio/branch/search/BranchDeepViewFragment$Modern;

    invoke-virtual {v0}, Landroidx/fragment/app/DialogFragment;->dismiss()V

    return-void

    :pswitch_1
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lio/branch/search/BranchDeepViewFragment$Legacy;

    invoke-virtual {v0}, Landroid/app/DialogFragment;->dismiss()V

    return-void

    :pswitch_2
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lfe/g;

    iget-object v0, v0, Lfe/g;->j:Ljava/lang/Object;

    check-cast v0, Lcom/samsung/android/honeyboard/support/category/RepeatableCategoryImageButton;

    invoke-static {v0, v9}, Lcom/samsung/android/honeyboard/support/category/RepeatableCategoryImageButton;->a(Lcom/samsung/android/honeyboard/support/category/RepeatableCategoryImageButton;Z)V

    return-void

    :pswitch_3
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/setupdesign/view/BottomScrollView;

    sget v1, Lcom/google/android/setupdesign/view/BottomScrollView;->k:I

    invoke-virtual {v0}, Lcom/google/android/setupdesign/view/BottomScrollView;->a()V

    return-void

    :pswitch_4
    new-instance v0, Ly0/e0;

    iget-object v1, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v1, Lk/e;

    iget-object v3, v1, Lk/e;->h:Ljava/lang/Object;

    check-cast v3, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    iget-object v3, v3, Lcom/google/android/material/snackbar/SnackbarContentLayout;->k:Lcom/google/android/material/snackbar/SnackbarContentLayout;

    invoke-direct {v0, v3}, Ly0/e0;-><init>(Landroid/view/View;)V

    iget-object v3, v1, Lk/e;->h:Ljava/lang/Object;

    check-cast v3, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    iget-object v3, v3, Lcom/google/android/material/snackbar/SnackbarContentLayout;->h:Landroid/widget/Button;

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    div-int/2addr v3, v2

    iget-object v2, v1, Lk/e;->h:Ljava/lang/Object;

    check-cast v2, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    iget-object v2, v2, Lcom/google/android/material/snackbar/SnackbarContentLayout;->h:Landroid/widget/Button;

    invoke-static {v3, v3, v3, v3}, Ly0/c0;->a(IIII)Ly0/c0;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ly0/e0;->a(Landroid/view/View;Ly0/c0;)V

    iget-object v1, v1, Lk/e;->h:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    iget-object v1, v1, Lcom/google/android/material/snackbar/SnackbarContentLayout;->k:Lcom/google/android/material/snackbar/SnackbarContentLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setTouchDelegate(Landroid/view/TouchDelegate;)V

    return-void

    :pswitch_5
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v1, v0, v8}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void

    :pswitch_6
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lj6/d;

    iput-boolean v9, v0, Lj6/d;->b:Z

    iget-object v1, v0, Lj6/d;->d:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    iget-object v1, v1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->K:Landroidx/customview/widget/g;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroidx/customview/widget/g;->h()Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, v0, Lj6/d;->a:I

    invoke-virtual {v0, v1}, Lj6/d;->b(I)V

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lj6/d;->d:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    iget v3, v1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->J:I

    if-ne v3, v2, :cond_1

    iget v0, v0, Lj6/d;->a:I

    invoke-virtual {v1, v0}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->E(I)V

    :cond_1
    :goto_0
    return-void

    :pswitch_7
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lc6/g;

    iget-boolean v1, v0, Lc6/g;->f:Z

    if-eqz v1, :cond_2

    iget-object v1, v0, Lc6/g;->a:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    iput-boolean v9, v0, Lc6/g;->f:Z

    :cond_2
    return-void

    :pswitch_8
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lc6/b;

    iget-object v2, v0, Lc6/b;->m:Lc6/d;

    invoke-virtual {v2}, Lc6/g;->b()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, v0, Lc6/b;->l:Lc6/g;

    invoke-virtual {v2}, Lc6/g;->b()Z

    move-result v2

    if-nez v2, :cond_4

    :cond_3
    iget-object v0, v0, Lc6/b;->e:Landroid/app/Activity;

    new-instance v2, Landroidx/activity/e;

    const/16 v3, 0x12

    invoke-direct {v2, v3, v1}, Landroidx/activity/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_4
    return-void

    :pswitch_9
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Landroidx/activity/e;

    iget-object v0, v0, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lc6/b;

    invoke-virtual {v0, v9}, Lc6/b;->h(I)V

    return-void

    :pswitch_a
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, v9}, Landroidx/viewpager/widget/ViewPager;->setScrollState(I)V

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->p()V

    return-void

    :pswitch_b
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lf3/u;

    iget-object v0, v0, Lf3/u;->a:Lf3/d0;

    iget-object v0, v0, Lf3/d0;->i:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    move-result-object v2

    const-string v0, "readWriteLock.readLock()"

    invoke-static {v2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_0
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lf3/u;

    invoke-virtual {v0}, Lf3/u;->b()Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_1

    :cond_5
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lf3/u;

    iget-object v0, v0, Lf3/u;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v8, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_1

    :cond_6
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lf3/u;

    iget-object v0, v0, Lf3/u;->a:Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->k()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_7

    :goto_1
    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lf3/u;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto/16 :goto_4

    :cond_7
    :try_start_1
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lf3/u;

    iget-object v0, v0, Lf3/u;->a:Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->h()Lk3/f;

    move-result-object v0

    invoke-interface {v0}, Lk3/f;->getWritableDatabase()Lk3/b;

    move-result-object v3

    invoke-interface {v3}, Lk3/b;->z()V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual/range {p0 .. p0}, Landroidx/activity/e;->a()Lom/i;

    move-result-object v0

    invoke-interface {v3}, Lk3/b;->y()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-interface {v3}, Lk3/b;->H()V

    goto :goto_2

    :catchall_0
    move-exception v0

    invoke-interface {v3}, Lk3/b;->H()V

    throw v0
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    goto :goto_5

    :catch_0
    move-exception v0

    :try_start_4
    const-string v3, "ROOM"

    const-string v4, "Cannot run invalidation tracker. Is the db closed?"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sget-object v0, Lnm/q;->e:Lnm/q;

    goto :goto_2

    :catch_1
    move-exception v0

    const-string v3, "ROOM"

    const-string v4, "Cannot run invalidation tracker. Is the db closed?"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sget-object v0, Lnm/q;->e:Lnm/q;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_2
    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    iget-object v2, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v2, Lf3/u;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v8

    if-eqz v2, :cond_9

    iget-object v1, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v1, Lf3/u;

    iget-object v2, v1, Lf3/u;->j:Lm/g;

    monitor-enter v2

    :try_start_5
    iget-object v1, v1, Lf3/u;->j:Lm/g;

    invoke-virtual {v1}, Lm/g;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    move-object v3, v1

    check-cast v3, Lm/e;

    invoke-virtual {v3}, Lm/e;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-virtual {v3}, Lm/e;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf3/t;

    invoke-virtual {v3, v0}, Lf3/t;->a(Ljava/util/Set;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_3

    :cond_8
    monitor-exit v2

    goto :goto_4

    :catchall_2
    move-exception v0

    monitor-exit v2

    throw v0

    :cond_9
    :goto_4
    return-void

    :goto_5
    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    iget-object v1, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v1, Lf3/u;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    throw v0

    :pswitch_c
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Landroidx/preference/b;

    invoke-virtual {v0}, Landroidx/preference/b;->g()V

    return-void

    :pswitch_d
    monitor-enter p0

    :try_start_6
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Landroidx/preference/PreferenceGroup;

    iget-object v0, v0, Landroidx/preference/PreferenceGroup;->d0:Landroidx/collection/k;

    invoke-virtual {v0}, Landroidx/collection/k;->clear()V

    monitor-exit p0

    return-void

    :catchall_3
    move-exception v0

    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    throw v0

    :pswitch_e
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Landroidx/preference/PreferenceFragmentCompat;

    iget-object v0, v0, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v0}, Landroid/view/ViewGroup;->focusableViewAvailable(Landroid/view/View;)V

    return-void

    :pswitch_f
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Landroidx/preference/PreferenceFragment;

    iget-object v0, v0, Landroidx/preference/PreferenceFragment;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v0}, Landroid/view/ViewGroup;->focusableViewAvailable(Landroid/view/View;)V

    return-void

    :pswitch_10
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Landroidx/preference/EditTextPreferenceDialogFragmentCompat;

    invoke-virtual {v0}, Landroidx/preference/EditTextPreferenceDialogFragmentCompat;->p()V

    return-void

    :pswitch_11
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    invoke-static {v0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    throw v7

    :pswitch_12
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Landroidx/customview/widget/g;

    invoke-virtual {v0, v9}, Landroidx/customview/widget/g;->r(I)V

    return-void

    :pswitch_13
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lc1/g;

    iget-boolean v2, v0, Lc1/g;->u:Z

    if-nez v2, :cond_a

    goto/16 :goto_8

    :cond_a
    iget-boolean v2, v0, Lc1/g;->s:Z

    if-eqz v2, :cond_b

    iput-boolean v9, v0, Lc1/g;->s:Z

    iget-object v2, v0, Lc1/g;->e:Lc1/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v10

    iput-wide v10, v2, Lc1/a;->e:J

    iput-wide v3, v2, Lc1/a;->g:J

    iput-wide v10, v2, Lc1/a;->f:J

    const/high16 v3, 0x3f000000    # 0.5f

    iput v3, v2, Lc1/a;->h:F

    :cond_b
    iget-object v2, v0, Lc1/g;->e:Lc1/a;

    iget-wide v3, v2, Lc1/a;->g:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_c

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v3

    iget-wide v10, v2, Lc1/a;->g:J

    iget v7, v2, Lc1/a;->i:I

    int-to-long v12, v7

    add-long/2addr v10, v12

    cmp-long v3, v3, v10

    if-lez v3, :cond_c

    goto :goto_6

    :cond_c
    move v8, v9

    :goto_6
    if-nez v8, :cond_10

    invoke-virtual {v0}, Lc1/g;->f()Z

    move-result v3

    if-nez v3, :cond_d

    goto :goto_7

    :cond_d
    iget-boolean v3, v0, Lc1/g;->t:Z

    if-eqz v3, :cond_e

    iput-boolean v9, v0, Lc1/g;->t:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    const/4 v14, 0x3

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-wide v10, v12

    invoke-static/range {v10 .. v17}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v3

    iget-object v4, v0, Lc1/g;->i:Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v3}, Landroid/view/MotionEvent;->recycle()V

    :cond_e
    iget-wide v3, v2, Lc1/a;->f:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_f

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lc1/a;->a(J)F

    move-result v5

    const/high16 v6, -0x3f800000    # -4.0f

    mul-float/2addr v6, v5

    mul-float/2addr v6, v5

    const/high16 v7, 0x40800000    # 4.0f

    mul-float/2addr v5, v7

    add-float/2addr v5, v6

    iget-wide v6, v2, Lc1/a;->f:J

    sub-long v6, v3, v6

    iput-wide v3, v2, Lc1/a;->f:J

    long-to-float v3, v6

    mul-float/2addr v3, v5

    iget v2, v2, Lc1/a;->d:F

    mul-float/2addr v3, v2

    float-to-int v2, v3

    iget-object v3, v0, Lc1/g;->w:Landroid/widget/ListView;

    invoke-static {v3, v2}, Lc1/h;->b(Landroid/widget/ListView;I)V

    iget-object v0, v0, Lc1/g;->i:Landroid/view/View;

    sget-object v2, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0, v1}, Ly0/k0;->m(Landroid/view/View;Ljava/lang/Runnable;)V

    goto :goto_8

    :cond_f
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Cannot compute scroll delta before calling start()"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_10
    :goto_7
    iput-boolean v9, v0, Lc1/g;->u:Z

    :goto_8
    return-void

    :pswitch_14
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/u4;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :pswitch_15
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v0, :cond_11

    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->z:Landroidx/appcompat/widget/n;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroidx/appcompat/widget/n;->l()Z

    :cond_11
    return-void

    :pswitch_16
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/q3;

    iget-object v0, v0, Landroidx/appcompat/widget/q3;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/SeslProgressBar;

    if-nez v0, :cond_12

    goto :goto_9

    :cond_12
    iget-object v0, v0, Landroidx/appcompat/widget/SeslProgressBar;->I:Landroid/graphics/drawable/Drawable;

    check-cast v0, Landroid/graphics/drawable/AnimatedVectorDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimatedVectorDrawable;->start()V

    :goto_9
    return-void

    :pswitch_17
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/l1;

    iput-object v7, v0, Landroidx/appcompat/widget/l1;->r:Landroidx/activity/e;

    invoke-virtual {v0}, Landroidx/appcompat/widget/l1;->drawableStateChanged()V

    return-void

    :pswitch_18
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lg/d;

    invoke-virtual {v0, v8}, Lg/d;->a(Z)V

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void

    :pswitch_19
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lf/x0;

    iget-object v1, v0, Lf/x0;->b:Landroid/view/Window$Callback;

    invoke-virtual {v0}, Lf/x0;->y()Landroid/view/Menu;

    move-result-object v0

    instance-of v2, v0, Lk/l;

    if-eqz v2, :cond_13

    move-object v2, v0

    check-cast v2, Lk/l;

    goto :goto_a

    :cond_13
    move-object v2, v7

    :goto_a
    if-eqz v2, :cond_14

    invoke-virtual {v2}, Lk/l;->w()V

    :cond_14
    :try_start_7
    invoke-interface {v0}, Landroid/view/Menu;->clear()V

    invoke-interface {v1, v9, v0}, Landroid/view/Window$Callback;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    move-result v3

    if-eqz v3, :cond_15

    invoke-interface {v1, v9, v7, v0}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result v1

    if-nez v1, :cond_16

    :cond_15
    invoke-interface {v0}, Landroid/view/Menu;->clear()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :cond_16
    if-eqz v2, :cond_17

    invoke-virtual {v2}, Lk/l;->v()V

    :cond_17
    return-void

    :catchall_4
    move-exception v0

    if-eqz v2, :cond_18

    invoke-virtual {v2}, Lk/l;->v()V

    :cond_18
    throw v0

    :pswitch_1a
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lf/g;

    iget-object v1, v0, Lf/g;->i:Ljava/lang/Object;

    check-cast v1, Lf/n;

    iget-object v1, v1, Lf/n;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    iget-object v2, v0, Lf/g;->i:Ljava/lang/Object;

    check-cast v2, Lf/n;

    iget v3, v2, Lf/n;->K:I

    if-eq v1, v3, :cond_24

    iget-object v1, v2, Lf/n;->c:Landroid/view/Window;

    const v3, 0x7f0a03d1

    invoke-virtual {v1, v3}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v3, 0x7f0a0609

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const v4, 0x7f0a045a

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    const v5, 0x7f0a0610

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    const v6, 0x7f0a00f4

    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    const v7, 0x7f0a017f

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    const v10, 0x7f0a015c

    invoke-virtual {v1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    const/16 v11, 0x8

    if-eqz v7, :cond_19

    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-eq v7, v11, :cond_19

    move v7, v8

    goto :goto_b

    :cond_19
    move v7, v9

    :goto_b
    if-eqz v5, :cond_1a

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-eq v5, v11, :cond_1a

    move v5, v8

    goto :goto_c

    :cond_1a
    move v5, v9

    :goto_c
    if-eqz v10, :cond_1b

    invoke-virtual {v10}, Landroid/view/View;->getVisibility()I

    move-result v10

    if-eq v10, v11, :cond_1b

    move v10, v8

    goto :goto_d

    :cond_1b
    move v10, v9

    :goto_d
    iget-object v12, v2, Lf/n;->C:Landroid/view/View;

    if-eqz v12, :cond_1c

    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v12

    if-eq v12, v11, :cond_1c

    goto :goto_e

    :cond_1c
    move v8, v9

    :goto_e
    iget-object v2, v2, Lf/n;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz v7, :cond_1d

    if-nez v5, :cond_1d

    if-eqz v10, :cond_1e

    :cond_1d
    if-eqz v8, :cond_1f

    :cond_1e
    invoke-virtual {v1, v9, v9, v9, v9}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_f

    :cond_1f
    const v8, 0x7f07082e

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    invoke-virtual {v1, v9, v8, v9, v9}, Landroid/view/View;->setPadding(IIII)V

    :goto_f
    if-eqz v3, :cond_21

    const v1, 0x7f07082a

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    if-eqz v7, :cond_20

    if-eqz v5, :cond_20

    if-nez v10, :cond_20

    invoke-virtual {v3, v1, v9, v1, v9}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_10

    :cond_20
    const v5, 0x7f07082d

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    invoke-virtual {v3, v1, v9, v1, v5}, Landroid/view/View;->setPadding(IIII)V

    :cond_21
    :goto_10
    if-eqz v4, :cond_22

    const v1, 0x7f07080f

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    const v3, 0x7f07080e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const v5, 0x7f07080a

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    invoke-virtual {v4, v1, v9, v3, v5}, Landroid/view/View;->setPadding(IIII)V

    :cond_22
    if-eqz v6, :cond_23

    const v1, 0x7f070813

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    const v3, 0x7f070812

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v6, v1, v9, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    :cond_23
    iget-object v1, v0, Lf/g;->h:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->requestLayout()V

    :cond_24
    iget-object v0, v0, Lf/g;->i:Ljava/lang/Object;

    check-cast v0, Lf/n;

    iget-object v1, v0, Lf/n;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    iput v1, v0, Lf/n;->K:I

    return-void

    :pswitch_1b
    :try_start_8
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Landroidx/activity/i;

    invoke-static {v0}, Landroidx/activity/i;->access$001(Landroidx/activity/i;)V
    :try_end_8
    .catch Ljava/lang/IllegalStateException; {:try_start_8 .. :try_end_8} :catch_2

    goto :goto_11

    :catch_2
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Can not perform this action after onSaveInstanceState"

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_25

    :goto_11
    return-void

    :cond_25
    throw v0

    :goto_12
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lnn/h;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    monitor-enter v2

    :try_start_9
    iget-object v0, v2, Lnn/h;->d:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/high16 v12, -0x8000000000000000L

    move-object v14, v7

    move v8, v9

    move v15, v8

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v7, v16

    check-cast v7, Lqn/b;

    invoke-virtual {v2, v7, v10, v11}, Lnn/h;->a(Lqn/b;J)I

    move-result v16

    if-lez v16, :cond_26

    add-int/lit8 v15, v15, 0x1

    goto :goto_14

    :cond_26
    add-int/lit8 v8, v8, 0x1

    iget-wide v5, v7, Lqn/b;->o:J

    sub-long v5, v10, v5

    cmp-long v16, v5, v12

    if-lez v16, :cond_27

    move-wide v12, v5

    move-object v14, v7

    :cond_27
    :goto_14
    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    goto :goto_13

    :cond_28
    iget-wide v5, v2, Lnn/h;->b:J

    cmp-long v0, v12, v5

    if-gez v0, :cond_2c

    iget v0, v2, Lnn/h;->a:I

    if-le v8, v0, :cond_29

    goto :goto_15

    :cond_29
    if-lez v8, :cond_2a

    sub-long/2addr v5, v12

    monitor-exit v2

    goto :goto_16

    :cond_2a
    if-lez v15, :cond_2b

    monitor-exit v2

    goto :goto_16

    :cond_2b
    iput-boolean v9, v2, Lnn/h;->f:Z

    monitor-exit v2

    move-wide v5, v3

    goto :goto_16

    :cond_2c
    :goto_15
    iget-object v0, v2, Lnn/h;->d:Ljava/util/ArrayDeque;

    invoke-virtual {v0, v14}, Ljava/util/ArrayDeque;->remove(Ljava/lang/Object;)Z

    monitor-exit v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    iget-object v0, v14, Lqn/b;->e:Ljava/net/Socket;

    invoke-static {v0}, Lon/c;->e(Ljava/net/Socket;)V

    const-wide/16 v5, 0x0

    :goto_16
    cmp-long v0, v5, v3

    if-nez v0, :cond_2d

    return-void

    :cond_2d
    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-lez v0, :cond_2e

    const-wide/32 v10, 0xf4240

    div-long v12, v5, v10

    mul-long/2addr v10, v12

    sub-long/2addr v5, v10

    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lnn/h;

    monitor-enter v2

    :try_start_a
    iget-object v0, v1, Landroidx/activity/e;->h:Ljava/lang/Object;

    check-cast v0, Lnn/h;

    long-to-int v5, v5

    invoke-virtual {v0, v12, v13, v5}, Ljava/lang/Object;->wait(JI)V
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_a} :catch_3
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_17

    :catchall_5
    move-exception v0

    goto :goto_18

    :catch_3
    :goto_17
    :try_start_b
    monitor-exit v2

    goto :goto_19

    :goto_18
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    throw v0

    :cond_2e
    :goto_19
    move-wide v5, v7

    const/4 v7, 0x0

    goto/16 :goto_12

    :catchall_6
    move-exception v0

    :try_start_c
    monitor-exit v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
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
