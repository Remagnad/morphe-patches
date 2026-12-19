.class public abstract Lc9/o0;
.super Lc9/u0;
.source "SourceFile"


# direct methods
.method public static d(Landroid/database/Cursor;Landroid/app/SearchableInfo;)Lc9/d;
    .locals 2

    const-string v0, "searchableInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lc9/d;

    invoke-direct {v0}, Lc9/d;-><init>()V

    const-string v1, "suggest_text_1"

    invoke-static {p0, v1}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    iput-object v1, v0, Lc9/i0;->a:Ljava/lang/String;

    :cond_0
    const-string v1, "suggest_text_2"

    invoke-static {p0, v1}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    iput-object v1, v0, Lc9/i0;->b:Ljava/lang/String;

    :cond_1
    invoke-virtual {p1}, Landroid/app/SearchableInfo;->getSuggestPackage()Ljava/lang/String;

    move-result-object p1

    const-string v1, "searchableInfo.suggestPackage"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lc9/u0;->c(Landroid/database/Cursor;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_2

    iput-object p1, v0, Lc9/i0;->g:Landroid/net/Uri;

    :cond_2
    const-string p1, "suggest_group"

    invoke-static {p0, p1}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    iput-object p0, v0, Lc9/i0;->f:Ljava/lang/String;

    :cond_3
    return-object v0
.end method
