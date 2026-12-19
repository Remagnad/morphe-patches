.class public final Lcom/honeyspace/ui/common/util/SearchInputFilter;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/InputFilter;


# instance fields
.field private final MAX_NAME_LENGTH:I

.field private final context:Landroid/content/Context;

.field private mTextLimitToast:Landroid/widget/Toast;

.field private maxLength:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/SearchInputFilter;->context:Landroid/content/Context;

    const/16 p1, 0x1e

    iput p1, p0, Lcom/honeyspace/ui/common/util/SearchInputFilter;->MAX_NAME_LENGTH:I

    iput p1, p0, Lcom/honeyspace/ui/common/util/SearchInputFilter;->maxLength:I

    return-void
.end method

.method private final makeTextLimitToast()V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/SearchInputFilter;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$string;->character_exceedded:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    iget v3, p0, Lcom/honeyspace/ui/common/util/SearchInputFilter;->MAX_NAME_LENGTH:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "context.resources.getStr\u2026MAX_NAME_LENGTH\n        )"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/util/SearchInputFilter;->context:Landroid/content/Context;

    invoke-static {v1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/util/SearchInputFilter;->mTextLimitToast:Landroid/widget/Toast;

    return-void
.end method

.method private final removeBrokenEmojiChar(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const-string v0, ""

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v1, 0x1

    sub-int/2addr p0, v1

    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {p1, v3, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string p0, "this as java.lang.String\u2026ing(startIndex, endIndex)"

    invoke-static {p1, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    return-object v0

    :cond_2
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string p0, "this as java.lang.String).substring(startIndex)"

    invoke-static {p1, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_3
    return-object p1
.end method

.method private final showTextLimitMessage()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/SearchInputFilter;->mTextLimitToast:Landroid/widget/Toast;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/SearchInputFilter;->makeTextLimitToast()V

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/util/SearchInputFilter;->mTextLimitToast:Landroid/widget/Toast;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_1
    return-void
.end method


# virtual methods
.method public filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .locals 1

    const-string v0, "source"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dest"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lcom/honeyspace/ui/common/util/SearchInputFilter;->maxLength:I

    invoke-interface {p4}, Ljava/lang/CharSequence;->length()I

    move-result p4

    sub-int/2addr p6, p5

    sub-int/2addr p4, p6

    sub-int/2addr v0, p4

    const/4 p4, 0x1

    const/4 p5, 0x0

    if-nez v0, :cond_1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p6

    if-lez p6, :cond_0

    move p6, p4

    goto :goto_0

    :cond_0
    move p6, p5

    :goto_0
    if-eqz p6, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/SearchInputFilter;->showTextLimitMessage()V

    :cond_1
    if-gtz v0, :cond_2

    const-string p0, ""

    goto :goto_2

    :cond_2
    sub-int/2addr p3, p2

    if-lt v0, p3, :cond_3

    const/4 p0, 0x0

    goto :goto_2

    :cond_3
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p3

    if-lez p3, :cond_4

    goto :goto_1

    :cond_4
    move p4, p5

    :goto_1
    if-eqz p4, :cond_5

    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/SearchInputFilter;->showTextLimitMessage()V

    :cond_5
    add-int/2addr v0, p2

    invoke-interface {p1, p2, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/util/SearchInputFilter;->removeBrokenEmojiChar(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_2
    return-object p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/SearchInputFilter;->context:Landroid/content/Context;

    return-object p0
.end method
