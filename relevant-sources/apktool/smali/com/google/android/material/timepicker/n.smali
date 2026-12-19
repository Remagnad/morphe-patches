.class public final Lcom/google/android/material/timepicker/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/android/material/timepicker/g;
.implements Lcom/google/android/material/timepicker/z;
.implements Lcom/google/android/material/timepicker/y;
.implements Lcom/google/android/material/timepicker/f;
.implements Lcom/google/android/material/timepicker/o;


# static fields
.field public static final l:[Ljava/lang/String;

.field public static final m:[Ljava/lang/String;

.field public static final n:[Ljava/lang/String;


# instance fields
.field public final e:Lcom/google/android/material/timepicker/TimePickerView;

.field public final h:Lcom/google/android/material/timepicker/l;

.field public i:F

.field public j:F

.field public k:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 13

    const-string v0, "12"

    const-string v1, "1"

    const-string v2, "2"

    const-string v3, "3"

    const-string v4, "4"

    const-string v5, "5"

    const-string v6, "6"

    const-string v7, "7"

    const-string v8, "8"

    const-string v9, "9"

    const-string v10, "10"

    const-string v11, "11"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/google/android/material/timepicker/n;->l:[Ljava/lang/String;

    const-string v1, "00"

    const-string v2, "2"

    const-string v3, "4"

    const-string v4, "6"

    const-string v5, "8"

    const-string v6, "10"

    const-string v7, "12"

    const-string v8, "14"

    const-string v9, "16"

    const-string v10, "18"

    const-string v11, "20"

    const-string v12, "22"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/google/android/material/timepicker/n;->m:[Ljava/lang/String;

    const-string v1, "00"

    const-string v2, "5"

    const-string v3, "10"

    const-string v4, "15"

    const-string v5, "20"

    const-string v6, "25"

    const-string v7, "30"

    const-string v8, "35"

    const-string v9, "40"

    const-string v10, "45"

    const-string v11, "50"

    const-string v12, "55"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/google/android/material/timepicker/n;->n:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/timepicker/TimePickerView;Lcom/google/android/material/timepicker/l;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/material/timepicker/n;->k:Z

    iput-object p1, p0, Lcom/google/android/material/timepicker/n;->e:Lcom/google/android/material/timepicker/TimePickerView;

    iput-object p2, p0, Lcom/google/android/material/timepicker/n;->h:Lcom/google/android/material/timepicker/l;

    iget p2, p2, Lcom/google/android/material/timepicker/l;->i:I

    if-nez p2, :cond_0

    iget-object p2, p1, Lcom/google/android/material/timepicker/TimePickerView;->k:Lcom/google/android/material/button/MaterialButtonToggleGroup;

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    iget-object p2, p1, Lcom/google/android/material/timepicker/TimePickerView;->i:Lcom/google/android/material/timepicker/ClockHandView;

    iget-object p2, p2, Lcom/google/android/material/timepicker/ClockHandView;->m:Ljava/util/ArrayList;

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object p0, p1, Lcom/google/android/material/timepicker/TimePickerView;->m:Lcom/google/android/material/timepicker/z;

    iput-object p0, p1, Lcom/google/android/material/timepicker/TimePickerView;->l:Lcom/google/android/material/timepicker/y;

    iget-object p1, p1, Lcom/google/android/material/timepicker/TimePickerView;->i:Lcom/google/android/material/timepicker/ClockHandView;

    iput-object p0, p1, Lcom/google/android/material/timepicker/ClockHandView;->u:Lcom/google/android/material/timepicker/f;

    sget-object p1, Lcom/google/android/material/timepicker/n;->l:[Ljava/lang/String;

    const-string p2, "%d"

    invoke-virtual {p0, p2, p1}, Lcom/google/android/material/timepicker/n;->g(Ljava/lang/String;[Ljava/lang/String;)V

    sget-object p1, Lcom/google/android/material/timepicker/n;->m:[Ljava/lang/String;

    invoke-virtual {p0, p2, p1}, Lcom/google/android/material/timepicker/n;->g(Ljava/lang/String;[Ljava/lang/String;)V

    sget-object p1, Lcom/google/android/material/timepicker/n;->n:[Ljava/lang/String;

    const-string p2, "%02d"

    invoke-virtual {p0, p2, p1}, Lcom/google/android/material/timepicker/n;->g(Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/google/android/material/timepicker/n;->b()V

    return-void
.end method


# virtual methods
.method public final a(FZ)V
    .locals 5

    iget-boolean v0, p0, Lcom/google/android/material/timepicker/n;->k:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/google/android/material/timepicker/n;->h:Lcom/google/android/material/timepicker/l;

    iget v1, v0, Lcom/google/android/material/timepicker/l;->j:I

    iget v2, v0, Lcom/google/android/material/timepicker/l;->k:I

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget v3, v0, Lcom/google/android/material/timepicker/l;->l:I

    const/16 v4, 0xc

    if-ne v3, v4, :cond_1

    add-int/lit8 p1, p1, 0x3

    div-int/lit8 p1, p1, 0x6

    rem-int/lit8 p1, p1, 0x3c

    iput p1, v0, Lcom/google/android/material/timepicker/l;->k:I

    mul-int/lit8 p1, p1, 0x6

    int-to-double v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-float p1, v3

    iput p1, p0, Lcom/google/android/material/timepicker/n;->i:F

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/google/android/material/timepicker/n;->d()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, p1

    invoke-virtual {p0}, Lcom/google/android/material/timepicker/n;->d()I

    move-result p1

    div-int/2addr v3, p1

    invoke-virtual {v0, v3}, Lcom/google/android/material/timepicker/l;->c(I)V

    invoke-virtual {v0}, Lcom/google/android/material/timepicker/l;->b()I

    move-result p1

    invoke-virtual {p0}, Lcom/google/android/material/timepicker/n;->d()I

    move-result v3

    mul-int/2addr v3, p1

    int-to-float p1, v3

    iput p1, p0, Lcom/google/android/material/timepicker/n;->j:F

    :goto_0
    if-nez p2, :cond_3

    invoke-virtual {p0}, Lcom/google/android/material/timepicker/n;->f()V

    iget p1, v0, Lcom/google/android/material/timepicker/l;->k:I

    if-ne p1, v2, :cond_2

    iget p1, v0, Lcom/google/android/material/timepicker/l;->j:I

    if-eq p1, v1, :cond_3

    :cond_2
    iget-object p0, p0, Lcom/google/android/material/timepicker/n;->e:Lcom/google/android/material/timepicker/TimePickerView;

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Landroid/view/View;->performHapticFeedback(I)Z

    :cond_3
    return-void
.end method

.method public final b()V
    .locals 3

    iget-object v0, p0, Lcom/google/android/material/timepicker/n;->h:Lcom/google/android/material/timepicker/l;

    invoke-virtual {v0}, Lcom/google/android/material/timepicker/l;->b()I

    move-result v1

    invoke-virtual {p0}, Lcom/google/android/material/timepicker/n;->d()I

    move-result v2

    mul-int/2addr v2, v1

    int-to-float v1, v2

    iput v1, p0, Lcom/google/android/material/timepicker/n;->j:F

    iget v1, v0, Lcom/google/android/material/timepicker/l;->k:I

    mul-int/lit8 v1, v1, 0x6

    int-to-float v1, v1

    iput v1, p0, Lcom/google/android/material/timepicker/n;->i:F

    iget v0, v0, Lcom/google/android/material/timepicker/l;->l:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/google/android/material/timepicker/n;->e(IZ)V

    invoke-virtual {p0}, Lcom/google/android/material/timepicker/n;->f()V

    return-void
.end method

.method public final c(I)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/google/android/material/timepicker/n;->e(IZ)V

    return-void
.end method

.method public final d()I
    .locals 1

    iget-object p0, p0, Lcom/google/android/material/timepicker/n;->h:Lcom/google/android/material/timepicker/l;

    iget p0, p0, Lcom/google/android/material/timepicker/l;->i:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const/16 p0, 0xf

    goto :goto_0

    :cond_0
    const/16 p0, 0x1e

    :goto_0
    return p0
.end method

.method public final e(IZ)V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/16 v2, 0xc

    if-ne p1, v2, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v0

    :goto_0
    iget-object v4, p0, Lcom/google/android/material/timepicker/n;->e:Lcom/google/android/material/timepicker/TimePickerView;

    iget-object v5, v4, Lcom/google/android/material/timepicker/TimePickerView;->i:Lcom/google/android/material/timepicker/ClockHandView;

    iput-boolean v3, v5, Lcom/google/android/material/timepicker/ClockHandView;->h:Z

    iget-object v5, p0, Lcom/google/android/material/timepicker/n;->h:Lcom/google/android/material/timepicker/l;

    iput p1, v5, Lcom/google/android/material/timepicker/l;->l:I

    if-eqz v3, :cond_1

    sget-object v5, Lcom/google/android/material/timepicker/n;->n:[Ljava/lang/String;

    goto :goto_1

    :cond_1
    iget v5, v5, Lcom/google/android/material/timepicker/l;->i:I

    if-ne v5, v1, :cond_2

    sget-object v5, Lcom/google/android/material/timepicker/n;->m:[Ljava/lang/String;

    goto :goto_1

    :cond_2
    sget-object v5, Lcom/google/android/material/timepicker/n;->l:[Ljava/lang/String;

    :goto_1
    if-eqz v3, :cond_3

    const v6, 0x7f13014a

    goto :goto_2

    :cond_3
    const v6, 0x7f130148

    :goto_2
    iget-object v7, v4, Lcom/google/android/material/timepicker/TimePickerView;->j:Lcom/google/android/material/timepicker/ClockFaceView;

    invoke-virtual {v7, v5, v6}, Lcom/google/android/material/timepicker/ClockFaceView;->l([Ljava/lang/String;I)V

    if-eqz v3, :cond_4

    iget v3, p0, Lcom/google/android/material/timepicker/n;->i:F

    goto :goto_3

    :cond_4
    iget v3, p0, Lcom/google/android/material/timepicker/n;->j:F

    :goto_3
    iget-object v5, v4, Lcom/google/android/material/timepicker/TimePickerView;->i:Lcom/google/android/material/timepicker/ClockHandView;

    invoke-virtual {v5, v3, p2}, Lcom/google/android/material/timepicker/ClockHandView;->b(FZ)V

    if-ne p1, v2, :cond_5

    move p2, v1

    goto :goto_4

    :cond_5
    move p2, v0

    :goto_4
    iget-object v2, v4, Lcom/google/android/material/timepicker/TimePickerView;->e:Lcom/google/android/material/chip/Chip;

    invoke-virtual {v2, p2}, Lcom/google/android/material/chip/Chip;->setChecked(Z)V

    const/4 v3, 0x2

    if-eqz p2, :cond_6

    move p2, v3

    goto :goto_5

    :cond_6
    move p2, v0

    :goto_5
    sget-object v5, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v2, p2}, Ly0/n0;->f(Landroid/view/View;I)V

    const/16 p2, 0xa

    if-ne p1, p2, :cond_7

    move p1, v1

    goto :goto_6

    :cond_7
    move p1, v0

    :goto_6
    iget-object p2, v4, Lcom/google/android/material/timepicker/TimePickerView;->h:Lcom/google/android/material/chip/Chip;

    invoke-virtual {p2, p1}, Lcom/google/android/material/chip/Chip;->setChecked(Z)V

    if-eqz p1, :cond_8

    goto :goto_7

    :cond_8
    move v3, v0

    :goto_7
    invoke-static {p2, v3}, Ly0/n0;->f(Landroid/view/View;I)V

    new-instance p1, Lcom/google/android/material/timepicker/m;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const v5, 0x7f130147

    invoke-direct {p1, p0, v3, v5, v0}, Lcom/google/android/material/timepicker/m;-><init>(Lcom/google/android/material/timepicker/n;Landroid/content/Context;II)V

    invoke-static {p2, p1}, Ly0/y0;->j(Landroid/view/View;Ly0/c;)V

    new-instance p1, Lcom/google/android/material/timepicker/m;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const v0, 0x7f130149

    invoke-direct {p1, p0, p2, v0, v1}, Lcom/google/android/material/timepicker/m;-><init>(Lcom/google/android/material/timepicker/n;Landroid/content/Context;II)V

    invoke-static {v2, p1}, Ly0/y0;->j(Landroid/view/View;Ly0/c;)V

    return-void
.end method

.method public final f()V
    .locals 6

    iget-object v0, p0, Lcom/google/android/material/timepicker/n;->h:Lcom/google/android/material/timepicker/l;

    iget v1, v0, Lcom/google/android/material/timepicker/l;->m:I

    invoke-virtual {v0}, Lcom/google/android/material/timepicker/l;->b()I

    move-result v2

    iget v0, v0, Lcom/google/android/material/timepicker/l;->k:I

    iget-object p0, p0, Lcom/google/android/material/timepicker/n;->e:Lcom/google/android/material/timepicker/TimePickerView;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    const v1, 0x7f0a02f0

    goto :goto_0

    :cond_0
    const v1, 0x7f0a02ef

    :goto_0
    iget-object v4, p0, Lcom/google/android/material/timepicker/TimePickerView;->k:Lcom/google/android/material/button/MaterialButtonToggleGroup;

    invoke-virtual {v4, v1, v3}, Lcom/google/android/material/button/MaterialButtonToggleGroup;->b(IZ)V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget-object v1, v1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const-string v0, "%02d"

    invoke-static {v1, v0, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v5

    invoke-static {v1, v0, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerView;->e:Lcom/google/android/material/chip/Chip;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    iget-object p0, p0, Lcom/google/android/material/timepicker/TimePickerView;->h:Lcom/google/android/material/chip/Chip;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method

.method public final g(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/google/android/material/timepicker/n;->e:Lcom/google/android/material/timepicker/TimePickerView;

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    aget-object v2, p2, v0

    invoke-static {v1, v2, p1}, Lcom/google/android/material/timepicker/l;->a(Landroid/content/res/Resources;Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final hide()V
    .locals 1

    iget-object p0, p0, Lcom/google/android/material/timepicker/n;->e:Lcom/google/android/material/timepicker/TimePickerView;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final show()V
    .locals 1

    iget-object p0, p0, Lcom/google/android/material/timepicker/n;->e:Lcom/google/android/material/timepicker/TimePickerView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
