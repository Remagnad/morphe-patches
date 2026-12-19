.class public final Lha/f;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lha/g;

.field public final synthetic i:I


# direct methods
.method public constructor <init>(ILha/g;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Lha/f;->e:I

    .line 1
    iput p1, p0, Lha/f;->i:I

    iput-object p2, p0, Lha/f;->h:Lha/g;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method

.method public synthetic constructor <init>(Lha/g;II)V
    .locals 0

    .line 2
    iput p3, p0, Lha/f;->e:I

    iput-object p1, p0, Lha/f;->h:Lha/g;

    iput p2, p0, Lha/f;->i:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Integer;
    .locals 2

    iget v0, p0, Lha/f;->e:I

    iget-object v1, p0, Lha/f;->h:Lha/g;

    iget p0, p0, Lha/f;->i:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const v0, 0x7f090291

    .line 1
    invoke-virtual {v1, v0, p0}, Lha/n;->J(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_1
    const v0, 0x7f090297

    .line 2
    invoke-virtual {v1, v0, p0}, Lha/n;->J(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :goto_0
    const v0, 0x7f090282

    .line 3
    invoke-virtual {v1, v0, p0}, Lha/n;->J(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lha/f;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 4
    :pswitch_0
    invoke-virtual {p0}, Lha/f;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 5
    :pswitch_1
    invoke-virtual {p0}, Lha/f;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 6
    :pswitch_2
    invoke-virtual {p0}, Lha/f;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 7
    :goto_0
    iget-object v0, p0, Lha/f;->h:Lha/g;

    invoke-virtual {v0}, Lha/g;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Lha/n;->q(I)I

    move-result v1

    invoke-virtual {v0}, Lha/g;->l()I

    move-result v2

    add-int/2addr v2, v1

    .line 8
    iget v1, v0, Lha/g;->X:I

    add-int/2addr v2, v1

    .line 9
    iget p0, p0, Lha/f;->i:I

    sub-int/2addr p0, v2

    int-to-float p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p0, v1

    .line 10
    iget-object v1, v0, Lha/n;->v:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 11
    iget v2, v0, Lha/g;->Q:I

    sub-int/2addr v2, v1

    int-to-float v1, v2

    sub-float/2addr p0, v1

    .line 12
    iget-boolean v0, v0, Lha/n;->f:Z

    if-eqz v0, :cond_0

    neg-float p0, p0

    .line 13
    :cond_0
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
