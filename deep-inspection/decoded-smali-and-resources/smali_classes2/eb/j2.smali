.class public final Leb/j2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Leb/m2;


# direct methods
.method public synthetic constructor <init>(Leb/m2;I)V
    .locals 0

    iput p2, p0, Leb/j2;->e:I

    iput-object p1, p0, Leb/j2;->h:Leb/m2;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget-object v1, p0, Leb/j2;->h:Leb/m2;

    iget p0, p0, Leb/j2;->e:I

    packed-switch p0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    packed-switch p0, :pswitch_data_1

    goto :goto_0

    :pswitch_1
    iget-object p0, v1, Leb/m2;->e:Lhb/i0;

    invoke-virtual {p0}, Lhb/i0;->h()V

    goto :goto_1

    :goto_0
    iget-object p0, v1, Leb/m2;->e:Lhb/i0;

    invoke-virtual {p0}, Lhb/i0;->h()V

    :goto_1
    return-object v0

    :goto_2
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    packed-switch p0, :pswitch_data_2

    goto :goto_3

    :pswitch_2
    iget-object p0, v1, Leb/m2;->e:Lhb/i0;

    invoke-virtual {p0}, Lhb/i0;->h()V

    goto :goto_4

    :goto_3
    iget-object p0, v1, Leb/m2;->e:Lhb/i0;

    invoke-virtual {p0}, Lhb/i0;->h()V

    :goto_4
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_2
    .end packed-switch
.end method
