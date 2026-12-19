.class public Lf8/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lf8/d;


# static fields
.field public static d:Landroid/icu/text/AlphabeticIndex$ImmutableIndex;

.field public static final e:Ljava/util/Locale;

.field public static final f:Ljava/util/Locale;

.field public static final g:Ljava/util/Locale;

.field public static final h:Ljava/util/Locale;

.field public static final i:Ljava/util/Locale;

.field public static final j:Ljava/util/Locale;

.field public static final k:Ljava/util/Locale;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/Locale;

    const-string v1, "ar"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lf8/a;->e:Ljava/util/Locale;

    new-instance v0, Ljava/util/Locale;

    const-string v1, "el"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lf8/a;->f:Ljava/util/Locale;

    new-instance v0, Ljava/util/Locale;

    const-string v1, "he"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lf8/a;->g:Ljava/util/Locale;

    new-instance v0, Ljava/util/Locale;

    const-string v1, "sr"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lf8/a;->h:Ljava/util/Locale;

    new-instance v0, Ljava/util/Locale;

    const-string v1, "uk"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lf8/a;->i:Ljava/util/Locale;

    new-instance v0, Ljava/util/Locale;

    const-string v1, "th"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lf8/a;->j:Ljava/util/Locale;

    new-instance v0, Ljava/util/Locale;

    const-string v1, "hi"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lf8/a;->k:Ljava/util/Locale;

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Lf8/a;->d()Landroid/icu/text/AlphabeticIndex;

    move-result-object v0

    invoke-virtual {v0}, Landroid/icu/text/AlphabeticIndex;->getUnderflowLabel()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lf8/a;->a:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/icu/text/AlphabeticIndex;->getOverflowLabel()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lf8/a;->b:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/icu/text/AlphabeticIndex;->getInflowLabel()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lf8/a;->c:Ljava/lang/String;

    invoke-static {}, Landroid/os/LocaleList;->getDefault()Landroid/os/LocaleList;

    move-result-object p0

    const-string v1, "getDefault()"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/LocaleList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-le v1, v3, :cond_0

    invoke-virtual {p0}, Landroid/os/LocaleList;->size()I

    move-result v1

    move v4, v2

    :goto_0
    if-ge v4, v1, :cond_0

    new-array v5, v3, [Ljava/util/Locale;

    invoke-virtual {p0, v4}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-virtual {v0, v5}, Landroid/icu/text/AlphabeticIndex;->addLabels([Ljava/util/Locale;)Landroid/icu/text/AlphabeticIndex;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/16 p0, 0x190

    invoke-virtual {v0, p0}, Landroid/icu/text/AlphabeticIndex;->setMaxLabelCount(I)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-array v0, v3, [Ljava/util/Locale;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    aput-object v1, v0, v2

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels([Ljava/util/Locale;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-array v0, v3, [Ljava/util/Locale;

    sget-object v1, Ljava/util/Locale;->JAPANESE:Ljava/util/Locale;

    aput-object v1, v0, v2

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels([Ljava/util/Locale;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-array v0, v3, [Ljava/util/Locale;

    sget-object v1, Ljava/util/Locale;->KOREAN:Ljava/util/Locale;

    aput-object v1, v0, v2

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels([Ljava/util/Locale;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-array v0, v3, [Ljava/util/Locale;

    sget-object v1, Lf8/a;->j:Ljava/util/Locale;

    aput-object v1, v0, v2

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels([Ljava/util/Locale;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-array v0, v3, [Ljava/util/Locale;

    sget-object v1, Lf8/a;->e:Ljava/util/Locale;

    aput-object v1, v0, v2

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels([Ljava/util/Locale;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-array v0, v3, [Ljava/util/Locale;

    sget-object v1, Lf8/a;->g:Ljava/util/Locale;

    aput-object v1, v0, v2

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels([Ljava/util/Locale;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-array v0, v3, [Ljava/util/Locale;

    sget-object v1, Lf8/a;->f:Ljava/util/Locale;

    aput-object v1, v0, v2

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels([Ljava/util/Locale;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-array v0, v3, [Ljava/util/Locale;

    sget-object v1, Lf8/a;->i:Ljava/util/Locale;

    aput-object v1, v0, v2

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels([Ljava/util/Locale;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-array v0, v3, [Ljava/util/Locale;

    sget-object v1, Lf8/a;->k:Ljava/util/Locale;

    aput-object v1, v0, v2

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels([Ljava/util/Locale;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0xae0

    invoke-direct {v0, v1, v1}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0xe40

    const/16 v4, 0xe45

    invoke-direct {v0, v1, v4}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x621

    const/16 v4, 0x626

    invoke-direct {v0, v1, v4}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x1101

    invoke-direct {v0, v1, v1}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x1104

    invoke-direct {v0, v1, v1}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x1108

    invoke-direct {v0, v1, v1}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x110a

    invoke-direct {v0, v1, v1}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x110d

    invoke-direct {v0, v1, v1}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x1780

    const/16 v4, 0x17dd

    invoke-direct {v0, v1, v4}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x17e0

    const/16 v4, 0x17e9

    invoke-direct {v0, v1, v4}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x17f0

    const/16 v4, 0x17f9

    invoke-direct {v0, v1, v4}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x3131

    invoke-direct {v0, v1, v1}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x3134

    invoke-direct {v0, v1, v1}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x3137

    invoke-direct {v0, v1, v1}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x3139

    invoke-direct {v0, v1, v1}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x3141

    const/16 v4, 0x3142

    invoke-direct {v0, v1, v4}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x3145

    invoke-direct {v0, v1, v1}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x3147

    const/16 v4, 0x3148

    invoke-direct {v0, v1, v4}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-instance v0, Landroid/icu/text/UnicodeSet;

    const/16 v1, 0x314a

    const/16 v4, 0x314e

    invoke-direct {v0, v1, v4}, Landroid/icu/text/UnicodeSet;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    new-array v0, v3, [Ljava/util/Locale;

    sget-object v1, Lf8/a;->h:Ljava/util/Locale;

    aput-object v1, v0, v2

    invoke-virtual {p0, v0}, Landroid/icu/text/AlphabeticIndex;->addLabels([Ljava/util/Locale;)Landroid/icu/text/AlphabeticIndex;

    move-result-object p0

    invoke-virtual {p0}, Landroid/icu/text/AlphabeticIndex;->buildImmutableIndex()Landroid/icu/text/AlphabeticIndex$ImmutableIndex;

    move-result-object p0

    const-string v0, "ai.setMaxLabelCount(400)\u2026   .buildImmutableIndex()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p0, Lf8/a;->d:Landroid/icu/text/AlphabeticIndex$ImmutableIndex;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Ljava/util/Iterator;
    .locals 0

    const-string p0, "name"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public b(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const-string v0, "name"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0xa0

    int-to-char v0, v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    invoke-static {p1, v0, v1}, Ldn/n;->y0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldn/n;->K0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldn/n;->s0(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lf8/a;->d:Landroid/icu/text/AlphabeticIndex$ImmutableIndex;

    const/4 v1, 0x0

    const-string v2, "mAlphabeticIndex"

    if-eqz p1, :cond_6

    invoke-virtual {p1, v0}, Landroid/icu/text/AlphabeticIndex$ImmutableIndex;->getBucketIndex(Ljava/lang/CharSequence;)I

    move-result p1

    const-string v3, "(this as java.lang.Strin\u2026ing(startIndex, endIndex)"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ltz p1, :cond_4

    sget-object v6, Lf8/a;->d:Landroid/icu/text/AlphabeticIndex$ImmutableIndex;

    if-eqz v6, :cond_3

    invoke-virtual {v6, p1}, Landroid/icu/text/AlphabeticIndex$ImmutableIndex;->getBucket(I)Landroid/icu/text/AlphabeticIndex$Bucket;

    move-result-object p1

    invoke-virtual {p1}, Landroid/icu/text/AlphabeticIndex$Bucket;->getLabel()Ljava/lang/String;

    move-result-object p1

    const-string v1, "mAlphabeticIndex.getBucket(bucketIndex).label"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    move v1, v4

    goto :goto_0

    :cond_1
    move v1, v5

    :goto_0
    if-nez v1, :cond_2

    iget-object v1, p0, Lf8/a;->a:Ljava/lang/String;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object p0, p0, Lf8/a;->b:Ljava/lang/String;

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    :cond_2
    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_5
    :goto_1
    return-object p1

    :cond_6
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public c(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const-string p0, "name"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public d()Landroid/icu/text/AlphabeticIndex;
    .locals 1

    new-instance p0, Landroid/icu/text/AlphabeticIndex;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/icu/text/AlphabeticIndex;-><init>(Ljava/util/Locale;)V

    return-object p0
.end method
