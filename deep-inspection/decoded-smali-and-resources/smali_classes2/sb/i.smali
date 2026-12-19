.class public final Lsb/i;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lsb/j;


# direct methods
.method public synthetic constructor <init>(Lsb/j;I)V
    .locals 0

    iput p2, p0, Lsb/i;->e:I

    iput-object p1, p0, Lsb/i;->h:Lsb/j;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Integer;
    .locals 2

    iget v0, p0, Lsb/i;->e:I

    iget-object p0, p0, Lsb/i;->h:Lsb/j;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 5
    :pswitch_0
    invoke-virtual {p0}, Lsb/j;->b()I

    move-result v0

    const v1, 0x7f0901bb

    invoke-virtual {p0, v1, v0}, Lsb/f;->m(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 6
    :pswitch_1
    invoke-virtual {p0}, Lsb/j;->b()I

    move-result v0

    const v1, 0x7f0901b7

    invoke-virtual {p0, v1, v0}, Lsb/f;->m(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 7
    :pswitch_2
    invoke-virtual {p0}, Lsb/j;->b()I

    move-result v0

    const v1, 0x7f0901b3

    invoke-virtual {p0, v1, v0}, Lsb/f;->m(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 8
    :goto_0
    invoke-virtual {p0}, Lsb/j;->b()I

    move-result v0

    const v1, 0x7f0901c0

    invoke-virtual {p0, v1, v0}, Lsb/f;->m(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lsb/i;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lsb/i;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Lsb/i;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 3
    :pswitch_2
    invoke-virtual {p0}, Lsb/i;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 4
    :goto_0
    invoke-virtual {p0}, Lsb/i;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
