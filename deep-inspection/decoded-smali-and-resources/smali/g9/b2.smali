.class public final Lg9/b2;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Lf9/t0;

.field public final l:Lf9/m0;

.field public final m:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final n:Ljava/lang/String;

.field public final o:Ljava/lang/String;

.field public final p:Ljava/lang/String;

.field public final q:I

.field public final r:Ljava/lang/String;

.field public final s:Ljava/lang/String;

.field public final t:Ljava/lang/String;

.field public u:I


# direct methods
.method public constructor <init>(Lf9/t0;Lf9/m0;Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 2

    const-string v0, "preferenceManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "SUGGESTED_DIRECTORY"

    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lg9/b2;->k:Lf9/t0;

    iput-object p2, p0, Lg9/b2;->l:Lf9/m0;

    iput-object p3, p0, Lg9/b2;->m:Lcom/honeyspace/sdk/HoneySystemSource;

    const-string p1, "SearchEngineDirectory"

    iput-object p1, p0, Lg9/b2;->n:Ljava/lang/String;

    const-string p1, "com.sec.android.app.myfiles"

    iput-object p1, p0, Lg9/b2;->o:Ljava/lang/String;

    const-string p1, "com.sec.android.app.myfiles.ui.MainActivity"

    iput-object p1, p0, Lg9/b2;->p:Ljava/lang/String;

    const/4 p1, 0x7

    iput p1, p0, Lg9/b2;->q:I

    const-string p1, "com.sec.android.gallery3d"

    iput-object p1, p0, Lg9/b2;->r:Ljava/lang/String;

    const-string p1, "com.samsung.android.gallery.app.activity.external.GalleryExternalActivity"

    iput-object p1, p0, Lg9/b2;->s:Ljava/lang/String;

    const-string p1, "com.samsung.android.gallery.app.activity.GalleryActivity"

    iput-object p1, p0, Lg9/b2;->t:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final d(Lg9/v;)Ljava/lang/Object;
    .locals 13

    iget-object v0, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lg9/x1;

    const/4 v6, 0x0

    invoke-direct {v3, p0, v6}, Lg9/x1;-><init>(Lg9/b2;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v7, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lg9/a2;

    invoke-direct {v10, p0, v6}, Lg9/a2;-><init>(Lg9/b2;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object p0, p0, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9

    iget-object p2, p0, Lg9/b2;->k:Lf9/t0;

    invoke-virtual {p2}, Lf9/t0;->b()Z

    move-result p2

    const-string v0, "SUGGESTED_DIRECTORY"

    if-nez p2, :cond_0

    new-instance p1, Lc9/v0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p1, v0, p0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_0
    new-instance p2, Lc9/w0;

    iget-object v1, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p2, v0, v1}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/content/ComponentName;

    iget-object v1, p0, Lg9/b2;->o:Ljava/lang/String;

    iget-object v2, p0, Lg9/b2;->p:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lg9/b2;->l:Lf9/m0;

    invoke-virtual {v3, v0}, Lf9/m0;->a(Landroid/content/ComponentName;)Z

    move-result v0

    const/4 v4, 0x0

    const v5, 0x10008000

    if-nez v0, :cond_1

    move-object v0, v4

    goto :goto_0

    :cond_1
    new-instance v0, Lc9/i;

    invoke-direct {v0}, Lc9/i;-><init>()V

    invoke-virtual {p1}, Lg9/v;->c()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f130289

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, "searchContext.resources.\u2026y_downloads\n            )"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v0, Lc9/i0;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lc9/i;->l(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lc9/i;->k(Ljava/lang/String;)V

    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.sec.android.app.myfiles.VIEW_CATEGORY"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v2, "SELECTOR_CATEGORY_TYPE"

    iget v6, p0, Lg9/b2;->q:I

    invoke-virtual {v1, v2, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iput-object v1, v0, Lc9/i0;->i:Landroid/content/Intent;

    :goto_0
    iget-object v1, p2, Lc9/w0;->e:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    :cond_2
    new-instance v0, Landroid/content/ComponentName;

    iget-object v2, p0, Lg9/b2;->r:Ljava/lang/String;

    iget-object v6, p0, Lg9/b2;->t:Ljava/lang/String;

    invoke-direct {v0, v2, v6}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Lf9/m0;->a(Landroid/content/ComponentName;)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_2

    :cond_3
    new-instance v4, Lc9/i;

    invoke-direct {v4}, Lc9/i;-><init>()V

    invoke-virtual {p1}, Lg9/v;->c()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f13028a

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v3, "searchContext.resources.\u2026screenshots\n            )"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v4, Lc9/i0;->a:Ljava/lang/String;

    invoke-virtual {v4, v2}, Lc9/i;->l(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Lc9/i;->k(Ljava/lang/String;)V

    const/4 v0, 0x2

    new-array v0, v0, [Lc9/y;

    new-instance v3, Lc9/y;

    invoke-direct {v3}, Lc9/y;-><init>()V

    const-string v6, "android.permission.READ_MEDIA_IMAGES"

    iput-object v6, v3, Lc9/y;->a:Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v3, v0, v6

    new-instance v3, Lc9/y;

    invoke-direct {v3}, Lc9/y;-><init>()V

    const-string v7, "android.permission.READ_MEDIA_VIDEO"

    iput-object v7, v3, Lc9/y;->a:Ljava/lang/String;

    const/4 v7, 0x1

    aput-object v3, v0, v7

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v4, Lc9/i0;->k:Ljava/util/List;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "/DCIM/Screenshots"

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lc9/x;

    invoke-direct {v3}, Lc9/x;-><init>()V

    const-string v7, "<set-?>"

    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v3, Lc9/x;->a:Ljava/lang/String;

    invoke-virtual {p1}, Lg9/v;->e()Z

    move-result v7

    const-string v8, "{\n                      \u2026  )\n                    }"

    if-eqz v7, :cond_4

    invoke-virtual {p1}, Lg9/v;->c()Landroid/content/res/Resources;

    move-result-object p1

    const v7, 0x7f130297

    invoke-virtual {p1, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Lg9/v;->c()Landroid/content/res/Resources;

    move-result-object p1

    const v7, 0x7f130296

    invoke-virtual {p1, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_1
    iput-object p1, v3, Lc9/x;->b:Ljava/lang/String;

    invoke-static {v3}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v4, Lc9/i0;->l:Ljava/util/List;

    new-instance p1, Landroid/content/Intent;

    const-string v3, "com.android.gallery.action.SHORTCUT_ALBUM_VIEW"

    invoke-direct {p1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-virtual {p1, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object p0, p0, Lg9/b2;->s:Ljava/lang/String;

    invoke-virtual {p1, v2, p0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p0, "android.intent.category.LAUNCHER"

    invoke-virtual {p1, p0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string p0, "android.intent.extra.shortcut.NAME"

    const-string v2, "ScreenShots"

    invoke-virtual {p1, p0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p0, "ALBUM_ID"

    invoke-virtual {p1, p0, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p0, "IS_VIRTUAL_ALBUM"

    invoke-virtual {p1, p0, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iput-object p1, v4, Lc9/i0;->i:Landroid/content/Intent;

    :goto_2
    if-eqz v4, :cond_5

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    move-object p1, p2

    :goto_3
    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
