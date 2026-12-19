.class public final Lwh/c;
.super Lw0/h;
.source "SourceFile"


# instance fields
.field public final i:Ljava/util/ArrayList;

.field public j:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x7

    invoke-direct {p0, v0, p1}, Lw0/h;-><init>(ILjava/lang/Object;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lwh/c;->i:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final g(Lrh/a;Ln0/f;)V
    .locals 12

    const-string v0, "SingleChoiceCommandViewHolder"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onBind: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lw0/h;->j(Lrh/a;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p1, Lrh/a;->h:Lth/b;

    check-cast v0, Lth/e;

    iget-object v0, v0, Lth/e;->c:Ljava/lang/String;

    iput-object v0, p0, Lwh/c;->j:Ljava/lang/String;

    iget-object v0, p0, Lw0/h;->h:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    const v1, 0x7f0a01e8

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p1, Lrh/a;->d:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p1, Lrh/a;->a:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, ".command"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lrh/a;->d:Ljava/lang/String;

    :cond_0
    iget-object v1, p1, Lrh/a;->d:Ljava/lang/String;

    iget-object v2, p1, Lrh/a;->h:Lth/b;

    check-cast v2, Lth/e;

    iget-object v2, v2, Lth/e;->h:Ljava/util/ArrayList;

    iget-object v3, p0, Lwh/c;->j:Ljava/lang/String;

    iget v4, p1, Lrh/a;->i:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v4, v5, :cond_1

    goto :goto_0

    :cond_1
    move v5, v6

    :goto_0
    new-instance v4, Landroidx/picker/widget/g;

    const/16 v7, 0x8

    invoke-direct {v4, v7, p2, p1}, Landroidx/picker/widget/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    goto/16 :goto_3

    :cond_2
    const/4 p1, 0x3

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iget-object p2, p0, Lwh/c;->i:Ljava/util/ArrayList;

    monitor-enter p2

    :try_start_0
    iget-object v7, p0, Lwh/c;->i:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->clear()V

    move v7, v6

    :goto_1
    if-ge v7, p1, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    new-instance v9, Landroidx/picker/widget/g;

    const/16 v10, 0x9

    invoke-direct {v9, v10, p0, v4}, Landroidx/picker/widget/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v10, Lwh/d;

    invoke-static {v8}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v8

    const v11, 0x7f0d015d

    invoke-virtual {v8, v11, v0, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v8

    invoke-direct {v10, v8, v9}, Lwh/d;-><init>(Landroid/view/View;Landroidx/picker/widget/g;)V

    iget-object v9, p0, Lwh/c;->i:Ljava/util/ArrayList;

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lth/d;

    invoke-virtual {v10, v1, v9, v3}, Lwh/d;->a(Ljava/lang/String;Lth/d;Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Landroid/view/View;->setEnabled(Z)V

    if-eqz v5, :cond_3

    const/high16 v9, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_3
    iget-object v9, p0, Lw0/h;->h:Ljava/lang/Object;

    check-cast v9, Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f070112

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getFloat(I)F

    move-result v9

    :goto_2
    invoke-virtual {v8, v9}, Landroid/view/View;->setAlpha(F)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_4
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object p1, p0, Lwh/c;->i:Ljava/util/ArrayList;

    monitor-enter p1

    :try_start_1
    iget-object p0, p0, Lwh/c;->i:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p2, Lcom/android/systemui/shared/condition/d;

    const/4 v1, 0x7

    invoke-direct {p2, v1, v0}, Lcom/android/systemui/shared/condition/d;-><init>(ILjava/lang/Object;)V

    invoke-interface {p0, p2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    monitor-exit p1

    goto :goto_4

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    :cond_5
    :goto_3
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    :goto_4
    return-void
.end method

.method public final k(Ljava/lang/String;)V
    .locals 2

    iget-object p0, p0, Lw0/h;->h:Ljava/lang/Object;

    check-cast p0, Landroid/view/View;

    const v0, 0x1020016

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Lcom/samsung/android/sdk/commandview/widget/ContrastTextView;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/samsung/android/sdk/commandview/widget/ContrastTextView;

    invoke-virtual {v0, p1}, Lcom/samsung/android/sdk/commandview/widget/ContrastTextView;->setContrastWord(Ljava/lang/String;)V

    :cond_0
    const v0, 0x1020010

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    instance-of v0, p0, Lcom/samsung/android/sdk/commandview/widget/ContrastTextView;

    if-eqz v0, :cond_1

    check-cast p0, Lcom/samsung/android/sdk/commandview/widget/ContrastTextView;

    invoke-virtual {p0, p1}, Lcom/samsung/android/sdk/commandview/widget/ContrastTextView;->setContrastWord(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final l(Ljava/lang/String;)V
    .locals 1

    iget-object p0, p0, Lw0/h;->h:Ljava/lang/Object;

    check-cast p0, Landroid/view/View;

    const v0, 0x1020010

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/16 p1, 0x8

    :goto_1
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final m(Ljava/lang/String;)V
    .locals 1

    iget-object p0, p0, Lw0/h;->h:Ljava/lang/Object;

    check-cast p0, Landroid/view/View;

    const v0, 0x1020016

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
