.class public final Lcom/honeyspace/ui/common/util/LocaleUtils$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/util/LocaleUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/LocaleUtils$Companion;-><init>()V

    return-void
.end method

.method private final getInstance()Lcom/honeyspace/ui/common/util/LocaleUtils;
    .locals 2

    invoke-static {}, Lcom/honeyspace/ui/common/util/LocaleUtils;->access$getInstance$cp()Lcom/honeyspace/ui/common/util/LocaleUtils;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    invoke-static {}, Lcom/honeyspace/ui/common/util/LocaleUtils;->access$getLocale$cp()Ljava/util/Locale;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {p0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_0
    const-string p0, "locale"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    new-instance p0, Lcom/honeyspace/ui/common/util/LocaleUtils;

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/util/LocaleUtils;-><init>(Lkotlin/jvm/internal/f;)V

    invoke-static {p0}, Lcom/honeyspace/ui/common/util/LocaleUtils;->access$setInstance$cp(Lcom/honeyspace/ui/common/util/LocaleUtils;)V

    :cond_2
    invoke-static {}, Lcom/honeyspace/ui/common/util/LocaleUtils;->access$getInstance$cp()Lcom/honeyspace/ui/common/util/LocaleUtils;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final compareChineseTitle(Ljava/lang/String;Ljava/lang/String;)I
    .locals 4

    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v0

    const-string v1, "getInstance()"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, ""

    if-nez p1, :cond_0

    move-object v2, v1

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    if-nez p2, :cond_1

    move-object p2, v1

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/util/LocaleUtils$Companion;->get()Lcom/honeyspace/ui/common/util/LocaleUtils;

    move-result-object v1

    const/4 v3, 0x1

    if-eqz v1, :cond_3

    invoke-virtual {v1, p1, v3}, Lcom/honeyspace/ui/common/util/LocaleUtils;->makeSectionString(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, p1

    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/util/LocaleUtils$Companion;->get()Lcom/honeyspace/ui/common/util/LocaleUtils;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0, p2, v3}, Lcom/honeyspace/ui/common/util/LocaleUtils;->makeSectionString(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_4

    goto :goto_2

    :cond_4
    move-object p2, p0

    :cond_5
    :goto_2
    invoke-virtual {v0, v2, p2}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_6

    invoke-virtual {v0, v2, p2}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    :cond_6
    return p0
.end method

.method public final declared-synchronized get()Lcom/honeyspace/ui/common/util/LocaleUtils;
    .locals 1

    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/LocaleUtils$Companion;->getInstance()Lcom/honeyspace/ui/common/util/LocaleUtils;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final isChinesePinyinSortingOnApps()Z
    .locals 1

    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "zh_CN_#Hans"

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
