.class public final Lc9/p0;
.super Lc9/u0;
.source "SourceFile"


# static fields
.field public static final e:Lc9/p0;

.field public static final h:Lc9/p0;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lc9/p0;

    invoke-direct {v0}, Lc9/p0;-><init>()V

    sput-object v0, Lc9/p0;->e:Lc9/p0;

    new-instance v0, Lc9/p0;

    invoke-direct {v0}, Lc9/p0;-><init>()V

    sput-object v0, Lc9/p0;->h:Lc9/p0;

    return-void
.end method

.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lc9/u0;-><init>()V

    return-void
.end method

.method public static d(Landroid/database/Cursor;Landroid/app/SearchableInfo;)Lc9/l;
    .locals 8

    const-string v0, "searchableInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lc9/l;

    invoke-direct {v0}, Lc9/l;-><init>()V

    sget-object v1, Lc9/p0;->h:Lc9/p0;

    const-string v2, "suggest_text_1"

    invoke-static {p0, v2}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    iput-object v2, v0, Lc9/i0;->a:Ljava/lang/String;

    :cond_0
    invoke-virtual {p1}, Landroid/app/SearchableInfo;->getSuggestPackage()Ljava/lang/String;

    move-result-object p1

    const-string v2, "searchableInfo.suggestPackage"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lc9/u0;->c(Landroid/database/Cursor;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_1

    iput-object p1, v0, Lc9/i0;->g:Landroid/net/Uri;

    :cond_1
    const-string p1, "suggest_group"

    invoke-static {p0, p1}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    iput-object p1, v0, Lc9/i0;->f:Ljava/lang/String;

    :cond_2
    const-string p1, "suggest_target_type"

    invoke-static {p0, p1}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    iget v5, v0, Lc9/l;->n:I

    if-eqz p1, :cond_4

    iget v6, v0, Lc9/l;->m:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {p1, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    move v6, v5

    :goto_0
    iput v6, v0, Lc9/l;->o:I

    new-array p1, v4, [Lc9/y;

    new-instance v6, Lc9/y;

    invoke-direct {v6}, Lc9/y;-><init>()V

    const-string v7, "android.permission.READ_MEDIA_IMAGES"

    iput-object v7, v6, Lc9/y;->a:Ljava/lang/String;

    aput-object v6, p1, v3

    new-instance v6, Lc9/y;

    invoke-direct {v6}, Lc9/y;-><init>()V

    const-string v7, "android.permission.READ_MEDIA_VIDEO"

    iput-object v7, v6, Lc9/y;->a:Ljava/lang/String;

    aput-object v6, p1, v2

    invoke-static {p1}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v0, Lc9/i0;->k:Ljava/util/List;

    :cond_4
    iget p1, v0, Lc9/l;->o:I

    if-ne p1, v5, :cond_b

    const-string p1, "suggest_text_2"

    invoke-static {p0, p1}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_9

    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v5, "applyFormatter : "

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move p0, v3

    :goto_1
    if-gez p0, :cond_5

    const-string p0, "-:--:--"

    goto/16 :goto_3

    :cond_5
    div-int/lit16 p0, p0, 0x3e8

    rem-int/lit8 p1, p0, 0x3c

    div-int/lit8 v1, p0, 0x3c

    rem-int/lit8 v1, v1, 0x3c

    div-int/lit16 p0, p0, 0xe10

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    new-instance v6, Ljava/util/Formatter;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-direct {v6, v5, v7}, Ljava/util/Formatter;-><init>(Ljava/lang/Appendable;Ljava/util/Locale;)V

    if-nez p0, :cond_8

    const/16 p0, 0xa

    if-ge v1, p0, :cond_6

    new-array p0, v4, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p0, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p0, v2

    const-string p1, "%01d:%02d"

    invoke-virtual {v6, p1, p0}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "formatter.format(\"%01d:%\u2026utes, seconds).toString()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_2

    :cond_6
    if-lt v1, p0, :cond_7

    new-array p0, v4, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p0, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p0, v2

    const-string p1, "%02d:%02d"

    invoke-virtual {v6, p1, p0}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "formatter.format(\"%02d:%\u2026utes, seconds).toString()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    const-string p0, ""

    goto :goto_2

    :cond_8
    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v5, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v5, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v5, v4

    const-string p0, "%02d:%02d:%02d"

    invoke-virtual {v6, p0, v5}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "formatter.format(\"%02d:%\u2026              .toString()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_2
    invoke-virtual {v6}, Ljava/util/Formatter;->close()V

    :goto_3
    iput-object p0, v0, Lc9/l;->p:Ljava/lang/String;

    :cond_9
    iget-object p0, v0, Lc9/i0;->g:Landroid/net/Uri;

    if-eqz p0, :cond_a

    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const v1, 0x10008000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string v1, "video/*"

    invoke-virtual {p1, p0, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_4

    :cond_a
    const/4 p1, 0x0

    :goto_4
    iput-object p1, v0, Lc9/i0;->i:Landroid/content/Intent;

    :cond_b
    return-object v0
.end method


# virtual methods
.method public e(Landroid/database/Cursor;Landroid/app/SearchableInfo;)Lc9/i0;
    .locals 0

    const-string p0, "searchableInfo"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lc9/g;

    invoke-direct {p0}, Lc9/g;-><init>()V

    const-string p2, "suggest_text_1"

    invoke-static {p1, p2}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    iput-object p2, p0, Lc9/i0;->a:Ljava/lang/String;

    :cond_0
    const-string p2, "suggest_text_3"

    invoke-static {p1, p2}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_1

    iput-object p2, p0, Lc9/g;->m:Ljava/lang/String;

    :cond_1
    const-string p2, "suggest_text_4"

    invoke-static {p1, p2}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    iput-object p2, p0, Lc9/g;->n:Ljava/lang/String;

    :cond_2
    const-string p2, "suggest_text_5"

    invoke-static {p1, p2}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_3

    iput-object p2, p0, Lc9/g;->o:Ljava/lang/String;

    :cond_3
    const-string p2, "suggest_group"

    invoke-static {p1, p2}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_4

    iput-object p2, p0, Lc9/i0;->f:Ljava/lang/String;

    :cond_4
    const-string p2, "suggest_target_type"

    invoke-static {p1, p2}, Lc9/u0;->b(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5

    iput-object p1, p0, Lc9/g;->p:Ljava/lang/String;

    :cond_5
    return-object p0
.end method
