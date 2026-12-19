.class public final Lyb/c;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lyb/d;


# direct methods
.method public synthetic constructor <init>(Lyb/d;I)V
    .locals 0

    iput p2, p0, Lyb/c;->e:I

    iput-object p1, p0, Lyb/c;->h:Lyb/d;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Integer;
    .locals 2

    iget v0, p0, Lyb/c;->e:I

    iget-object p0, p0, Lyb/c;->h:Lyb/d;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    iget v0, p0, Lyb/f;->b:I

    const v1, 0x7f09029c

    .line 2
    invoke-virtual {p0, v1, v0}, Lyb/f;->p(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 3
    :pswitch_1
    iget v0, p0, Lyb/f;->c:I

    const v1, 0x7f090251

    .line 4
    invoke-virtual {p0, v1, v0}, Lyb/f;->p(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 5
    :pswitch_2
    iget v0, p0, Lyb/f;->b:I

    const v1, 0x7f090273

    .line 6
    invoke-virtual {p0, v1, v0}, Lyb/f;->p(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 7
    :goto_0
    iget v0, p0, Lyb/f;->c:I

    const v1, 0x7f0902a0

    .line 8
    invoke-virtual {p0, v1, v0}, Lyb/f;->p(II)I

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

    iget v0, p0, Lyb/c;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 9
    :pswitch_0
    invoke-virtual {p0}, Lyb/c;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 10
    :pswitch_1
    invoke-virtual {p0}, Lyb/c;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 11
    :pswitch_2
    invoke-virtual {p0}, Lyb/c;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 12
    :goto_0
    invoke-virtual {p0}, Lyb/c;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
