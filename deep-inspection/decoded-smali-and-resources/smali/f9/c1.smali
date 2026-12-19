.class public abstract Lf9/c1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:I

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Landroid/content/ComponentName;

.field public g:Ljava/lang/String;

.field public h:Landroid/graphics/drawable/Drawable;

.field public i:Landroid/app/SearchableInfo;

.field public j:Z

.field public k:Ljava/lang/String;

.field public l:I

.field public m:Luh/a;

.field public n:Landroid/content/Intent;

.field public o:Landroid/content/Intent;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf9/c1;->a:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lf9/c1;->b:I

    const/4 v0, 0x1

    iput v0, p0, Lf9/c1;->c:I

    const-string v1, ""

    iput-object v1, p0, Lf9/c1;->d:Ljava/lang/String;

    iput-object v1, p0, Lf9/c1;->e:Ljava/lang/String;

    iput-boolean v0, p0, Lf9/c1;->j:Z

    iput-object v1, p0, Lf9/c1;->k:Ljava/lang/String;

    iput p1, p0, Lf9/c1;->l:I

    sget-object p1, Lf9/x0;->t:Lf9/x0;

    iput-object p1, p0, Lf9/c1;->m:Luh/a;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lf9/c1;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final b()Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lf9/c1;->h:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final c()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lf9/c1;->g:Ljava/lang/String;

    return-object p0
.end method

.method public final d()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lf9/c1;->f:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final e()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lf9/c1;->a:Ljava/lang/String;

    return-object p0
.end method

.method public final f()Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lf9/c1;->o:Landroid/content/Intent;

    return-object p0
.end method

.method public final g()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lf9/c1;->d:Ljava/lang/String;

    return-object p0
.end method

.method public final h()Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lf9/c1;->n:Landroid/content/Intent;

    return-object p0
.end method

