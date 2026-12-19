.class public final Leb/g0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lhb/i0;

.field public final synthetic i:Z


# direct methods
.method public synthetic constructor <init>(Lhb/i0;ZI)V
    .locals 0

    iput p3, p0, Leb/g0;->e:I

    iput-object p1, p0, Leb/g0;->h:Lhb/i0;

    iput-boolean p2, p0, Leb/g0;->i:Z

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Leb/g0;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 4
    :pswitch_0
    invoke-virtual {p0}, Leb/g0;->invoke()V

    return-object v0

    .line 5
    :goto_0
    invoke-virtual {p0}, Leb/g0;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 3

    iget-boolean v0, p0, Leb/g0;->i:Z

    iget v1, p0, Leb/g0;->e:I

    iget-object p0, p0, Leb/g0;->h:Lhb/i0;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    iget v1, p0, Lhb/i0;->i:I

    const/4 v2, 0x0

    .line 2
    invoke-virtual {p0, v1, v2, v0}, Lhb/i0;->U0(IZZ)V

    return-void

    .line 3
    :goto_0
    invoke-virtual {p0, v0}, Lhb/i0;->c1(Z)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
