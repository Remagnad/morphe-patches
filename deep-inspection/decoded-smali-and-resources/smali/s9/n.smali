.class public final Ls9/n;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lc9/i0;

.field public final synthetic i:Ls9/i0;

.field public final synthetic j:Lc9/w0;

.field public final synthetic k:I


# direct methods
.method public synthetic constructor <init>(Lc9/i0;Ls9/i0;Lc9/w0;II)V
    .locals 0

    .line 1
    iput p5, p0, Ls9/n;->e:I

    iput-object p1, p0, Ls9/n;->h:Lc9/i0;

    iput-object p2, p0, Ls9/n;->i:Ls9/i0;

    iput-object p3, p0, Ls9/n;->j:Lc9/w0;

    iput p4, p0, Ls9/n;->k:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Lc9/w0;ILs9/i0;Lc9/i0;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Ls9/n;->e:I

    .line 2
    iput-object p1, p0, Ls9/n;->j:Lc9/w0;

    iput p2, p0, Ls9/n;->k:I

    iput-object p3, p0, Ls9/n;->i:Ls9/i0;

    iput-object p4, p0, Ls9/n;->h:Lc9/i0;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Lc9/w0;Ls9/i0;Lc9/i0;I)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Ls9/n;->e:I

    .line 3
    iput-object p1, p0, Ls9/n;->j:Lc9/w0;

    iput-object p2, p0, Ls9/n;->i:Ls9/i0;

    iput-object p3, p0, Ls9/n;->h:Lc9/i0;

    iput p4, p0, Ls9/n;->k:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Lu9/c;)V
    .locals 48

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x1

    iget v4, v0, Ls9/n;->e:I

    const-string v5, "det"

    const/4 v6, 0x0

    const-string v7, "position"

    const/4 v8, 0x0

    const-string v9, "302"

    const-string v10, "v.context"

    iget-object v11, v0, Ls9/n;->i:Ls9/i0;

    iget-object v12, v0, Ls9/n;->h:Lc9/i0;

    iget v13, v0, Ls9/n;->k:I

    iget-object v14, v0, Ls9/n;->j:Lc9/w0;

    const-string v0, "cardItem"

    const-string v15, "v"

    packed-switch v4, :pswitch_data_0

    goto/16 :goto_e

    :pswitch_0
    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v2, v12, Lc9/c;

    if-eqz v2, :cond_2

    move-object v0, v12

    check-cast v0, Lc9/c;

    iget-object v0, v0, Lc9/c;->m:Landroid/content/pm/ShortcutInfo;

    if-eqz v0, :cond_1

    iget-object v4, v11, Ls9/i0;->e:Landroid/content/Context;

    iget-object v5, v11, Ls9/i0;->i:Ls9/e;

    const-string v9, "launcherapps"

    invoke-virtual {v4, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const-string v9, "null cannot be cast to non-null type android.content.pm.LauncherApps"

    invoke-static {v4, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v15, v4

    check-cast v15, Landroid/content/pm/LauncherApps;

    :try_start_0
    invoke-virtual {v0}, Landroid/content/pm/ShortcutInfo;->getPackage()Ljava/lang/String;

    move-result-object v16

    invoke-virtual {v0}, Landroid/content/pm/ShortcutInfo;->getId()Ljava/lang/String;

    move-result-object v17

    invoke-static {v11, v0}, Ls9/i0;->a(Ls9/i0;Landroid/content/pm/ShortcutInfo;)Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Intent;->getSourceBounds()Landroid/graphics/Rect;

    move-result-object v18

    const/16 v19, 0x0

    invoke-virtual {v0}, Landroid/content/pm/ShortcutInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v20

    invoke-virtual/range {v15 .. v20}, Landroid/content/pm/LauncherApps;->startShortcut(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Landroid/os/Bundle;Landroid/os/UserHandle;)V

    iget v0, v5, Ls9/e;->s:I

    const/4 v4, 0x4

    if-ne v0, v4, :cond_0

    goto :goto_0

    :cond_0
    move v3, v6

    :goto_0
    if-eqz v3, :cond_1

    iget-object v0, v5, Ls9/e;->t:Ls9/z0;

    if-eqz v0, :cond_1

    check-cast v0, Lr9/j;

    invoke-virtual {v0}, Lr9/j;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "launcherApps Exception: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_1
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_2

    :cond_2
    move-object v0, v8

    :goto_2
    if-nez v0, :cond_3

    iget-object v0, v12, Lc9/i0;->i:Landroid/content/Intent;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v11, Ls9/i0;->i:Ls9/e;

    invoke-static {v12, v0, v1, v3}, Luh/a;->N(Lc9/i0;Landroid/content/Intent;Landroid/content/Context;Ls9/e;)V

    :cond_3
    iget-object v0, v11, Ls9/i0;->i:Ls9/e;

    iget-object v1, v14, Lc9/w0;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ls9/e;->a(Ljava/lang/String;)V

    const-string v0, ""

    if-eqz v2, :cond_6

    check-cast v12, Lc9/c;

    iget-object v1, v12, Lc9/c;->m:Landroid/content/pm/ShortcutInfo;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/content/pm/ShortcutInfo;->getPackage()Ljava/lang/String;

    move-result-object v8

    :cond_4
    if-nez v8, :cond_5

    goto :goto_3

    :cond_5
    move-object v0, v8

    :goto_3
    sget-object v1, Li9/c;->e:Li9/c;

    const-string v2, "213"

    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v0, v7, v3}, Li9/c;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    :cond_6
    sget-object v1, Li9/c;->e:Li9/c;

    instance-of v2, v12, Lc9/t;

    if-eqz v2, :cond_7

    const-string v0, "com.netflix.mediaclient"

    goto :goto_4

    :cond_7
    instance-of v2, v12, Lc9/o;

    if-eqz v2, :cond_8

    const-string v0, "com.iloen.melon/"

    goto :goto_4

    :cond_8
    instance-of v2, v12, Lc9/b0;

    if-eqz v2, :cond_9

    const-string v0, "com.spotify.music/"

    :cond_9
    :goto_4
    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "211"

    invoke-virtual {v1, v3, v0, v7, v2}, Li9/c;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_5
    invoke-static {v11, v14, v13}, Ls9/i0;->b(Ls9/i0;Lc9/w0;I)V

    return-void

    :pswitch_1
    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v14, Lc9/w0;->a:Ljava/lang/String;

    const-string v2, "SUGGESTED_DIRECTORY"

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, Li9/c;->e:Li9/c;

    if-nez v13, :cond_a

    const-string v2, "downloads"

    goto :goto_6

    :cond_a
    const-string v2, "screenshots"

    :goto_6
    const-string v3, "110"

    invoke-virtual {v0, v3, v2}, Li9/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    :cond_b
    iget-object v0, v14, Lc9/w0;->a:Ljava/lang/String;

    const-string v2, "com.samsung.android.app.galaxyfinder/moreoptions"

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    sget-object v2, Li9/c;->e:Li9/c;

    if-lez v13, :cond_c

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_c
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v13, v0}, Li9/c;->e(Ljava/lang/String;ILjava/lang/String;)V

    invoke-static {v11, v14, v13}, Ls9/i0;->b(Ls9/i0;Lc9/w0;I)V

    :cond_d
    :goto_7
    iget-object v0, v12, Lc9/i0;->i:Landroid/content/Intent;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v11, Ls9/i0;->i:Ls9/e;

    invoke-static {v12, v0, v1, v2}, Luh/a;->N(Lc9/i0;Landroid/content/Intent;Landroid/content/Context;Ls9/e;)V

    return-void

    :pswitch_2
    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_1
    iget-object v0, v12, Lc9/i0;->i:Landroid/content/Intent;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v11, Ls9/i0;->i:Ls9/e;

    invoke-static {v12, v0, v1, v2}, Luh/a;->N(Lc9/i0;Landroid/content/Intent;Landroid/content/Context;Ls9/e;)V

    iget-object v0, v11, Ls9/i0;->i:Ls9/e;

    iget-object v1, v14, Lc9/w0;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ls9/e;->a(Ljava/lang/String;)V

    sget-object v0, Li9/c;->e:Li9/c;

    iget-object v1, v14, Lc9/w0;->a:Ljava/lang/String;

    iget-object v2, v14, Lc9/w0;->e:Ljava/util/ArrayList;

    add-int/lit8 v3, v13, 0x1

    invoke-virtual {v2, v6, v3}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v2

    instance-of v3, v2, Ljava/util/Collection;

    if-eqz v3, :cond_e

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_e

    goto :goto_9

    :cond_e
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_f
    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc9/i0;

    instance-of v3, v3, Lc9/d0;

    if-eqz v3, :cond_f

    add-int/lit8 v6, v6, 0x1

    if-ltz v6, :cond_10

    goto :goto_8

    :cond_10
    invoke-static {}, Luh/a;->j0()V

    throw v8

    :cond_11
    :goto_9
    sub-int v2, v13, v6

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v2, v1}, Li9/c;->e(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_a

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Activity not found : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_a
    invoke-static {v11, v14, v13}, Ls9/i0;->b(Ls9/i0;Lc9/w0;I)V

    return-void

    :pswitch_3
    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v12, Lc9/i0;->i:Landroid/content/Intent;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v11, Ls9/i0;->i:Ls9/e;

    invoke-static {v12, v0, v1, v2}, Luh/a;->N(Lc9/i0;Landroid/content/Intent;Landroid/content/Context;Ls9/e;)V

    iget-object v0, v14, Lc9/w0;->b:Ljava/lang/String;

    iget-object v1, v11, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v1, v0}, Ls9/e;->a(Ljava/lang/String;)V

    sget-object v0, Li9/c;->e:Li9/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v14, Lc9/w0;->a:Ljava/lang/String;

    invoke-static {v9, v13, v0}, Li9/c;->e(Ljava/lang/String;ILjava/lang/String;)V

    invoke-static {v11, v14, v13}, Ls9/i0;->b(Ls9/i0;Lc9/w0;I)V

    return-void

    :pswitch_4
    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v14, Lc9/w0;->a:Ljava/lang/String;

    const-string v1, "SUGGESTED_APPS"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const-string v4, "INIT_"

    const-string v9, "format(locale, format, *args)"

    if-eqz v1, :cond_13

    move-object v0, v12

    check-cast v0, Lc9/b;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v10, "INIT_STATE"

    invoke-virtual {v1, v5, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v5, v11, Ls9/i0;->h:Ls9/g;

    iget-object v5, v5, Ls9/g;->c:Lf9/f;

    iget v5, v5, Lf9/f;->q:I

    if-ge v13, v5, :cond_12

    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v10, v3, [Ljava/lang/Object;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v10, v6

    invoke-static {v10, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    const-string v10, "0%d"

    invoke-static {v5, v10, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_b

    :cond_12
    sget-object v10, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v14, v3, [Ljava/lang/Object;

    rem-int/2addr v13, v5

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v14, v6

    invoke-static {v14, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    const-string v5, "1%d"

    invoke-static {v10, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_b
    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v7, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v0, Lc9/b;->r:Ljava/lang/String;

    const-string v4, "type"

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v0, Lc9/b;->m:Ljava/lang/String;

    const-string v3, "packagename"

    invoke-virtual {v1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Li9/c;->e:Li9/c;

    const-string v3, "103"

    invoke-virtual {v0, v3, v1}, Li9/c;->b(Ljava/lang/String;Ljava/util/HashMap;)V

    goto :goto_c

    :cond_13
    const-string v1, "AppTask"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v5, v6

    invoke-static {v5, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02d"

    invoke-static {v1, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Li9/c;->e:Li9/c;

    const-string v3, "114"

    invoke-virtual {v1, v3, v0}, Li9/c;->b(Ljava/lang/String;Ljava/util/HashMap;)V

    invoke-static {v11, v14, v13}, Ls9/i0;->b(Ls9/i0;Lc9/w0;I)V

    :cond_14
    :goto_c
    iget-object v0, v11, Ls9/i0;->i:Ls9/e;

    iget-object v1, v2, Lu9/c;->d:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ls9/e;->a(Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v14, -0x1

    new-instance v15, Landroidx/lifecycle/MutableLiveData;

    iget-object v1, v2, Lu9/c;->k:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz v1, :cond_15

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    goto :goto_d

    :cond_15
    move-object v1, v8

    :goto_d
    invoke-direct {v15, v1}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    move-object/from16 v16, v1

    iget-object v2, v2, Lu9/c;->d:Ljava/lang/String;

    invoke-direct {v1, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/16 v17, 0x0

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    move-object/from16 v18, v1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/16 v19, 0x0

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    move-object/from16 v20, v1

    new-instance v2, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object/from16 v30, v2

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v29, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x7fff

    const/16 v47, 0x0

    const/16 v38, 0x0

    invoke-direct/range {v30 .. v47}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    invoke-direct {v1, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    new-instance v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-object/from16 v27, v1

    new-instance v2, Landroid/content/ComponentName;

    check-cast v12, Lc9/b;

    iget-object v3, v12, Lc9/b;->m:Ljava/lang/String;

    iget-object v4, v12, Lc9/b;->n:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v3, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    iget v4, v12, Lc9/b;->o:I

    invoke-virtual {v3, v4}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    const/16 v28, 0x0

    const/16 v30, 0x0

    const v31, 0x1dfa8

    const/16 v32, 0x0

    move-object v13, v0

    invoke-direct/range {v13 .. v32}, Lcom/honeyspace/sdk/source/entity/AppItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/ArrayList;ZIILkotlin/jvm/internal/f;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Run to "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v11, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "context"

    iget-object v3, v11, Ls9/i0;->e:Landroid/content/Context;

    invoke-static {v3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ls9/e;->b()V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    const/4 v2, 0x0

    const/4 v11, 0x0

    new-instance v12, Ls9/d;

    invoke-direct {v12, v0, v3, v1, v8}, Ls9/d;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;Landroid/content/Context;Ls9/e;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    const/4 v10, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-string v0, "componentKey"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v1, Ls9/e;->e:Lo9/n;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v0, Lo9/n;->e:Lf9/j;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    new-instance v13, Lf9/h;

    const/4 v8, 0x0

    move-object v3, v13

    invoke-direct/range {v3 .. v8}, Lf9/h;-><init>(Lf9/j;Lcom/honeyspace/sdk/source/entity/ComponentKey;JLkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    move-object v12, v2

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :goto_e
    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v12, Lc9/i0;->i:Landroid/content/Intent;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v11, Ls9/i0;->i:Ls9/e;

    invoke-static {v12, v0, v1, v2}, Luh/a;->N(Lc9/i0;Landroid/content/Intent;Landroid/content/Context;Ls9/e;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, v14, Lc9/w0;->a:Ljava/lang/String;

    invoke-virtual {v0, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "google"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Li9/c;->e:Li9/c;

    invoke-virtual {v1, v9, v0}, Li9/c;->b(Ljava/lang/String;Ljava/util/HashMap;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ls9/n;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Landroid/view/View;

    check-cast p2, Lu9/c;

    invoke-virtual {p0, p1, p2}, Ls9/n;->a(Landroid/view/View;Lu9/c;)V

    return-object v0

    :pswitch_1
    check-cast p1, Landroid/view/View;

    check-cast p2, Lu9/c;

    invoke-virtual {p0, p1, p2}, Ls9/n;->a(Landroid/view/View;Lu9/c;)V

    return-object v0

    :pswitch_2
    check-cast p1, Landroid/view/View;

    check-cast p2, Lu9/c;

    invoke-virtual {p0, p1, p2}, Ls9/n;->a(Landroid/view/View;Lu9/c;)V

    return-object v0

    :pswitch_3
    check-cast p1, Landroid/view/View;

    check-cast p2, Lu9/c;

    invoke-virtual {p0, p1, p2}, Ls9/n;->a(Landroid/view/View;Lu9/c;)V

    return-object v0

    :pswitch_4
    check-cast p1, Landroid/view/View;

    check-cast p2, Lu9/c;

    invoke-virtual {p0, p1, p2}, Ls9/n;->a(Landroid/view/View;Lu9/c;)V

    return-object v0

    :goto_0
    check-cast p1, Landroid/view/View;

    check-cast p2, Lu9/c;

    invoke-virtual {p0, p1, p2}, Ls9/n;->a(Landroid/view/View;Lu9/c;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
