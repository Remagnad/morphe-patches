.class public final Ls9/l;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ls9/i0;


# direct methods
.method public synthetic constructor <init>(Ls9/i0;I)V
    .locals 0

    iput p2, p0, Ls9/l;->e:I

    iput-object p1, p0, Ls9/l;->h:Ls9/i0;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ls9/l;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 10
    :pswitch_0
    invoke-virtual {p0}, Ls9/l;->invoke()V

    return-object v0

    .line 11
    :pswitch_1
    iget-object p0, p0, Ls9/l;->h:Ls9/i0;

    iget-object p0, p0, Ls9/i0;->h:Ls9/g;

    .line 12
    iget-object p0, p0, Ls9/g;->c:Lf9/f;

    .line 13
    iget p0, p0, Lf9/f;->q:I

    .line 14
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 15
    :goto_0
    invoke-virtual {p0}, Ls9/l;->invoke()V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 2

    iget v0, p0, Ls9/l;->e:I

    const/4 v1, 0x1

    iget-object p0, p0, Ls9/l;->h:Ls9/i0;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    iget-object p0, p0, Ls9/i0;->i:Ls9/e;

    .line 2
    iget-object p0, p0, Ls9/e;->o:Lf9/k2;

    .line 3
    iput-boolean v1, p0, Lf9/k2;->d:Z

    return-void

    .line 4
    :goto_0
    iget-object v0, p0, Ls9/i0;->i:Ls9/e;

    .line 5
    iget-object v0, v0, Ls9/e;->o:Lf9/k2;

    .line 6
    invoke-virtual {v0}, Lf9/k2;->c()V

    .line 7
    iget-object p0, p0, Ls9/i0;->i:Ls9/e;

    .line 8
    iget-object p0, p0, Ls9/e;->p:Lf9/p1;

    const-string v0, "BRANCH"

    .line 9
    invoke-virtual {p0, v0, v1}, Lf9/p1;->setSearchableEnable(Ljava/lang/String;Z)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
