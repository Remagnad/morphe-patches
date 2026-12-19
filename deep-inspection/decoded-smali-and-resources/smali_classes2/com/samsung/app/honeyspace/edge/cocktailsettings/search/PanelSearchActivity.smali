.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;
.super Landroidx/appcompat/app/a;
.source "SourceFile"


# static fields
.field public static final L:Z


# instance fields
.field public final A:Ljava/util/ArrayList;

.field public B:Landroid/widget/TextView;

.field public C:Landroid/widget/TextView;

.field public D:Landroid/widget/ProgressBar;

.field public E:Landroid/widget/ProgressBar;

.field public F:Ljava/lang/String;

.field public final G:Landroid/os/Handler;

.field public H:Lsj/q;

.field public I:Lsj/q;

.field public final J:Lsj/m;

.field public final K:Lsj/p;

.field public e:I

.field public h:Landroid/view/ViewGroup;

.field public i:Landroidx/appcompat/widget/SearchView;

.field public j:Landroid/widget/EditText;

.field public k:Landroid/widget/Toast;

.field public l:Ltk/h;

.field public m:Landroidx/recyclerview/widget/RecyclerView;

.field public n:Lsj/b;

.field public o:Landroidx/recyclerview/widget/RecyclerView;

.field public p:Lsj/l;

.field public q:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;

.field public r:Landroid/widget/RelativeLayout;

.field public s:Landroid/widget/RelativeLayout;

.field public t:Landroid/view/ViewGroup;

.field public u:Landroid/view/ViewGroup;

.field public v:Landroid/view/ViewGroup;

.field public w:Landroid/widget/Button;

.field public x:Lf/l;

.field public y:Z

.field public final z:Ljava/util/ArrayList;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lhi/a;->P0()Z

    move-result v0

    sput-boolean v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->L:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroidx/appcompat/app/a;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->e:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->j:Landroid/widget/EditText;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->z:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->A:Ljava/util/ArrayList;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->G:Landroid/os/Handler;

    new-instance v0, Lsj/m;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lsj/m;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;I)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->J:Lsj/m;

    new-instance v0, Lsj/p;

    invoke-direct {v0, p0}, Lsj/p;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->K:Lsj/p;

    return-void
.end method

.method public static h(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;Landroid/view/View;)V
    .locals 2

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->semIsInputMethodShown()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroidx/activity/i;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method


# virtual methods
.method public final finish()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->finish()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Landroid/app/Activity;->overridePendingTransition(II)V

    return-void
.end method

