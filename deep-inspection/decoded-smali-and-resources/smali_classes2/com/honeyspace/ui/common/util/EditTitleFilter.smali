.class public final Lcom/honeyspace/ui/common/util/EditTitleFilter;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field private static final ALPHANUMERIC_SUPPLEMENT_END:I = 0x1f1ff

.field private static final ALPHANUMERIC_SUPPLEMENT_START:I = 0x1f100

.field private static final HIGH_SURROGATE_END:I = 0xdbff

.field private static final HIGH_SURROGATE_START:I = 0xd800

.field public static final INSTANCE:Lcom/honeyspace/ui/common/util/EditTitleFilter;

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/util/EditTitleFilter;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/util/EditTitleFilter;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/util/EditTitleFilter;->INSTANCE:Lcom/honeyspace/ui/common/util/EditTitleFilter;

    const-string v0, "EditTitleFilter"

    sput-object v0, Lcom/honeyspace/ui/common/util/EditTitleFilter;->tag:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(ILandroid/content/Context;Landroid/view/View;ZLjava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .locals 0

    invoke-static/range {p0 .. p9}, Lcom/honeyspace/ui/common/util/EditTitleFilter;->getFilter$lambda$1(ILandroid/content/Context;Landroid/view/View;ZLjava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getFilter$default(Lcom/honeyspace/ui/common/util/EditTitleFilter;Landroid/content/Context;Landroid/view/View;IZILjava/lang/Object;)[Landroid/text/InputFilter;
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/util/EditTitleFilter;->getFilter(Landroid/content/Context;Landroid/view/View;IZ)[Landroid/text/InputFilter;

    move-result-object p0

    return-object p0
.end method

.method private static final getFilter$lambda$1(ILandroid/content/Context;Landroid/view/View;ZLjava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .locals 5

    const-string v0, "$context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p5, :cond_0

    if-nez p6, :cond_0

    return-object v0

    :cond_0
    invoke-interface {p7}, Ljava/lang/CharSequence;->length()I

    move-result p7

    sub-int v1, p9, p8

    sub-int/2addr p7, v1

    sub-int p7, p0, p7

    const-string v1, ""

    if-gtz p7, :cond_1

    sget-object p4, Lcom/honeyspace/ui/common/util/EditTitleFilter;->INSTANCE:Lcom/honeyspace/ui/common/util/EditTitleFilter;

    invoke-direct {p4, p1, p2, p0, p3}, Lcom/honeyspace/ui/common/util/EditTitleFilter;->showTextFilterMessage(Landroid/content/Context;Landroid/view/View;IZ)V

    return-object v1

    :cond_1
    const/4 v2, 0x1

    if-ne p7, v2, :cond_3

    sub-int v3, p6, p5

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3

    sget-object p6, Lcom/honeyspace/ui/common/util/EditTitleFilter;->INSTANCE:Lcom/honeyspace/ui/common/util/EditTitleFilter;

    invoke-direct {p6, p1, p2, p0, p3}, Lcom/honeyspace/ui/common/util/EditTitleFilter;->showTextFilterMessage(Landroid/content/Context;Landroid/view/View;IZ)V

    add-int/2addr p7, p5

    invoke-interface {p4}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-ne p1, v4, :cond_2

    add-int/lit8 p1, p0, -0x1

    if-ne p8, p1, :cond_2

    if-ne p9, p0, :cond_2

    invoke-interface {p4, p5, p7}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v1

    :cond_3
    sub-int/2addr p6, p5

    if-lt p7, p6, :cond_4

    return-object v0

    :cond_4
    if-ge p7, p6, :cond_a

    sget-object p6, Lcom/honeyspace/ui/common/util/EditTitleFilter;->INSTANCE:Lcom/honeyspace/ui/common/util/EditTitleFilter;

    invoke-direct {p6, p1, p2, p0, p3}, Lcom/honeyspace/ui/common/util/EditTitleFilter;->showTextFilterMessage(Landroid/content/Context;Landroid/view/View;IZ)V

    add-int/2addr p7, p5

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    add-int/lit8 p2, p7, -0x1

    invoke-virtual {p1, p2}, Ljava/lang/String;->codePointAt(I)I

    move-result p1

    const/16 p2, 0x39

    invoke-static {p1, p2}, Landroid/icu/lang/UCharacter;->hasBinaryProperty(II)Z

    move-result p1

    if-eqz p1, :cond_5

    add-int/lit8 p7, p7, -0x1

    :cond_5
    invoke-static {p4}, Ldn/n;->m0(Ljava/lang/CharSequence;)Lan/c;

    move-result-object p1

    instance-of p2, p1, Ljava/util/Collection;

    const/4 p3, 0x0

    if-eqz p2, :cond_7

    move-object p2, p1

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_7

    :cond_6
    move v2, p3

    goto :goto_0

    :cond_7
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    move-object p2, p1

    check-cast p2, Lnm/t;

    invoke-virtual {p2}, Lnm/t;->a()I

    move-result p2

    sget-object p6, Lcom/honeyspace/ui/common/util/EditTitleFilter;->INSTANCE:Lcom/honeyspace/ui/common/util/EditTitleFilter;

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p8

    invoke-virtual {p8, p2}, Ljava/lang/String;->codePointAt(I)I

    move-result p2

    invoke-direct {p6, p2}, Lcom/honeyspace/ui/common/util/EditTitleFilter;->isEnclosedAlphanumeric(I)Z

    move-result p2

    if-eqz p2, :cond_8

    :goto_0
    if-eqz v2, :cond_9

    return-object v1

    :cond_9
    sget-object p1, Lcom/honeyspace/ui/common/util/EditTitleFilter;->INSTANCE:Lcom/honeyspace/ui/common/util/EditTitleFilter;

    invoke-direct {p1, p4, p0, p5, p7}, Lcom/honeyspace/ui/common/util/EditTitleFilter;->subSequenceSafely(Ljava/lang/CharSequence;III)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    :cond_a
    return-object v0
.end method

.method private final getSIPHeight(Landroid/content/Context;)I
    .locals 5

    const-string v0, "Failed to invoke : "

    const-string v1, "input_method"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    const-string v4, "getInputMethodWindowVisibleHeight"

    invoke-virtual {v1, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    :try_start_0
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :catch_2
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return v2
.end method

.method private final isEnclosedAlphanumeric(I)Z
    .locals 1

    const p0, 0x1f100

    const/4 v0, 0x0

    if-gt p0, p1, :cond_0

    const p0, 0x1f200

    if-ge p1, p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private final isHighSurrogate(I)Z
    .locals 1

    const p0, 0xd800

    const/4 v0, 0x0

    if-gt p0, p1, :cond_0

    const p0, 0xdc00

    if-ge p1, p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private final isLandscape(Landroid/content/Context;)Z
    .locals 0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 p1, 0x2

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final showTextFilterMessage(Landroid/content/Context;Landroid/view/View;IZ)V
    .locals 1

    const/4 p0, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    sget p2, Lcom/honeyspace/ui/common/R$string;->max_characters_available:I

    new-array p0, p0, [Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, p0, v0

    invoke-virtual {p1, p2, p0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_0
    sget p4, Lcom/honeyspace/ui/common/R$string;->max_characters_available:I

    new-array p0, p0, [Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, p0, v0

    invoke-virtual {p1, p4, p0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p3, 0x0

    invoke-static {p3, p2, p0}, Lx6/o;->g(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Lx6/o;

    move-result-object p0

    iget-object p2, p0, Lx6/m;->c:Lx6/l;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    const-string p4, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {p3, p4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 p4, 0x11

    iput p4, p3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    sget-object p3, Lcom/honeyspace/ui/common/util/EditTitleFilter;->INSTANCE:Lcom/honeyspace/ui/common/util/EditTitleFilter;

    invoke-direct {p3, p1}, Lcom/honeyspace/ui/common/util/EditTitleFilter;->getSIPHeight(Landroid/content/Context;)I

    move-result p4

    invoke-direct {p3, p1}, Lcom/honeyspace/ui/common/util/EditTitleFilter;->isLandscape(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    if-lez p4, :cond_1

    div-int/lit8 p4, p4, 0x2

    invoke-virtual {p2, v0, v0, v0, p4}, Landroid/view/View;->setPadding(IIII)V

    :cond_1
    invoke-virtual {p0}, Lx6/o;->h()V

    :goto_0
    return-void
.end method

.method private final subSequenceSafely(Ljava/lang/CharSequence;III)Ljava/lang/CharSequence;
    .locals 1

    invoke-interface {p1, p3, p4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    if-ne p2, p4, :cond_0

    sget-object p4, Lcom/honeyspace/ui/common/util/EditTitleFilter;->INSTANCE:Lcom/honeyspace/ui/common/util/EditTitleFilter;

    invoke-static {p0}, Ldn/o;->O0(Ljava/lang/CharSequence;)C

    move-result v0

    invoke-direct {p4, v0}, Lcom/honeyspace/ui/common/util/EditTitleFilter;->isHighSurrogate(I)Z

    move-result p4

    if-eqz p4, :cond_0

    add-int/lit8 p2, p2, -0x1

    invoke-interface {p1, p3, p2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    :cond_0
    return-object p0
.end method


# virtual methods
.method public final getFilter(Landroid/content/Context;Landroid/view/View;IZ)[Landroid/text/InputFilter;
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "view"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x1

    new-array p0, p0, [Landroid/text/InputFilter;

    new-instance v0, Lcom/honeyspace/ui/common/util/c;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/util/c;-><init>(Landroid/content/Context;Landroid/view/View;IZ)V

    const/4 p1, 0x0

    aput-object v0, p0, p1

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/util/EditTitleFilter;->tag:Ljava/lang/String;

    return-object p0
.end method
