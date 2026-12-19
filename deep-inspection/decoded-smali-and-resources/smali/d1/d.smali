.class public final Ld1/d;
.super Landroid/widget/Filter;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ld1/c;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Ld1/d;->a:I

    .line 1
    invoke-direct {p0}, Landroid/widget/Filter;-><init>()V

    .line 2
    iput-object p1, p0, Ld1/d;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lt1/c;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Ld1/d;->a:I

    .line 3
    iput-object p1, p0, Ld1/d;->b:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/widget/Filter;-><init>()V

    return-void
.end method


# virtual methods
.method public final convertResultToString(Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 1

    iget v0, p0, Ld1/d;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/widget/Filter;->convertResultToString(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    :pswitch_0
    iget-object p0, p0, Ld1/d;->b:Ljava/lang/Object;

    check-cast p0, Ld1/c;

    check-cast p1, Landroid/database/Cursor;

    check-cast p0, Landroidx/appcompat/widget/c4;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/c4;->c(Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final performFiltering(Ljava/lang/CharSequence;)Landroid/widget/Filter$FilterResults;
    .locals 18

    move-object/from16 v0, p0

    iget v1, v0, Ld1/d;->a:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, ""

    iget-object v0, v0, Ld1/d;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    check-cast v0, Ld1/c;

    check-cast v0, Landroidx/appcompat/widget/c4;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_0
    iget-object v1, v0, Landroidx/appcompat/widget/c4;->q:Landroidx/appcompat/widget/SearchView;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getWindowVisibility()I

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    :try_start_0
    iget-object v1, v0, Landroidx/appcompat/widget/c4;->r:Landroid/app/SearchableInfo;

    invoke-virtual {v0, v1, v4}, Landroidx/appcompat/widget/c4;->g(Landroid/app/SearchableInfo;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    const-string v1, "SuggestionsAdapter"

    const-string v4, "Search suggestions query threw an exception."

    invoke-static {v1, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_1
    move-object v0, v3

    :goto_2
    new-instance v1, Landroid/widget/Filter$FilterResults;

    invoke-direct {v1}, Landroid/widget/Filter$FilterResults;-><init>()V

    if-eqz v0, :cond_3

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v2

    iput v2, v1, Landroid/widget/Filter$FilterResults;->count:I

    iput-object v0, v1, Landroid/widget/Filter$FilterResults;->values:Ljava/lang/Object;

    goto :goto_3

    :cond_3
    iput v2, v1, Landroid/widget/Filter$FilterResults;->count:I

    iput-object v3, v1, Landroid/widget/Filter$FilterResults;->values:Ljava/lang/Object;

    :goto_3
    return-object v1

    :goto_4
    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Landroid/widget/Filter$FilterResults;

    invoke-direct {v5}, Landroid/widget/Filter$FilterResults;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    move-object v8, v0

    check-cast v8, Lt1/c;

    iget-object v0, v8, Lt1/c;->e:Ljava/util/ArrayList;

    iget-object v9, v8, Lt1/c;->l:Landroid/content/Context;

    invoke-direct {v7, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    iput-object v4, v8, Lt1/c;->m:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lp2/h;

    instance-of v4, v3, Lp2/e;

    if-eqz v4, :cond_4

    move-object v4, v3

    check-cast v4, Lp2/e;

    iget-object v4, v4, Lp2/e;->c:Ljava/util/List;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_6

    :cond_4
    instance-of v4, v3, Lp2/c;

    if-eqz v4, :cond_5

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    check-cast v3, Lp2/c;

    iget-object v3, v3, Lp2/c;->g:Landroidx/picker/features/observable/ObservableProperty;

    iget-object v4, v8, Lt1/c;->m:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroidx/picker/features/observable/ObservableProperty;->setValue(Ljava/lang/Object;)V

    goto :goto_5

    :cond_5
    :goto_6
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_6
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_e

    :cond_7
    iput-object v1, v8, Lt1/c;->m:Ljava/lang/String;

    sget-object v0, Lj2/a;->a:[Ljava/lang/String;

    const-string v0, "packageName"

    const-string v4, "componentName"

    const-string v10, "label"

    const-string v11, "InitialSearchUtils"

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    new-instance v13, Landroid/os/Bundle;

    invoke-direct {v13}, Landroid/os/Bundle;-><init>()V

    const-string v14, "android:query-arg-sql-selection"

    invoke-virtual {v13, v14, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_1
    invoke-virtual {v9}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v14, Lj2/a;->b:Landroid/net/Uri;

    invoke-virtual {v1, v14, v3, v13, v3}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-nez v1, :cond_8

    if-eqz v1, :cond_d

    goto :goto_a

    :cond_8
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-nez v3, :cond_9

    goto :goto_a

    :cond_9
    :goto_7
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    const-string v15, "user"

    invoke-interface {v1, v15}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v15

    const/4 v2, -0x1

    if-eq v3, v2, :cond_b

    if-eq v13, v2, :cond_b

    if-ne v14, v2, :cond_a

    goto :goto_8

    :cond_a
    invoke-interface {v1, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    sget-object v14, Ln2/c;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    invoke-static {v3, v13, v2}, Le2/b;->g(Ljava/lang/String;ILjava/lang/String;)Ln2/c;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 v16, 0x0

    goto :goto_9

    :cond_b
    :goto_8
    const-string v2, "Can\'t find columnIndex (%s : %d, %s : %d, %s : %d)"

    const/4 v15, 0x6

    new-array v15, v15, [Ljava/lang/Object;

    const/16 v16, 0x0

    aput-object v10, v15, v16

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v17, 0x1

    aput-object v3, v15, v17

    const/4 v3, 0x2

    aput-object v4, v15, v3

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v13, 0x3

    aput-object v3, v15, v13

    const/4 v3, 0x4

    aput-object v0, v15, v3

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v13, 0x5

    aput-object v3, v15, v13

    invoke-static {v2, v15}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_9
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v2, :cond_c

    :goto_a
    :try_start_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_c

    :cond_c
    move/from16 v2, v16

    goto :goto_7

    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_4
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_b

    :catchall_1
    move-exception v0

    move-object v1, v0

    :try_start_5
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b
    throw v2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    :catch_1
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fail to get application query result: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    :goto_c
    const-class v0, Lp2/e;

    invoke-static {v7, v0}, Lnm/m;->F0(Ljava/util/List;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v0

    const-class v1, Lp2/c;

    invoke-static {v7, v1}, Lnm/m;->F0(Ljava/util/List;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v8, v0, v12}, Lt1/c;->b(Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v8, v1, v12}, Lt1/c;->b(Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_f

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f1303f0

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lt1/c;->a(Ljava/lang/String;Ljava/util/ArrayList;)Lp2/f;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lp2/e;

    new-instance v7, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    iget-object v8, v4, Lp2/e;->a:Lo2/a;

    iget-object v8, v8, Lo2/a;->a:Ln2/c;

    invoke-direct {v7, v8}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;-><init>(Ln2/c;)V

    iget-object v8, v4, Lp2/e;->a:Lo2/a;

    iget-object v10, v8, Lo2/a;->c:Ljava/lang/String;

    invoke-virtual {v7, v10}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->setLabel(Ljava/lang/String;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    move-result-object v7

    iget-object v8, v8, Lo2/a;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7, v8}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->setIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    move-result-object v7

    iget-object v8, v4, Lp2/e;->b:Landroidx/picker/loader/select/SelectableItem;

    invoke-virtual {v8}, Landroidx/picker/loader/select/SelectableItem;->isSelected()Z

    move-result v8

    invoke-virtual {v7, v8}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->setSelected(Z)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->build()Ln2/d;

    move-result-object v7

    move-object v11, v7

    check-cast v11, Ln2/e;

    new-instance v7, Lp2/c;

    new-instance v12, Ll2/b;

    new-instance v8, Lt1/b;

    invoke-direct {v8, v11, v11}, Lt1/b;-><init>(Ln2/e;Ln2/e;)V

    new-instance v10, Lt1/a;

    invoke-direct {v10, v4}, Lt1/a;-><init>(Lp2/e;)V

    invoke-direct {v12, v8, v10}, Ll2/b;-><init>(Landroidx/picker/features/observable/e;Lkotlinx/coroutines/flow/Flow;)V

    iget-object v13, v4, Lp2/e;->b:Landroidx/picker/loader/select/SelectableItem;

    const/4 v14, -0x1

    const/4 v15, 0x0

    move-object v10, v7

    invoke-direct/range {v10 .. v15}, Lp2/c;-><init>(Ln2/d;Ll2/b;Landroidx/picker/loader/select/SelectableItem;ILum/c;)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_e
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_f
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_11

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_10

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f1303ef

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lt1/c;->a(Ljava/lang/String;Ljava/util/ArrayList;)Lp2/f;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_10
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_11
    :goto_e
    iput-object v6, v5, Landroid/widget/Filter$FilterResults;->values:Ljava/lang/Object;

    return-object v5

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final publishResults(Ljava/lang/CharSequence;Landroid/widget/Filter$FilterResults;)V
    .locals 2

    iget p1, p0, Ld1/d;->a:I

    iget-object p0, p0, Ld1/d;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Ld1/c;

    move-object p1, p0

    check-cast p1, Ld1/b;

    iget-object p1, p1, Ld1/b;->i:Landroid/database/Cursor;

    iget-object p2, p2, Landroid/widget/Filter$FilterResults;->values:Ljava/lang/Object;

    if-eqz p2, :cond_0

    if-eq p2, p1, :cond_0

    check-cast p2, Landroid/database/Cursor;

    check-cast p0, Landroidx/appcompat/widget/c4;

    invoke-virtual {p0, p2}, Landroidx/appcompat/widget/c4;->b(Landroid/database/Cursor;)V

    :cond_0
    return-void

    :goto_0
    iget-object p1, p2, Landroid/widget/Filter$FilterResults;->values:Ljava/lang/Object;

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp2/h;

    instance-of v1, v0, Lp2/c;

    if-eqz v1, :cond_1

    check-cast v0, Lp2/c;

    iget-object v0, v0, Lp2/c;->g:Landroidx/picker/features/observable/ObservableProperty;

    move-object v1, p0

    check-cast v1, Lt1/c;

    iget-object v1, v1, Lt1/c;->m:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroidx/picker/features/observable/ObservableProperty;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    check-cast p0, Lt1/c;

    new-instance p2, Lt1/e;

    iget-object v0, p0, Lt1/c;->h:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-direct {p2, v0, p1, v1}, Lt1/e;-><init>(Ljava/util/List;Ljava/util/List;I)V

    invoke-static {p2}, Lk9/a;->g(Lzn/a;)Landroidx/recyclerview/widget/t;

    move-result-object p2

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance p1, Lf/u0;

    invoke-direct {p1, p0}, Lf/u0;-><init>(Lt1/c;)V

    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/t;->a(Landroidx/recyclerview/widget/x0;)V

    iget-object p1, p0, Lt1/c;->o:Landroidx/picker/widget/t;

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lt1/c;->getItemCount()I

    move-result p0

    invoke-interface {p1, p0}, Landroidx/picker/widget/t;->a(I)V

    :cond_3
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