.method public final i(Lf9/b1;)Z
    .locals 11

    const-string v0, "checker"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Lf9/w0;

    const-string v1, "com.samsung.android.messaging"

    iget v2, v0, Lf9/w0;->p:I

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget v3, v0, Lf9/c1;->l:I

    goto :goto_1

    :pswitch_1
    iget v3, v0, Lf9/c1;->l:I

    goto :goto_1

    :pswitch_2
    iget v3, v0, Lf9/c1;->l:I

    goto :goto_1

    :goto_0
    iget-object v3, v0, Lf9/c1;->d:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget v3, v0, Lf9/c1;->b:I

    goto :goto_1

    :cond_0
    iget v3, v0, Lf9/c1;->l:I

    :goto_1
    const/4 v4, 0x0

    iget v5, p0, Lf9/c1;->b:I

    iget v6, p0, Lf9/c1;->c:I

    const/4 v7, 0x1

    if-ne v3, v5, :cond_19

    const-wide/16 v8, 0x8

    packed-switch v2, :pswitch_data_1

    goto :goto_3

    :pswitch_3
    move-object v1, p1

    check-cast v1, Lf9/o1;

    invoke-virtual {v1, v0}, Lf9/o1;->a(Lf9/w0;)Z

    move-result v0

    goto/16 :goto_7

    :pswitch_4
    move-object v1, p1

    check-cast v1, Lf9/o1;

    const-string v2, "com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity"

    iget-object v3, v0, Lf9/c1;->a:Ljava/lang/String;

    invoke-static {v3, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    iget-object v3, v1, Lf9/o1;->a:Lf9/p1;

    if-eqz v2, :cond_2

    invoke-static {v3}, Lf9/p1;->access$getSTORE_AUTHORITY_INDIA$p(Lf9/p1;)Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Lf9/o1;->a:Lf9/p1;

    invoke-static {v1}, Lf9/p1;->access$getContext$p(Lf9/p1;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-static {v8, v9}, Landroid/content/pm/PackageManager$ComponentInfoFlags;->of(J)Landroid/content/pm/PackageManager$ComponentInfoFlags;

    move-result-object v5

    invoke-virtual {v1, v2, v5}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;Landroid/content/pm/PackageManager$ComponentInfoFlags;)Landroid/content/pm/ProviderInfo;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-boolean v1, v1, Landroid/content/pm/ProviderInfo;->enabled:Z

    goto :goto_2

    :cond_1
    move v1, v4

    :goto_2
    if-eqz v1, :cond_2

    goto :goto_5

    :cond_2
    :try_start_0
    invoke-static {v3}, Lf9/p1;->access$getContext$p(Lf9/p1;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v0, v0, Lf9/c1;->d:Ljava/lang/String;

    const-wide/16 v2, 0x1

    invoke-static {v2, v3}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-boolean v0, v0, Landroid/content/pm/ApplicationInfo;->enabled:Z
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_7

    :pswitch_5
    move v0, v7

    goto :goto_7

    :goto_3
    move-object v2, p1

    check-cast v2, Lf9/o1;

    iget-object v3, v0, Lf9/c1;->d:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iget-object v3, v2, Lf9/o1;->a:Lf9/p1;

    if-eqz v1, :cond_3

    invoke-static {v3}, Lf9/p1;->access$getContext$p(Lf9/p1;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/provider/Telephony$Sms;->getDefaultSmsPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "com.google.android.apps.messaging"

    invoke-static {v5, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    move v1, v7

    goto :goto_4

    :cond_3
    move v1, v4

    :goto_4
    if-eqz v1, :cond_4

    :catch_0
    :goto_5
    move v0, v4

    goto :goto_7

    :cond_4
    iget-object v1, v0, Lf9/c1;->k:Ljava/lang/String;

    iget-object v2, v2, Lf9/o1;->a:Lf9/p1;

    invoke-static {v2}, Lf9/p1;->access$getContext$p(Lf9/p1;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-static {v8, v9}, Landroid/content/pm/PackageManager$ComponentInfoFlags;->of(J)Landroid/content/pm/PackageManager$ComponentInfoFlags;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;Landroid/content/pm/PackageManager$ComponentInfoFlags;)Landroid/content/pm/ProviderInfo;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-boolean v1, v1, Landroid/content/pm/ProviderInfo;->enabled:Z

    goto :goto_6

    :cond_5
    move v1, v4

    :goto_6
    invoke-virtual {v3}, Lf9/p1;->getTAG()Ljava/lang/String;

    move-result-object v2

    iget-object v0, v0, Lf9/c1;->k:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "UriIsValid: authority "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " enable : "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v1

    :goto_7
    if-eqz v0, :cond_6

    move v1, v6

    goto :goto_8

    :cond_6
    move v1, v4

    :goto_8
    iput v1, p0, Lf9/c1;->l:I

    if-eqz v0, :cond_18

    check-cast p1, Lf9/o1;

    iget-object p1, p1, Lf9/o1;->a:Lf9/p1;

    invoke-static {p1}, Lf9/p1;->access$getSearchableUpdater$p(Lf9/p1;)Lf9/q1;

    move-result-object p1

    if-eqz p1, :cond_18

    iget-object v0, p0, Lf9/c1;->m:Luh/a;

    instance-of v1, v0, Lf9/a1;

    if-eqz v1, :cond_7

    move v0, v7

    goto :goto_9

    :cond_7
    instance-of v0, v0, Lf9/z0;

    :goto_9
    iget-object v1, p1, Lf9/q1;->a:Landroid/content/Context;

    iget-object v2, p1, Lf9/q1;->b:Ljava/lang/String;

    iget-object v3, p0, Lf9/c1;->a:Ljava/lang/String;

    if-eqz v0, :cond_e

    invoke-static {}, Len/d;->a()J

    move-result-wide v8

    iget-object v0, p0, Lf9/c1;->k:Ljava/lang/String;

    iget-object v5, p1, Lf9/q1;->e:Ljava/lang/String;

    invoke-virtual {p1, v0, v5}, Lf9/q1;->a(Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_d

    iget-object v5, p1, Lf9/q1;->f:Ljava/lang/String;

    invoke-virtual {v0, v5}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_8

    iput-object v5, p0, Lf9/c1;->g:Ljava/lang/String;

    :cond_8
    iget-object v5, p1, Lf9/q1;->g:Ljava/lang/String;

    const-class v10, Landroid/graphics/drawable/Icon;

    invoke-virtual {v0, v5, v10}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/Icon;

    if-eqz v5, :cond_a

    const-string v10, "com.android.systemui"

    invoke-static {v3, v10}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_9

    move v10, v7

    goto :goto_a

    :cond_9
    const-string v10, "com.sec.android.app.launcher"

    invoke-static {v3, v10}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    :goto_a
    if-eqz v10, :cond_a

    invoke-virtual {v5, v1}, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lf9/c1;->h:Landroid/graphics/drawable/Drawable;

    :cond_a
    iget-object v1, p1, Lf9/q1;->h:Ljava/lang/String;

    const-class v5, Landroid/content/Intent;

    invoke-virtual {v0, v1, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    if-eqz v1, :cond_b

    iput-object v1, p0, Lf9/c1;->o:Landroid/content/Intent;

    :cond_b
    iget-object p1, p1, Lf9/q1;->i:Ljava/lang/String;

    invoke-virtual {v0, p1, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    if-eqz p1, :cond_c

    iput-object p1, p0, Lf9/c1;->n:Landroid/content/Intent;

    :cond_c
    iget-object p1, p0, Lf9/c1;->g:Ljava/lang/String;

    iget-object v0, p0, Lf9/c1;->h:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lf9/c1;->k:Ljava/lang/String;

    const-string v5, "updateUriSearchable: "

    const-string v10, "_"

    invoke-static {v5, v3, v10, p1, v10}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    invoke-static {v8, v9}, Len/e;->a(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Len/a;->f(J)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "update: takes "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " for "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_11

    :cond_e
    iget-object v0, p0, Lf9/c1;->d:Ljava/lang/String;

    iget-object v5, p0, Lf9/c1;->e:Ljava/lang/String;

    :try_start_1
    iget-object v8, p0, Lf9/c1;->k:Ljava/lang/String;

    iget-object v9, p1, Lf9/q1;->c:Ljava/lang/String;

    invoke-virtual {p1, v8, v9}, Lf9/q1;->a(Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v8

    if-eqz v8, :cond_f

    iget-object p1, p1, Lf9/q1;->d:Ljava/lang/String;

    invoke-virtual {v8, p1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    iput-object p1, p0, Lf9/c1;->n:Landroid/content/Intent;

    :cond_f
    iget-object p1, p0, Lf9/c1;->g:Ljava/lang/String;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-nez p1, :cond_10

    goto :goto_b

    :cond_10
    move p1, v4

    goto :goto_c

    :cond_11
    :goto_b
    move p1, v7

    :goto_c
    const-string v8, "WEB_SEARCH"

    if-eqz p1, :cond_17

    :try_start_2
    invoke-static {v3, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const p1, 0x7f1303ff

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lf9/c1;->g:Ljava/lang/String;

    goto :goto_10

    :cond_12
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    if-eqz v5, :cond_14

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_13

    goto :goto_d

    :cond_13
    move v9, v4

    goto :goto_e

    :cond_14
    :goto_d
    move v9, v7

    :goto_e
    if-nez v9, :cond_15

    new-instance v9, Landroid/content/ComponentName;

    invoke-direct {v9, v0, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v9, v4}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v5

    if-eqz v5, :cond_15

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_f

    :cond_15
    invoke-virtual {p1, v0, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_f

    :cond_16
    const/4 p1, 0x0

    :goto_f
    iput-object p1, p0, Lf9/c1;->g:Ljava/lang/String;

    :cond_17
    :goto_10
    invoke-static {v3, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    const p1, 0x7f0801a1

    invoke-virtual {v1, p1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lf9/c1;->h:Landroid/graphics/drawable/Drawable;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_11

    :catch_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "failed to load a label and icon for "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_18
    :goto_11
    iget p0, p0, Lf9/c1;->l:I

    if-ne p0, v6, :cond_1a

    goto :goto_12

    :cond_19
    if-ne v3, v6, :cond_1a

    :goto_12
    move v4, v7

    :cond_1a
    return v4

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch
.end method

.method public final j(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lf9/c1;->k:Ljava/lang/String;

    return-void
.end method

.method public final k(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lf9/c1;->e:Ljava/lang/String;

    return-void
.end method

.method public final l(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lf9/c1;->g:Ljava/lang/String;

    return-void
.end method

.method public final m(Z)V
    .locals 0

    iput-boolean p1, p0, Lf9/c1;->j:Z

    return-void
.end method

.method public final n(Luh/a;)V
    .locals 0

    iput-object p1, p0, Lf9/c1;->m:Luh/a;

    return-void
.end method

.method public final o(Landroid/content/ComponentName;)V
    .locals 0

    iput-object p1, p0, Lf9/c1;->f:Landroid/content/ComponentName;

    return-void
.end method

.method public final p(Landroid/content/Intent;)V
    .locals 0

    iput-object p1, p0, Lf9/c1;->o:Landroid/content/Intent;

    return-void
.end method

.method public final q(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lf9/c1;->d:Ljava/lang/String;

    return-void
.end method

.method public final r(Landroid/content/Intent;)V
    .locals 0

    iput-object p1, p0, Lf9/c1;->n:Landroid/content/Intent;

    return-void
.end method

.method public final s(Landroid/app/SearchableInfo;)V
    .locals 0

    iput-object p1, p0, Lf9/c1;->i:Landroid/app/SearchableInfo;

    return-void
.end method
