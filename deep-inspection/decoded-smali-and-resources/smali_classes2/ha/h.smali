.class public final Lha/h;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lha/i;

.field public final synthetic i:I


# direct methods
.method public synthetic constructor <init>(Lha/i;II)V
    .locals 0

    iput p3, p0, Lha/h;->e:I

    iput-object p1, p0, Lha/h;->h:Lha/i;

    iput p2, p0, Lha/h;->i:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Integer;
    .locals 2

    iget v0, p0, Lha/h;->e:I

    iget-object v1, p0, Lha/h;->h:Lha/i;

    iget p0, p0, Lha/h;->i:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const v0, 0x7f09028f

    .line 4
    invoke-virtual {v1, v0, p0}, Lha/n;->J(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_1
    const v0, 0x7f090295

    .line 5
    invoke-virtual {v1, v0, p0}, Lha/n;->J(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :goto_0
    const v0, 0x7f090281

    .line 6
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

.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lha/h;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lha/h;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Lha/h;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 3
    :goto_0
    invoke-virtual {p0}, Lha/h;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
