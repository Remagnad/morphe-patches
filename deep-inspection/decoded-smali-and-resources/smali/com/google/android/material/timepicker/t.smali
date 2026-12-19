.class public final synthetic Lcom/google/android/material/timepicker/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lk6/e;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcom/google/android/material/timepicker/t;->a:I

    iput-object p2, p0, Lcom/google/android/material/timepicker/t;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(IZ)V
    .locals 5

    const/16 v0, 0xc

    iget v1, p0, Lcom/google/android/material/timepicker/t;->a:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    const v4, 0x7f0a02f0

    iget-object p0, p0, Lcom/google/android/material/timepicker/t;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Lcom/google/android/material/timepicker/TimePickerView;

    if-nez p2, :cond_0

    sget p1, Lcom/google/android/material/timepicker/TimePickerView;->o:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/google/android/material/timepicker/TimePickerView;->l:Lcom/google/android/material/timepicker/y;

    if-eqz p0, :cond_3

    if-ne p1, v4, :cond_1

    move v3, v2

    :cond_1
    check-cast p0, Lcom/google/android/material/timepicker/n;

    iget-object p0, p0, Lcom/google/android/material/timepicker/n;->h:Lcom/google/android/material/timepicker/l;

    iget p1, p0, Lcom/google/android/material/timepicker/l;->m:I

    if-eq v3, p1, :cond_3

    iput v3, p0, Lcom/google/android/material/timepicker/l;->m:I

    iget p1, p0, Lcom/google/android/material/timepicker/l;->j:I

    if-ge p1, v0, :cond_2

    if-ne v3, v2, :cond_2

    add-int/2addr p1, v0

    iput p1, p0, Lcom/google/android/material/timepicker/l;->j:I

    goto :goto_0

    :cond_2
    if-lt p1, v0, :cond_3

    if-nez v3, :cond_3

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/google/android/material/timepicker/l;->j:I

    :cond_3
    :goto_0
    return-void

    :goto_1
    check-cast p0, Lcom/google/android/material/timepicker/s;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez p2, :cond_4

    goto :goto_2

    :cond_4
    if-ne p1, v4, :cond_5

    move v3, v2

    :cond_5
    iget-object p0, p0, Lcom/google/android/material/timepicker/s;->h:Lcom/google/android/material/timepicker/l;

    iget p1, p0, Lcom/google/android/material/timepicker/l;->m:I

    if-eq v3, p1, :cond_7

    iput v3, p0, Lcom/google/android/material/timepicker/l;->m:I

    iget p1, p0, Lcom/google/android/material/timepicker/l;->j:I

    if-ge p1, v0, :cond_6

    if-ne v3, v2, :cond_6

    add-int/2addr p1, v0

    iput p1, p0, Lcom/google/android/material/timepicker/l;->j:I

    goto :goto_2

    :cond_6
    if-lt p1, v0, :cond_7

    if-nez v3, :cond_7

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/google/android/material/timepicker/l;->j:I

    :cond_7
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
