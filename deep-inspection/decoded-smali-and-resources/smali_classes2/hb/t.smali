.class public final Lhb/t;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lhb/i0;


# direct methods
.method public synthetic constructor <init>(ILhb/i0;)V
    .locals 0

    iput p1, p0, Lhb/t;->e:I

    iput-object p2, p0, Lhb/t;->h:Lhb/i0;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    sget-object v0, Lmm/n;->a:Lmm/n;

    const/4 v1, 0x0

    iget-object v2, p0, Lhb/t;->h:Lhb/i0;

    iget p0, p0, Lhb/t;->e:I

    packed-switch p0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    packed-switch p0, :pswitch_data_1

    goto :goto_0

    :pswitch_1
    invoke-virtual {v2}, Lhb/i0;->g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->clearJobs()V

    goto :goto_1

    :goto_0
    invoke-virtual {v2, v1, v1}, Lhb/i0;->j1(ZZ)V

    :goto_1
    return-object v0

    :goto_2
    packed-switch p0, :pswitch_data_2

    goto :goto_3

    :pswitch_2
    invoke-virtual {v2}, Lhb/i0;->g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->clearJobs()V

    goto :goto_4

    :goto_3
    invoke-virtual {v2, v1, v1}, Lhb/i0;->j1(ZZ)V

    :goto_4
    return-object v0

    nop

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
