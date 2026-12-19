.class public final Lf9/o1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lf9/b1;


# instance fields
.field public final synthetic a:Lf9/p1;


# direct methods
.method public constructor <init>(Lf9/p1;)V
    .locals 0

    iput-object p1, p0, Lf9/o1;->a:Lf9/p1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lf9/w0;)Z
    .locals 7

    const-string v0, "searchable"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lf9/o1;->a:Lf9/p1;

    invoke-static {p0}, Lf9/p1;->access$getContext$p(Lf9/p1;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "search"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.app.SearchManager"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/SearchManager;

    new-instance v1, Landroid/content/ComponentName;

    invoke-virtual {p1}, Lf9/c1;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lf9/c1;->a()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/SearchManager;->getSearchableInfo(Landroid/content/ComponentName;)Landroid/app/SearchableInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/app/SearchableInfo;->getSuggestAuthority()Ljava/lang/String;

    move-result-object v2

    const-string v3, "it.suggestAuthority"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lf9/c1;->j(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lf9/c1;->s(Landroid/app/SearchableInfo;)V

    invoke-virtual {v0}, Landroid/app/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {p1, v2}, Lf9/c1;->o(Landroid/content/ComponentName;)V

    invoke-static {p0}, Lf9/p1;->access$getContext$p(Lf9/p1;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p1}, Lf9/c1;->g()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v0}, Landroid/app/SearchableInfo;->semGetLabelId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lf9/c1;->l(Ljava/lang/String;)V

    invoke-virtual {p1}, Lf9/c1;->g()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lf9/p1;->access$isBlockedPackage(Lf9/p1;Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {p0}, Lf9/p1;->getTAG()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Landroid/app/SearchableInfo;->getSuggestPackage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/app/SearchableInfo;->getSuggestAuthority()Ljava/lang/String;

    move-result-object v3

    const-string v4, "isValid: package "

    const-string v5, ", authority "

    const-string v6, ", blocked "

    invoke-static {v4, v2, v5, v3, v6}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Landroid/app/SearchableInfo;->getSuggestAuthority()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move p0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move p0, v2

    :goto_1
    if-nez p0, :cond_4

    invoke-virtual {v0}, Landroid/app/SearchableInfo;->getSuggestPackage()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    move p0, v1

    goto :goto_3

    :cond_3
    :goto_2
    move p0, v2

    :goto_3
    if-nez p0, :cond_4

    if-nez p1, :cond_4

    move v1, v2

    :cond_4
    return v1

    :cond_5
    invoke-virtual {p0}, Lf9/p1;->getTAG()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lf9/c1;->g()Ljava/lang/String;

    move-result-object p1

    const-string v0, "isValid: invalid package "

    invoke-static {v0, p1, p0}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method
