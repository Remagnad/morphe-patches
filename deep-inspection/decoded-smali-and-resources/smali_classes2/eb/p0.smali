.class public final Leb/p0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Leb/w0;


# direct methods
.method public synthetic constructor <init>(Leb/w0;I)V
    .locals 0

    iput p2, p0, Leb/p0;->e:I

    iput-object p1, p0, Leb/p0;->h:Leb/w0;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Leb/p0;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 5
    :pswitch_0
    invoke-virtual {p0}, Leb/p0;->invoke()V

    return-object v0

    .line 6
    :goto_0
    invoke-virtual {p0}, Leb/p0;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 1

    iget v0, p0, Leb/p0;->e:I

    iget-object p0, p0, Leb/p0;->h:Leb/w0;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    iget-object p0, p0, Leb/w0;->k:Lum/a;

    if-eqz p0, :cond_0

    .line 2
    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void

    .line 3
    :goto_0
    iget-object p0, p0, Leb/w0;->k:Lum/a;

    if-eqz p0, :cond_1

    .line 4
    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
