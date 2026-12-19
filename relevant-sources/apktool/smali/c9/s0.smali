.class public final Lc9/s0;
.super Lc9/u0;
.source "SourceFile"


# static fields
.field public static final e:Lc9/s0;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lc9/s0;

    invoke-direct {v0}, Lc9/s0;-><init>()V

    sput-object v0, Lc9/s0;->e:Lc9/s0;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lc9/u0;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Landroid/database/Cursor;Landroid/app/SearchableInfo;)Lc9/i0;
    .locals 2

    const-string p0, "searchableInfo"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lc9/u;

    invoke-direct {p0}, Lc9/u;-><init>()V

    const-string v0, "suggest_text_1"

    invoke-static {p1, v0}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p0, Lc9/i0;->a:Ljava/lang/String;

    :cond_0
    const-string v0, "suggest_text_2"

    invoke-static {p1, v0}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    iput-object v0, p0, Lc9/i0;->b:Ljava/lang/String;

    :cond_1
    invoke-virtual {p2}, Landroid/app/SearchableInfo;->getSuggestPackage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "searchableInfo.suggestPackage"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lc9/u0;->c(Landroid/database/Cursor;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_2

    iput-object v0, p0, Lc9/i0;->g:Landroid/net/Uri;

    :cond_2
    const-string v0, "suggest_group"

    invoke-static {p1, v0}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    iput-object v0, p0, Lc9/i0;->f:Ljava/lang/String;

    :cond_3
    const-string v0, "suggest_text_3"

    invoke-static {p1, v0}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    iput-object v0, p0, Lc9/u;->n:Ljava/lang/String;

    :cond_4
    const-string v0, "suggest_text_4"

    invoke-static {p1, v0}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    iput-object v0, p0, Lc9/u;->o:Ljava/lang/String;

    :cond_5
    invoke-virtual {p2}, Landroid/app/SearchableInfo;->getSuggestPackage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "suggest_icon_2"

    invoke-static {p1, v0}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Lc9/u0;->a(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_6

    iput-object p2, p0, Lc9/u;->p:Landroid/net/Uri;

    :cond_6
    const-string p2, "suggest_extra_flags"

    invoke-static {p1, p2}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method
