.class public final Landroidx/picker/widget/a2;
.super Landroidx/picker/widget/u1;
.source "SourceFile"


# static fields
.field public static final G:[C


# instance fields
.field public final A:I

.field public final B:I

.field public C:I

.field public final D:[Landroid/widget/EditText;

.field public final E:Landroidx/picker/widget/x1;

.field public final F:Landroidx/picker/widget/p0;

.field public d:Z

.field public e:Z

.field public f:Z

.field public g:Z

.field public final h:Landroidx/picker/widget/SeslNumberPicker;

.field public final i:Landroidx/picker/widget/SeslNumberPicker;

.field public final j:Landroidx/picker/widget/SeslNumberPicker;

.field public final k:Landroid/widget/EditText;

.field public final l:Landroid/widget/EditText;

.field public final m:Landroid/widget/TextView;

.field public final n:Landroid/view/View;

.field public final o:Landroid/view/View;

.field public final p:Landroid/view/View;

.field public final q:Landroid/view/View;

.field public final r:Landroid/view/View;

.field public final s:Landroid/widget/LinearLayout;

.field public t:Z

.field public u:Ljava/util/Calendar;

.field public v:Z

.field public w:C

.field public x:Z

.field public y:Z

.field public final z:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x46

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Landroidx/picker/widget/a2;->G:[C

    return-void

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x660s
        0x661s
        0x662s
        0x663s
        0x664s
        0x665s
        0x666s
        0x667s
        0x668s
        0x669s
        0x6f0s
        0x6f1s
        0x6f2s
        0x6f3s
        0x6f4s
        0x6f5s
        0x6f6s
        0x6f7s
        0x6f8s
        0x6f9s
        0x966s
        0x967s
        0x968s
        0x969s
        0x96as
        0x96bs
        0x96cs
        0x96ds
        0x96es
        0x96fs
        0x9e6s
        0x9e7s
        0x9e8s
        0x9e9s
        0x9eas
        0x9ebs
        0x9ecs
        0x9eds
        0x9ees
        0x9efs
        0xce6s
        0xce7s
        0xce8s
        0xce9s
        0xceas
        0xcebs
        0xcecs
        0xceds
        0xcees
        0xcefs
        0x1040s
        0x1041s
        0x1042s
        0x1043s
        0x1044s
        0x1045s
        0x1046s
        0x1047s
        0x1048s
        0x1049s
    .end array-data
.end method

.method public constructor <init>(Landroidx/picker/widget/SeslTimePicker;Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 12

    invoke-direct {p0, p1, p2}, Landroidx/picker/widget/u1;-><init>(Landroidx/picker/widget/SeslTimePicker;Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/picker/widget/a2;->f:Z

    iput-boolean v0, p0, Landroidx/picker/widget/a2;->g:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Landroidx/picker/widget/a2;->t:Z

    iput-boolean v0, p0, Landroidx/picker/widget/a2;->y:Z

    iput v1, p0, Landroidx/picker/widget/a2;->C:I

    const/4 v2, 0x3

    new-array v3, v2, [Landroid/widget/EditText;

    iput-object v3, p0, Landroidx/picker/widget/a2;->D:[Landroid/widget/EditText;

    new-instance v3, Landroidx/picker/widget/x1;

    invoke-direct {v3, p0, v2}, Landroidx/picker/widget/x1;-><init>(Landroidx/picker/widget/a2;I)V

    iput-object v3, p0, Landroidx/picker/widget/a2;->E:Landroidx/picker/widget/x1;

    new-instance v4, Landroidx/picker/widget/p0;

    invoke-direct {v4, v1, p0}, Landroidx/picker/widget/p0;-><init>(ILjava/lang/Object;)V

    iput-object v4, p0, Landroidx/picker/widget/a2;->F:Landroidx/picker/widget/p0;

    sget-object v5, Ls1/a;->f:[I

    const v6, 0x101049d

    invoke-virtual {p2, p3, v5, v6, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p3

    invoke-virtual {p3, v0, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v5

    iput-boolean v5, p0, Landroidx/picker/widget/a2;->z:Z

    invoke-virtual {p3, v1, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    invoke-virtual {p3}, Landroid/content/res/TypedArray;->recycle()V

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p3

    const/4 v7, 0x2

    if-eqz v5, :cond_2

    if-ne v6, v1, :cond_0

    const v5, 0x7f0d01b2

    invoke-virtual {p3, v5, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    goto :goto_0

    :cond_0
    if-ne v6, v7, :cond_1

    const v5, 0x7f0d01b1

    invoke-virtual {p3, v5, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    goto :goto_0

    :cond_1
    const v5, 0x7f0d01b0

    invoke-virtual {p3, v5, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    goto :goto_0

    :cond_2
    const v5, 0x7f0d01b8

    invoke-virtual {p3, v5, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    :goto_0
    const p3, 0x7f0a04ee

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroidx/picker/widget/SeslNumberPicker;

    iput-object p3, p0, Landroidx/picker/widget/a2;->h:Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f130345

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p3, v5}, Landroidx/picker/widget/SeslNumberPicker;->setPickerContentDescription(Ljava/lang/String;)V

    invoke-virtual {p3, v3}, Landroidx/picker/widget/SeslNumberPicker;->setOnEditTextModeChangedListener(Landroidx/picker/widget/t0;)V

    new-instance v3, Landroidx/picker/widget/x1;

    invoke-direct {v3, p0, v0}, Landroidx/picker/widget/x1;-><init>(Landroidx/picker/widget/a2;I)V

    invoke-virtual {p3, v3}, Landroidx/picker/widget/SeslNumberPicker;->setOnValueChangedListener(Landroidx/picker/widget/v0;)V

    const v3, 0x7f0a038a

    invoke-virtual {p3, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    iput-object v5, p0, Landroidx/picker/widget/a2;->k:Landroid/widget/EditText;

    iget-object v6, p3, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {v6}, Landroidx/picker/widget/e1;->m0()V

    const v6, 0x2000005

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setImeOptions(I)V

    invoke-virtual {p3, v7}, Landroidx/picker/widget/SeslNumberPicker;->setMaxInputLength(I)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    const p3, 0x7f0a04ed

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Landroidx/picker/widget/a2;->m:Landroid/widget/TextView;

    const/4 p3, 0x0

    const-string v4, "hm"

    if-eqz p1, :cond_13

    iget-boolean p1, p0, Landroidx/picker/widget/a2;->d:Z

    if-eqz p1, :cond_3

    const-string p1, "Hm"

    goto :goto_1

    :cond_3
    move-object p1, v4

    :goto_1
    iget-object v5, p0, Landroidx/picker/widget/u1;->c:Ljava/util/Locale;

    invoke-static {v5, p1}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    move v5, v0

    move v6, v5

    :goto_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v5, v8, :cond_d

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x20

    if-eq v8, v9, :cond_c

    const/16 v9, 0x27

    if-eq v8, v9, :cond_6

    const/16 v9, 0x48

    if-eq v8, v9, :cond_5

    const/16 v9, 0x4b

    if-eq v8, v9, :cond_5

    const/16 v9, 0x68

    if-eq v8, v9, :cond_5

    const/16 v9, 0x6b

    if-eq v8, v9, :cond_5

    if-nez v6, :cond_4

    goto/16 :goto_5

    :cond_4
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object p1

    goto :goto_6

    :cond_5
    move v6, v1

    goto :goto_5

    :cond_6
    if-nez v6, :cond_7

    goto :goto_5

    :cond_7
    new-instance v6, Landroid/text/SpannableStringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v6, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p1

    if-ge v1, p1, :cond_8

    invoke-virtual {v6, v1}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v5

    if-ne v5, v9, :cond_8

    invoke-virtual {v6, v0, v1}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    move v8, v1

    goto :goto_4

    :cond_8
    invoke-virtual {v6, v0, v1}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    add-int/lit8 p1, p1, -0x1

    move v5, v0

    move v8, v5

    :goto_3
    if-ge v5, p1, :cond_b

    invoke-virtual {v6, v5}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v10

    if-ne v10, v9, :cond_a

    add-int/lit8 v10, v5, 0x1

    if-ge v10, p1, :cond_9

    invoke-virtual {v6, v10}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    move-result v11

    if-ne v11, v9, :cond_9

    invoke-virtual {v6, v5, v10}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    add-int/lit8 p1, p1, -0x1

    add-int/lit8 v8, v8, 0x1

    move v5, v10

    goto :goto_3

    :cond_9
    invoke-virtual {v6, v5, v10}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    goto :goto_4

    :cond_a
    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_b
    :goto_4
    invoke-virtual {v6, v0, v8}, Landroid/text/SpannableStringBuilder;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_6

    :cond_c
    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2

    :cond_d
    const-string p1, ":"

    :goto_6
    iget-object v5, p0, Landroidx/picker/widget/a2;->m:Landroid/widget/TextView;

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v0}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object p1

    const-string v6, "sec-roboto-condensed-light"

    invoke-static {v6, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x22

    if-lt v8, v9, :cond_e

    const-string v8, "sec"

    invoke-static {v8, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    const/16 v9, 0x190

    invoke-static {v8, v9, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v8

    goto :goto_7

    :cond_e
    const-string v8, "sec-roboto-light"

    invoke-static {v8, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    :goto_7
    invoke-virtual {p1, v8}, Landroid/graphics/Typeface;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    invoke-virtual {v6, v8}, Landroid/graphics/Typeface;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto :goto_8

    :cond_f
    const-string p1, "sans-serif-thin"

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    goto :goto_8

    :cond_10
    move-object v6, v8

    :goto_8
    iget-object p1, p0, Landroidx/picker/widget/u1;->b:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v8, "theme_font_clock"

    invoke-static {p1, v8}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_12

    const-string v8, ""

    invoke-virtual {p1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_12

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_11

    :try_start_0
    invoke-static {p1}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_9

    :catch_0
    :cond_11
    move-object p1, p3

    :goto_9
    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_12
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_13
    iget-object p1, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    iget v5, v5, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    const/16 v6, 0x258

    if-lt v5, v6, :cond_14

    const v5, 0x7f070951

    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    iput v5, p0, Landroidx/picker/widget/a2;->A:I

    goto :goto_a

    :cond_14
    int-to-float v5, v5

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    invoke-static {v1, v5, v6}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v5

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v5, v6

    float-to-int v5, v5

    iput v5, p0, Landroidx/picker/widget/a2;->A:I

    :goto_a
    const v5, 0x7f070958

    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    iput v5, p0, Landroidx/picker/widget/a2;->B:I

    iget-object v5, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    const v6, 0x7f0a04f1

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroidx/picker/widget/SeslNumberPicker;

    iput-object v5, p0, Landroidx/picker/widget/a2;->i:Landroidx/picker/widget/SeslNumberPicker;

    iget-object v6, v5, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {v6}, Landroidx/picker/widget/e1;->m0()V

    invoke-virtual {v5, v0}, Landroidx/picker/widget/SeslNumberPicker;->setMinValue(I)V

    const/16 v6, 0x3b

    invoke-virtual {v5, v6}, Landroidx/picker/widget/SeslNumberPicker;->setMaxValue(I)V

    const-wide/16 v8, 0x64

    invoke-virtual {v5, v8, v9}, Landroidx/picker/widget/SeslNumberPicker;->setOnLongPressUpdateInterval(J)V

    invoke-virtual {v5, v1}, Landroidx/picker/widget/SeslNumberPicker;->setSkipValuesOnLongPressEnabled(Z)V

    invoke-static {}, Landroidx/picker/widget/SeslNumberPicker;->getTwoDigitFormatter()Landroidx/picker/widget/s0;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroidx/picker/widget/SeslNumberPicker;->setFormatter(Landroidx/picker/widget/s0;)V

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v8, 0x7f130346

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroidx/picker/widget/SeslNumberPicker;->setPickerContentDescription(Ljava/lang/String;)V

    iget-object v6, p0, Landroidx/picker/widget/a2;->E:Landroidx/picker/widget/x1;

    invoke-virtual {v5, v6}, Landroidx/picker/widget/SeslNumberPicker;->setOnEditTextModeChangedListener(Landroidx/picker/widget/t0;)V

    new-instance v6, Landroidx/picker/widget/x1;

    invoke-direct {v6, p0, v1}, Landroidx/picker/widget/x1;-><init>(Landroidx/picker/widget/a2;I)V

    invoke-virtual {v5, v6}, Landroidx/picker/widget/SeslNumberPicker;->setOnValueChangedListener(Landroidx/picker/widget/v0;)V

    invoke-virtual {v5, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/EditText;

    iput-object v6, p0, Landroidx/picker/widget/a2;->l:Landroid/widget/EditText;

    const v8, 0x2000006

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setImeOptions(I)V

    invoke-virtual {v5, v7}, Landroidx/picker/widget/SeslNumberPicker;->setMaxInputLength(I)V

    iget-object v8, p0, Landroidx/picker/widget/a2;->F:Landroidx/picker/widget/p0;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    new-array v6, v7, [Ljava/lang/String;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget-object p2, p2, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    new-instance v8, Landroid/icu/text/DateFormatSymbols;

    const-class v9, Landroid/icu/util/GregorianCalendar;

    invoke-direct {v8, v9, p2}, Landroid/icu/text/DateFormatSymbols;-><init>(Ljava/lang/Class;Ljava/util/Locale;)V

    invoke-virtual {v8}, Landroid/icu/text/DateFormatSymbols;->getAmPmStrings()[Ljava/lang/String;

    move-result-object p2

    new-array v9, v1, [Ljava/lang/Class;

    const-string v10, "android.icu.text.DateFormatSymbols"

    invoke-static {v10}, Lk9/c;->w(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    aput-object v10, v9, v0

    const-string v10, "com.samsung.sesl.icu.SemDateFormatSymbols"

    const-string v11, "getAmpmNarrowStrings"

    invoke-static {v10, v11, v9}, Lk9/c;->D(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    if-eqz v9, :cond_15

    new-array v10, v1, [Ljava/lang/Object;

    aput-object v8, v10, v0

    invoke-static {p3, v9, v10}, Lk9/c;->m0(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    :cond_15
    instance-of v8, p3, [Ljava/lang/String;

    if-eqz v8, :cond_16

    check-cast p3, [Ljava/lang/String;

    goto :goto_b

    :cond_16
    const-string p3, "SeslLocaleDataReflector"

    const-string v8, "amPm narrow strings failed. Use getAmPmStrings for ampm"

    invoke-static {p3, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p3, Ljava/text/DateFormatSymbols;

    invoke-direct {p3}, Ljava/text/DateFormatSymbols;-><init>()V

    invoke-virtual {p3}, Ljava/text/DateFormatSymbols;->getAmPmStrings()[Ljava/lang/String;

    move-result-object p3

    :goto_b
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v8

    const-string v9, "lo"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_18

    const-string v9, "ar"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_18

    const-string v9, "fa"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_18

    const-string v9, "ur"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_17

    goto :goto_c

    :cond_17
    move v8, v0

    goto :goto_d

    :cond_18
    :goto_c
    move v8, v1

    :goto_d
    if-eqz v8, :cond_19

    aget-object p3, p2, v0

    aput-object p3, v6, v0

    aget-object p2, p2, v1

    aput-object p2, v6, v1

    goto :goto_10

    :cond_19
    aget-object v8, p2, v0

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, 0x4

    if-le v8, v9, :cond_1a

    aget-object v8, p3, v0

    goto :goto_e

    :cond_1a
    aget-object v8, p2, v0

    :goto_e
    aput-object v8, v6, v0

    aget-object v8, p2, v1

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-le v8, v9, :cond_1b

    aget-object p2, p3, v1

    goto :goto_f

    :cond_1b
    aget-object p2, p2, v1

    :goto_f
    aput-object p2, v6, v1

    :goto_10
    iget-object p2, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    const p3, 0x7f0a04eb

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iget-object p3, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    const v8, 0x7f0a04d9

    invoke-virtual {p3, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Landroidx/picker/widget/a2;->o:Landroid/view/View;

    iget-object p3, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    const v8, 0x7f0a04d8

    invoke-virtual {p3, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Landroidx/picker/widget/a2;->p:Landroid/view/View;

    iget-object v8, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    const v9, 0x7f0a04f2

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    iput-object v8, p0, Landroidx/picker/widget/a2;->r:Landroid/view/View;

    iget-object v8, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    const v9, 0x7f0a04f3

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    iput-object v8, p0, Landroidx/picker/widget/a2;->q:Landroid/view/View;

    iget-object v8, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    const v9, 0x7f0a04ef

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout;

    iput-object v8, p0, Landroidx/picker/widget/a2;->s:Landroid/widget/LinearLayout;

    iget-object v8, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    const v9, 0x7f0a04ec

    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    iput-object v8, p0, Landroidx/picker/widget/a2;->n:Landroid/view/View;

    check-cast p2, Landroidx/picker/widget/SeslNumberPicker;

    iput-object p2, p0, Landroidx/picker/widget/a2;->j:Landroidx/picker/widget/SeslNumberPicker;

    iget-object v9, p2, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {v9}, Landroidx/picker/widget/e1;->R()V

    invoke-virtual {p2, v0}, Landroidx/picker/widget/SeslNumberPicker;->setMinValue(I)V

    invoke-virtual {p2, v1}, Landroidx/picker/widget/SeslNumberPicker;->setMaxValue(I)V

    invoke-virtual {p2, v6}, Landroidx/picker/widget/SeslNumberPicker;->setDisplayedValues([Ljava/lang/String;)V

    new-instance v9, Landroidx/picker/widget/x1;

    invoke-direct {v9, p0, v7}, Landroidx/picker/widget/x1;-><init>(Landroidx/picker/widget/a2;I)V

    invoke-virtual {p2, v9}, Landroidx/picker/widget/SeslNumberPicker;->setOnValueChangedListener(Landroidx/picker/widget/v0;)V

    invoke-virtual {p2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setInputType(I)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setCursorVisible(Z)V

    invoke-virtual {v3, v0}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v3, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    aget-object v3, v6, v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->getDirectionality(C)B

    move-result v3

    if-eq v3, v1, :cond_1d

    if-ne v3, v7, :cond_1c

    goto :goto_11

    :cond_1c
    move v3, v0

    goto :goto_12

    :cond_1d
    :goto_11
    move v3, v1

    :goto_12
    iget-object v6, p0, Landroidx/picker/widget/u1;->c:Ljava/util/Locale;

    invoke-virtual {v6, v6}, Ljava/util/Locale;->getDisplayName(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->getDirectionality(C)B

    move-result v6

    if-eq v6, v1, :cond_1f

    if-ne v6, v7, :cond_1e

    goto :goto_13

    :cond_1e
    move v6, v0

    goto :goto_14

    :cond_1f
    :goto_13
    move v6, v1

    :goto_14
    iget-object v9, p0, Landroidx/picker/widget/u1;->c:Ljava/util/Locale;

    invoke-static {v9, v4}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v9, "a"

    invoke-virtual {v4, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_20

    if-eq v6, v3, :cond_21

    :cond_20
    if-nez v4, :cond_23

    if-eq v6, v3, :cond_23

    :cond_21
    iget-object v3, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    const v4, 0x7f0a04f0

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {v3, v8}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-boolean v4, p0, Landroidx/picker/widget/a2;->z:Z

    if-eqz v4, :cond_22

    invoke-virtual {v3, p3}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p3

    add-int/2addr p3, v1

    goto :goto_15

    :cond_22
    move p3, v1

    :goto_15
    invoke-virtual {v3, v8, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    invoke-virtual {v3, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    :cond_23
    invoke-virtual {p0}, Landroidx/picker/widget/a2;->d()V

    invoke-virtual {p0}, Landroidx/picker/widget/a2;->k()V

    invoke-virtual {p0}, Landroidx/picker/widget/a2;->j()V

    iget-object p3, p0, Landroidx/picker/widget/a2;->u:Ljava/util/Calendar;

    if-eqz p3, :cond_24

    const/16 v3, 0xb

    invoke-virtual {p3, v3}, Ljava/util/Calendar;->get(I)I

    move-result p3

    invoke-virtual {p0, p3}, Landroidx/picker/widget/a2;->f(I)V

    iget-object p3, p0, Landroidx/picker/widget/a2;->u:Ljava/util/Calendar;

    const/16 v3, 0xc

    invoke-virtual {p3, v3}, Ljava/util/Calendar;->get(I)I

    move-result p3

    invoke-virtual {p0, p3}, Landroidx/picker/widget/a2;->h(I)V

    :cond_24
    iget-boolean p3, p0, Landroidx/picker/widget/a2;->t:Z

    if-nez p3, :cond_26

    invoke-virtual {v5, v0}, Landroidx/picker/widget/SeslNumberPicker;->setEnabled(Z)V

    iget-object p3, p0, Landroidx/picker/widget/a2;->m:Landroid/widget/TextView;

    if-eqz p3, :cond_25

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_25
    iget-object p3, p0, Landroidx/picker/widget/a2;->h:Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p3, v0}, Landroidx/picker/widget/SeslNumberPicker;->setEnabled(Z)V

    invoke-virtual {p2, v0}, Landroidx/picker/widget/SeslNumberPicker;->setEnabled(Z)V

    iput-boolean v0, p0, Landroidx/picker/widget/a2;->t:Z

    :cond_26
    iget-object p2, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    invoke-virtual {p2}, Landroid/view/View;->getImportantForAccessibility()I

    move-result p2

    if-nez p2, :cond_27

    iget-object p2, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    invoke-virtual {p2, v1}, Landroid/view/View;->setImportantForAccessibility(I)V

    :cond_27
    iget-object p2, p0, Landroidx/picker/widget/a2;->h:Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p2}, Landroidx/picker/widget/SeslNumberPicker;->getEditText()Landroid/widget/EditText;

    move-result-object p2

    iget-object p3, p0, Landroidx/picker/widget/a2;->D:[Landroid/widget/EditText;

    aput-object p2, p3, v0

    invoke-virtual {v5}, Landroidx/picker/widget/SeslNumberPicker;->getEditText()Landroid/widget/EditText;

    move-result-object p2

    aput-object p2, p3, v1

    aget-object p2, p3, v0

    new-instance v3, Landroidx/picker/widget/z1;

    invoke-direct {v3, p0, v0}, Landroidx/picker/widget/z1;-><init>(Landroidx/picker/widget/a2;I)V

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    aget-object p2, p3, v1

    new-instance v3, Landroidx/picker/widget/z1;

    invoke-direct {v3, p0, v1}, Landroidx/picker/widget/z1;-><init>(Landroidx/picker/widget/a2;I)V

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    aget-object p2, p3, v0

    new-instance v3, Landroidx/picker/widget/q0;

    invoke-direct {v3, v7, p0}, Landroidx/picker/widget/q0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, v3}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    aget-object p2, p3, v1

    new-instance p3, Landroidx/picker/widget/q0;

    invoke-direct {p3, v7, p0}, Landroidx/picker/widget/q0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-boolean p2, p0, Landroidx/picker/widget/a2;->z:Z

    if-eqz p2, :cond_28

    const p2, 0x7f070921

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x43200000    # 160.0f

    mul-float/2addr p2, p3

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float p1, p1

    div-float/2addr p2, p1

    invoke-virtual {p0, p2, v0}, Landroidx/picker/widget/a2;->i(FI)V

    invoke-virtual {p0, p2, v1}, Landroidx/picker/widget/a2;->i(FI)V

    invoke-virtual {p0, p2, v2}, Landroidx/picker/widget/a2;->i(FI)V

    invoke-virtual {p0, p2, v7}, Landroidx/picker/widget/a2;->i(FI)V

    :cond_28
    return-void
.end method

.method public static b(Landroidx/picker/widget/a2;)V
    .locals 5

    iget-object v0, p0, Landroidx/picker/widget/u1;->b:Landroid/content/Context;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_1

    iget-object v1, p0, Landroidx/picker/widget/a2;->k:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v2

    const/4 v3, 0x0

    iget-object v4, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    if-eqz v2, :cond_0

    invoke-virtual {v4}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    invoke-virtual {v0, p0, v3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->clearFocus()V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroidx/picker/widget/a2;->l:Landroid/widget/EditText;

    invoke-virtual {v0, p0}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v4}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->clearFocus()V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public final a(Ljava/util/Locale;)V
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/u1;->c:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iput-object p1, p0, Landroidx/picker/widget/u1;->c:Ljava/util/Locale;

    :goto_0
    invoke-static {p1}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/a2;->u:Ljava/util/Calendar;

    return-void
.end method

.method public final c()I
    .locals 2

    iget-object v0, p0, Landroidx/picker/widget/a2;->h:Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v0}, Landroidx/picker/widget/SeslNumberPicker;->getValue()I

    move-result v0

    iget-boolean v1, p0, Landroidx/picker/widget/a2;->d:Z

    if-eqz v1, :cond_0

    return v0

    :cond_0
    iget-boolean p0, p0, Landroidx/picker/widget/a2;->e:Z

    if-eqz p0, :cond_1

    rem-int/lit8 v0, v0, 0xc

    return v0

    :cond_1
    rem-int/lit8 v0, v0, 0xc

    add-int/lit8 v0, v0, 0xc

    return v0
.end method

.method public final d()V
    .locals 5

    iget-object v0, p0, Landroidx/picker/widget/u1;->c:Ljava/util/Locale;

    iget-boolean v1, p0, Landroidx/picker/widget/a2;->d:Z

    if-eqz v1, :cond_0

    const-string v1, "Hm"

    goto :goto_0

    :cond_0
    const-string v1, "hm"

    :goto_0
    invoke-static {v0, v1}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    iput-boolean v2, p0, Landroidx/picker/widget/a2;->v:Z

    :goto_1
    if-ge v2, v1, :cond_3

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x48

    if-eq v3, v4, :cond_2

    const/16 v4, 0x68

    if-eq v3, v4, :cond_2

    const/16 v4, 0x4b

    if-eq v3, v4, :cond_2

    const/16 v4, 0x6b

    if-ne v3, v4, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    iput-char v3, p0, Landroidx/picker/widget/a2;->w:C

    const/4 v4, 0x1

    add-int/2addr v2, v4

    if-ge v2, v1, :cond_3

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v3, v0, :cond_3

    iput-boolean v4, p0, Landroidx/picker/widget/a2;->v:Z

    :cond_3
    return-void
.end method

.method public final e(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 4

    iget-boolean v0, p0, Landroidx/picker/widget/a2;->d:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x81

    goto :goto_0

    :cond_0
    const/16 v0, 0x41

    :goto_0
    iget-object v1, p0, Landroidx/picker/widget/a2;->u:Ljava/util/Calendar;

    const/16 v2, 0xb

    invoke-virtual {p0}, Landroidx/picker/widget/a2;->c()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    iget-object v1, p0, Landroidx/picker/widget/a2;->u:Ljava/util/Calendar;

    iget-object v2, p0, Landroidx/picker/widget/a2;->i:Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v2}, Landroidx/picker/widget/SeslNumberPicker;->getValue()I

    move-result v2

    const/16 v3, 0xc

    invoke-virtual {v1, v3, v2}, Ljava/util/Calendar;->set(II)V

    iget-object v1, p0, Landroidx/picker/widget/a2;->u:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    iget-object p0, p0, Landroidx/picker/widget/u1;->b:Landroid/content/Context;

    invoke-static {p0, v1, v2, v0}, Landroid/text/format/DateUtils;->formatDateTime(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final f(I)V
    .locals 2

    invoke-virtual {p0}, Landroidx/picker/widget/a2;->c()I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Landroidx/picker/widget/a2;->d:Z

    if-nez v0, :cond_3

    const/16 v0, 0xc

    if-lt p1, v0, :cond_1

    const/4 v1, 0x0

    iput-boolean v1, p0, Landroidx/picker/widget/a2;->e:Z

    if-le p1, v0, :cond_2

    add-int/lit8 p1, p1, -0xc

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroidx/picker/widget/a2;->e:Z

    if-nez p1, :cond_2

    move p1, v0

    :cond_2
    :goto_0
    invoke-virtual {p0}, Landroidx/picker/widget/a2;->j()V

    :cond_3
    iget-object p0, p0, Landroidx/picker/widget/a2;->h:Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/SeslNumberPicker;->setValue(I)V

    return-void
.end method

.method public final g(Z)V
    .locals 4

    iget-boolean v0, p0, Landroidx/picker/widget/a2;->x:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Landroidx/picker/widget/a2;->x:Z

    iget-object v0, p0, Landroidx/picker/widget/u1;->b:Landroid/content/Context;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Landroidx/picker/widget/a2;->h:Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v1, p1}, Landroidx/picker/widget/SeslNumberPicker;->setEditTextMode(Z)V

    iget-object v1, p0, Landroidx/picker/widget/a2;->i:Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v1, p1}, Landroidx/picker/widget/SeslNumberPicker;->setEditTextMode(Z)V

    if-eqz v0, :cond_3

    iget-boolean p1, p0, Landroidx/picker/widget/a2;->x:Z

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    if-nez p1, :cond_1

    invoke-virtual {v2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    goto :goto_1

    :cond_1
    iget-object p1, p0, Landroidx/picker/widget/a2;->l:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/view/View;->hasFocus()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    iget-object p1, p0, Landroidx/picker/widget/a2;->k:Landroid/widget/EditText;

    :goto_0
    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    move-result p1

    if-nez p1, :cond_3

    new-instance p1, Landroidx/picker/widget/m1;

    const/4 v0, 0x7

    invoke-direct {p1, v0, p0}, Landroidx/picker/widget/m1;-><init>(ILjava/lang/Object;)V

    const-wide/16 v0, 0x14

    invoke-virtual {v2, p1, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    :goto_1
    return-void
.end method

.method public final h(I)V
    .locals 4

    iget v0, p0, Landroidx/picker/widget/a2;->C:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object v3, p0, Landroidx/picker/widget/a2;->i:Landroidx/picker/widget/SeslNumberPicker;

    if-eq v0, v2, :cond_2

    iget-boolean p0, p0, Landroidx/picker/widget/a2;->x:Z

    if-eqz p0, :cond_0

    invoke-virtual {v3, p1}, Landroidx/picker/widget/SeslNumberPicker;->setValue(I)V

    goto :goto_1

    :cond_0
    rem-int p0, p1, v0

    if-nez p0, :cond_1

    iget-object p0, v3, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, v2}, Landroidx/picker/widget/e1;->b(Z)V

    goto :goto_0

    :cond_1
    iget-object p0, v3, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p0, v1}, Landroidx/picker/widget/e1;->b(Z)V

    :goto_0
    invoke-virtual {v3, p1}, Landroidx/picker/widget/SeslNumberPicker;->setValue(I)V

    goto :goto_1

    :cond_2
    invoke-virtual {v3}, Landroidx/picker/widget/SeslNumberPicker;->getValue()I

    move-result p0

    if-ne p1, p0, :cond_6

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    const-string v0, "lo"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "ar"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "fa"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "ur"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "my"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    move v1, v2

    :cond_4
    if-eqz v1, :cond_5

    invoke-virtual {v3, p1}, Landroidx/picker/widget/SeslNumberPicker;->setValue(I)V

    :cond_5
    return-void

    :cond_6
    invoke-virtual {v3, p1}, Landroidx/picker/widget/SeslNumberPicker;->setValue(I)V

    :goto_1
    return-void
.end method

.method public final i(FI)V
    .locals 3

    if-eqz p2, :cond_3

    iget-object v0, p0, Landroidx/picker/widget/a2;->i:Landroidx/picker/widget/SeslNumberPicker;

    const/4 v1, 0x1

    if-eq p2, v1, :cond_2

    const/4 v2, 0x2

    if-eq p2, v2, :cond_1

    const/4 v2, 0x3

    if-eq p2, v2, :cond_0

    invoke-virtual {v0, p1}, Landroidx/picker/widget/SeslNumberPicker;->setTextSize(F)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroidx/picker/widget/a2;->m:Landroid/widget/TextView;

    invoke-virtual {p0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    goto :goto_0

    :cond_1
    iget-object p0, p0, Landroidx/picker/widget/a2;->j:Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/SeslNumberPicker;->setTextSize(F)V

    goto :goto_0

    :cond_2
    invoke-virtual {v0, p1}, Landroidx/picker/widget/SeslNumberPicker;->setTextSize(F)V

    goto :goto_0

    :cond_3
    iget-object p0, p0, Landroidx/picker/widget/a2;->h:Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/SeslNumberPicker;->setTextSize(F)V

    :goto_0
    return-void
.end method

.method public final j()V
    .locals 12

    iget-boolean v0, p0, Landroidx/picker/widget/a2;->d:Z

    iget-object v1, p0, Landroidx/picker/widget/a2;->o:Landroid/view/View;

    iget-object v2, p0, Landroidx/picker/widget/a2;->s:Landroid/widget/LinearLayout;

    iget-object v3, p0, Landroidx/picker/widget/a2;->m:Landroid/widget/TextView;

    iget-boolean v4, p0, Landroidx/picker/widget/a2;->z:Z

    iget-object v5, p0, Landroidx/picker/widget/a2;->n:Landroid/view/View;

    iget-object v6, p0, Landroidx/picker/widget/a2;->j:Landroidx/picker/widget/SeslNumberPicker;

    iget-object v7, p0, Landroidx/picker/widget/a2;->r:Landroid/view/View;

    iget-object v8, p0, Landroidx/picker/widget/a2;->q:Landroid/view/View;

    const/4 v9, -0x1

    const/16 v10, 0x8

    const/4 v11, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v5, v10}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v6, v10}, Landroid/view/View;->setVisibility(I)V

    if-nez v4, :cond_0

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v0, 0x440c0000    # 560.0f

    invoke-direct {p0, v11, v9, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const v0, 0x45408000    # 3080.0f

    invoke-direct {p0, v11, v9, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v8, v11}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1, v10}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Landroidx/picker/widget/a2;->p:Landroid/view/View;

    invoke-virtual {p0, v10}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_1
    iget-boolean p0, p0, Landroidx/picker/widget/a2;->e:Z

    xor-int/lit8 p0, p0, 0x1

    invoke-virtual {v6, p0}, Landroidx/picker/widget/SeslNumberPicker;->setValue(I)V

    invoke-virtual {v6, v11}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v5, v11}, Landroid/view/View;->setVisibility(I)V

    if-nez v4, :cond_2

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v0, 0x43870000    # 270.0f

    invoke-direct {p0, v11, v9, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v0, 0x43340000    # 180.0f

    invoke-direct {p0, v11, v9, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const v0, 0x4528c000    # 2700.0f

    invoke-direct {p0, v11, v9, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v7, v10}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v8, v10}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1, v11}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public final k()V
    .locals 5

    iget-boolean v0, p0, Landroidx/picker/widget/a2;->d:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object v3, p0, Landroidx/picker/widget/a2;->h:Landroidx/picker/widget/SeslNumberPicker;

    if-eqz v0, :cond_1

    iget-char v0, p0, Landroidx/picker/widget/a2;->w:C

    const/16 v4, 0x6b

    if-ne v0, v4, :cond_0

    invoke-virtual {v3, v2}, Landroidx/picker/widget/SeslNumberPicker;->setMinValue(I)V

    const/16 v0, 0x18

    invoke-virtual {v3, v0}, Landroidx/picker/widget/SeslNumberPicker;->setMaxValue(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {v3, v1}, Landroidx/picker/widget/SeslNumberPicker;->setMinValue(I)V

    const/16 v0, 0x17

    invoke-virtual {v3, v0}, Landroidx/picker/widget/SeslNumberPicker;->setMaxValue(I)V

    goto :goto_0

    :cond_1
    iget-char v0, p0, Landroidx/picker/widget/a2;->w:C

    const/16 v4, 0x4b

    if-ne v0, v4, :cond_2

    invoke-virtual {v3, v1}, Landroidx/picker/widget/SeslNumberPicker;->setMinValue(I)V

    const/16 v0, 0xb

    invoke-virtual {v3, v0}, Landroidx/picker/widget/SeslNumberPicker;->setMaxValue(I)V

    goto :goto_0

    :cond_2
    invoke-virtual {v3, v2}, Landroidx/picker/widget/SeslNumberPicker;->setMinValue(I)V

    const/16 v0, 0xc

    invoke-virtual {v3, v0}, Landroidx/picker/widget/SeslNumberPicker;->setMaxValue(I)V

    :goto_0
    iget-boolean p0, p0, Landroidx/picker/widget/a2;->v:Z

    if-eqz p0, :cond_3

    invoke-static {}, Landroidx/picker/widget/SeslNumberPicker;->getTwoDigitFormatter()Landroidx/picker/widget/s0;

    move-result-object p0

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    :goto_1
    invoke-virtual {v3, p0}, Landroidx/picker/widget/SeslNumberPicker;->setFormatter(Landroidx/picker/widget/s0;)V

    return-void
.end method
