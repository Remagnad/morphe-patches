.class public final Lc9/t0;
.super Lc9/u0;
.source "SourceFile"


# static fields
.field public static final e:Lc9/t0;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lc9/t0;

    invoke-direct {v0}, Lc9/t0;-><init>()V

    sput-object v0, Lc9/t0;->e:Lc9/t0;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lc9/u0;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Landroid/database/Cursor;Landroid/app/SearchableInfo;)Lc9/i0;
    .locals 1

    const-string p0, "searchableInfo"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lc9/e0;

    invoke-direct {p0}, Lc9/e0;-><init>()V

    const-string v0, "suggest_text_1"

    invoke-static {p1, v0}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p0, Lc9/i0;->a:Ljava/lang/String;

    :cond_0
    invoke-virtual {p2}, Landroid/app/SearchableInfo;->getSuggestPackage()Ljava/lang/String;

    move-result-object p2

    const-string v0, "searchableInfo.suggestPackage"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p2}, Lc9/u0;->c(Landroid/database/Cursor;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_1

    iput-object p2, p0, Lc9/i0;->g:Landroid/net/Uri;

    :cond_1
    const-string p2, "suggest_group"

    invoke-static {p1, p2}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    iput-object p2, p0, Lc9/i0;->f:Ljava/lang/String;

    :cond_2
    const-string p2, "suggest_text_2"

    invoke-static {p1, p2}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_3

    iput-object p2, p0, Lc9/e0;->m:Ljava/lang/String;

    :cond_3
    const-string p2, "suggest_text_3"

    invoke-static {p1, p2}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    iput-object p1, p0, Lc9/e0;->n:Ljava/lang/String;

    :cond_4
    return-object p0
.end method
