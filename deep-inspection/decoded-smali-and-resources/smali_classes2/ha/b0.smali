.class public final Lha/b0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lha/d0;

.field public final synthetic i:I


# direct methods
.method public synthetic constructor <init>(Lha/d0;II)V
    .locals 0

    iput p3, p0, Lha/b0;->e:I

    iput-object p1, p0, Lha/b0;->h:Lha/d0;

    iput p2, p0, Lha/b0;->i:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Integer;
    .locals 2

    iget v0, p0, Lha/b0;->e:I

    iget-object v1, p0, Lha/b0;->h:Lha/d0;

    iget p0, p0, Lha/b0;->i:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const v0, 0x7f090038

    .line 6
    invoke-virtual {v1, v0, p0}, Lha/n;->J(II)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_1
    const v0, 0x7f090283

    .line 7
    invoke-virtual {v1, v0, p0}, Lha/n;->J(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_2
    const v0, 0x7f090292

    .line 8
    invoke-virtual {v1, v0, p0}, Lha/n;->J(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_3
    const v0, 0x7f090298

    .line 9
    invoke-virtual {v1, v0, p0}, Lha/n;->J(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :goto_0
    const v0, 0x7f09003f

    .line 10
    invoke-virtual {v1, v0, p0}, Lha/n;->J(II)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lha/b0;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lha/b0;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Lha/b0;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 3
    :pswitch_2
    invoke-virtual {p0}, Lha/b0;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 4
    :pswitch_3
    invoke-virtual {p0}, Lha/b0;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 5
    :goto_0
    invoke-virtual {p0}, Lha/b0;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