.method public final i()I
    .locals 2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->z:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lyj/b;

    iget-boolean v1, v1, Lyj/b;->q:Z

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public final j(Lsj/f;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "requestAddHistoryItem: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.PanelSearchActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->G:Landroid/os/Handler;

    new-instance v1, Landroid/support/v4/media/j;

    const/16 v2, 0x9

    invoke-direct {v1, v2, p0, p1}, Landroid/support/v4/media/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final k()V
    .locals 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lsj/e;->a:Landroid/net/Uri;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_2

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_0
    const-string v2, "word"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    new-instance v3, Lsj/f;

    invoke-direct {v3, v2}, Lsj/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_0

    goto :goto_1

    :catchall_0
    move-exception v2

    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_3
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v2

    :cond_2
    :goto_1
    if-eqz v1, :cond_3

    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_2

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    :goto_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->A:Ljava/util/ArrayList;

    if-eqz v1, :cond_4

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    :cond_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    :cond_5
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->q:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/16 v1, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->i:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->h:Landroid/widget/ScrollView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    :cond_6
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->i:Landroid/view/ViewGroup;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->h:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_3
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->j:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->j:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0, v3, v3}, Landroid/widget/HorizontalScrollView;->scrollTo(II)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lsj/f;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const v4, 0x7f0d0156

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->j:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {v2, v4, v5, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/google/android/material/chip/Chip;

    iget-object v4, v1, Lsj/f;->a:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v3}, Lcom/google/android/material/chip/Chip;->setChipIconVisible(Z)V

    new-instance v4, Lsj/g;

    invoke-direct {v4, p0, v1, v3}, Lsj/g;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;Lsj/f;I)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Lsj/g;

    const/4 v5, 0x1

    invoke-direct {v4, p0, v1, v5}, Lsj/g;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;Lsj/f;I)V

    invoke-virtual {v2, v4}, Lcom/google/android/material/chip/Chip;->setOnCloseIconClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->j:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_4

    :cond_7
    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/d0;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    if-eqz p3, :cond_0

    const-string p1, "query"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->i:Landroidx/appcompat/widget/SearchView;

    invoke-virtual {p0, p1, p2}, Landroidx/appcompat/widget/SearchView;->u(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/appcompat/app/a;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->h:Landroid/view/ViewGroup;

    invoke-static {p0, p1}, Lhi/a;->j1(Landroid/content/Context;Landroid/view/ViewGroup;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p0, p1}, Lhi/a;->f(Landroid/content/Context;Landroid/view/Window;)V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 8

    invoke-super {p0, p1}, Landroidx/fragment/app/d0;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Landroid/app/Activity;->overridePendingTransition(II)V

    const v1, 0x7f0d01cb

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/a;->setContentView(I)V

    new-instance v1, Landroid/view/animation/AlphaAnimation;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 v2, 0x96

    invoke-virtual {v1, v2, v3}, Landroid/view/animation/Animation;->setStartOffset(J)V

    const-wide/16 v2, 0x168

    invoke-virtual {v1, v2, v3}, Landroid/view/animation/Animation;->setDuration(J)V

    const v2, 0x7f0a043d

    invoke-virtual {p0, v2}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->h:Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    new-instance v1, Lsj/b;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lsj/b;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->n:Lsj/b;

    const v1, 0x7f0a0478

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->t:Landroid/view/ViewGroup;

    const v1, 0x7f0a0228

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->m:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>()V

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->l1(I)V

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->m:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->m:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->n:Lsj/b;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->m:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->m:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v1, v2}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RoundedCornerRelativeLayout;->a(Landroid/content/Context;Landroid/view/View;)V

    new-instance v1, Lsj/l;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lsj/l;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->p:Lsj/l;

    new-instance v2, Ln0/f;

    const/16 v3, 0x10

    invoke-direct {v2, v3, p0}, Ln0/f;-><init>(ILjava/lang/Object;)V

    iput-object v2, v1, Lsj/l;->l:Ln0/f;

    const v1, 0x7f0a02ab

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->o:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>()V

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->l1(I)V

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->o:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->o:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->p:Lsj/l;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->o:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setFocusable(Z)V

    new-instance v1, Ltk/h;

    invoke-direct {v1, p0}, Ltk/h;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->l:Ltk/h;

    iget-object v2, v1, Ltk/h;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    invoke-virtual {v2, p0}, Lcom/honeyspace/common/stub/SamsungAccountManager;->bindService(Landroid/content/Context;)V

    iget-object v1, v1, Ltk/h;->d:Lcom/honeyspace/common/stub/ExtukManager;

    invoke-virtual {v1, p0}, Lcom/honeyspace/common/stub/ExtukManager;->bindService(Landroid/content/Context;)V

    const v1, 0x7f0a063b

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->w:Landroid/widget/Button;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f1300fb

    invoke-virtual {p0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "com.sec.android.app.samsungapps"

    invoke-static {v4, v6, v5}, Ltm/a;->y(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    const v4, 0x7f1303fb

    invoke-virtual {p0, v4, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0a02a9

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->u:Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->u:Landroid/view/ViewGroup;

    invoke-static {v1, v3}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RoundedCornerRelativeLayout;->a(Landroid/content/Context;Landroid/view/View;)V

    const v1, 0x7f0a0226

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->v:Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->v:Landroid/view/ViewGroup;

    invoke-static {v1, v3}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RoundedCornerRelativeLayout;->a(Landroid/content/Context;Landroid/view/View;)V

    const v1, 0x7f0a056a

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->r:Landroid/widget/RelativeLayout;

    const v3, 0x7f0a056f

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v4, 0x7f130126

    invoke-virtual {p0, v4}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f130106

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->r:Landroid/widget/RelativeLayout;

    const v4, 0x7f0a0570

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->D:Landroid/widget/ProgressBar;

    const v1, 0x7f0a0569

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->s:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v3, 0x7f130068

    invoke-virtual {p0, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->s:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->E:Landroid/widget/ProgressBar;

    const v1, 0x7f0a02aa

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->B:Landroid/widget/TextView;

    const v1, 0x7f0a0227

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->C:Landroid/widget/TextView;

    new-instance v1, Lf/l;

    invoke-direct {v1, p0}, Lf/l;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->x:Lf/l;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lzn/a;->I(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->y:Z

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->w:Landroid/widget/Button;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->J:Lsj/m;

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryProvider;->i:Landroid/net/Uri;

    const-string v4, "initialize"

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v4, v5, v5}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    const v1, 0x7f0a0275

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->q:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;

    new-instance v3, Lsj/o;

    invoke-direct {v3, p0}, Lsj/o;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;)V

    invoke-virtual {v1, v3}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->setListener(Lsj/h;)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->k()V

    const/4 v1, 0x2

    if-eqz p1, :cond_2

    const-string v3, "current_state"

    invoke-virtual {p1, v3, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->e:I

    const-string v3, "query"

    const-string v4, ""

    invoke-virtual {p1, v3, v4}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->F:Ljava/lang/String;

    iget v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->e:I

    const/16 v4, 0x8

    if-eq v3, v2, :cond_1

    if-eq v3, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->t:Landroid/view/ViewGroup;

    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->q:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->G:Landroid/os/Handler;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->K:Lsj/p;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v6, 0x64

    invoke-virtual {p1, v3, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->t:Landroid/view/ViewGroup;

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->q:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    :goto_0
    const p1, 0x7f0a047a

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    const v3, 0x7f0a047b

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/SearchView;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->i:Landroidx/appcompat/widget/SearchView;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->F:Ljava/lang/String;

    invoke-virtual {p1, v3, v0}, Landroidx/appcompat/widget/SearchView;->u(Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->i:Landroidx/appcompat/widget/SearchView;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->i:Landroidx/appcompat/widget/SearchView;

    new-instance v3, Lsj/o;

    invoke-direct {v3, p0}, Lsj/o;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;)V

    invoke-virtual {p1, v3}, Landroidx/appcompat/widget/SearchView;->setOnQueryTextListener(Landroidx/appcompat/widget/v2;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->i:Landroidx/appcompat/widget/SearchView;

    iget-object p1, p1, Landroidx/appcompat/widget/SearchView;->D:Landroid/widget/ImageView;

    if-eqz p1, :cond_3

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    new-instance v3, Lsj/m;

    invoke-direct {v3, p0, v2}, Lsj/m;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;I)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    const-string p1, "search"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/SearchManager;

    new-instance v3, Landroid/content/ComponentName;

    const-class v4, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    invoke-direct {v3, p0, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->i:Landroidx/appcompat/widget/SearchView;

    invoke-virtual {p1, v3}, Landroid/app/SearchManager;->getSearchableInfo(Landroid/content/ComponentName;)Landroid/app/SearchableInfo;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroidx/appcompat/widget/SearchView;->setSearchableInfo(Landroid/app/SearchableInfo;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->i:Landroidx/appcompat/widget/SearchView;

    iget-object p1, p1, Landroidx/appcompat/widget/SearchView;->v:Landroidx/appcompat/widget/SearchView$SearchAutoComplete;

    new-instance v3, Lsj/n;

    invoke-direct {v3}, Lsj/n;-><init>()V

    invoke-virtual {p1, v3}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":id/search_src_text"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3, v5, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ":id/search_voice_btn"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v5, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    :try_start_0
    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->i:Landroidx/appcompat/widget/SearchView;

    invoke-virtual {v4, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->j:Landroid/widget/EditText;

    new-instance p1, Lsj/r;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {p1, v4}, Lsj/r;-><init>(Landroid/content/Context;)V

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->j:Landroid/widget/EditText;

    new-array v2, v2, [Landroid/text/InputFilter;

    aput-object p1, v2, v0

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->j:Landroid/widget/EditText;

    const-string v0, "disableEmoticonInput=true"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPrivateImeOptions(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->i:Landroidx/appcompat/widget/SearchView;

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    new-instance v0, Lsj/m;

    invoke-direct {v0, p0, v1}, Lsj/m;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->i:Landroidx/appcompat/widget/SearchView;

    const v0, 0x7f0a046b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    new-instance v0, Lsj/m;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lsj/m;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->j:Landroid/widget/EditText;

    new-instance v0, Lsj/m;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lsj/m;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->h:Landroid/view/ViewGroup;

    invoke-static {p0, p1}, Lhi/a;->j1(Landroid/content/Context;Landroid/view/ViewGroup;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p0, p1}, Lhi/a;->f(Landroid/content/Context;Landroid/view/Window;)V

    const-string p1, "input_method"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    return-void
.end method

.method public final onDestroy()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->l:Ltk/h;

    iget-object v1, v0, Ltk/h;->a:Landroid/content/Context;

    iget-object v2, v0, Ltk/h;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    if-eqz v2, :cond_0

    invoke-virtual {v2, v1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->unbindService(Landroid/content/Context;)V

    :cond_0
    iget-object v2, v0, Ltk/h;->d:Lcom/honeyspace/common/stub/ExtukManager;

    if-eqz v2, :cond_1

    invoke-virtual {v2, v1}, Lcom/honeyspace/common/stub/ExtukManager;->unbindService(Landroid/content/Context;)V

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->H:Lsj/q;

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0, v2}, Landroid/os/AsyncTask;->cancel(Z)Z

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->H:Lsj/q;

    :cond_2
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->I:Lsj/q;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v2}, Landroid/os/AsyncTask;->cancel(Z)Z

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->I:Lsj/q;

    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryProvider;->i:Landroid/net/Uri;

    const-string v3, "close"

    invoke-virtual {v0, v2, v3, v1, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    invoke-super {p0}, Landroidx/appcompat/app/a;->onDestroy()V

    return-void
.end method

.method public final onPause()V
    .locals 0

    invoke-super {p0}, Landroidx/fragment/app/d0;->onPause()V

    return-void
.end method

.method public final onResume()V
    .locals 2

    invoke-super {p0}, Landroidx/fragment/app/d0;->onResume()V

    const-string v0, "Edge.PanelSearchActivity"

    const-string v1, "onResume"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ltm/a;->V(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->s:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->v:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->w:Landroid/widget/Button;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->s:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->v:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->w:Landroid/widget/Button;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "current_state"

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->e:I

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->F:Ljava/lang/String;

    const-string v1, "query"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/activity/i;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
