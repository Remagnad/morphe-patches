.class public final Lfc/k;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lfc/l;


# direct methods
.method public synthetic constructor <init>(Lfc/l;I)V
    .locals 0

    iput p2, p0, Lfc/k;->e:I

    iput-object p1, p0, Lfc/k;->h:Lfc/l;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Integer;
    .locals 2

    iget v0, p0, Lfc/k;->e:I

    iget-object p0, p0, Lfc/k;->h:Lfc/l;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lfc/l;->g()I

    move-result v0

    const v1, 0x7f090032

    invoke-virtual {p0, v1, v0}, Lfc/l;->f(II)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 2
    :goto_0
    invoke-virtual {p0}, Lfc/l;->a()I

    move-result v0

    const v1, 0x7f09003a

    invoke-virtual {p0, v1, v0}, Lfc/l;->f(II)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lfc/k;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 3
    :pswitch_0
    invoke-virtual {p0}, Lfc/k;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 4
    :goto_0
    invoke-virtual {p0}, Lfc/k;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
